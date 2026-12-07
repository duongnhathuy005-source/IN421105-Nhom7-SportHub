DROP TABLE IF EXISTS checkin_codes;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS price_rules;
DROP TABLE IF EXISTS fields;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id            SERIAL PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name     VARCHAR(100) NOT NULL,
    phone         VARCHAR(15),
    role          VARCHAR(10)  NOT NULL CHECK (role IN ('CUSTOMER','OWNER'))
);

CREATE TABLE fields (
    id         SERIAL PRIMARY KEY,
    owner_id   INT NOT NULL REFERENCES users(id),
    name       VARCHAR(100) NOT NULL,
    type       VARCHAR(20)  NOT NULL,
    address    VARCHAR(200),
    open_time  TIME NOT NULL,
    close_time TIME NOT NULL,
    active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE price_rules (
    id             SERIAL PRIMARY KEY,
    field_id       INT NOT NULL REFERENCES fields(id),
    start_time     TIME NOT NULL,
    end_time       TIME NOT NULL,
    price_per_hour NUMERIC(10,0) NOT NULL,
    rule_type      VARCHAR(10) NOT NULL CHECK (rule_type IN ('NORMAL','PEAK'))
);

CREATE TABLE bookings (
    id           SERIAL PRIMARY KEY,
    customer_id  INT NOT NULL REFERENCES users(id),
    field_id     INT NOT NULL REFERENCES fields(id),
    booking_date DATE NOT NULL,
    start_time   TIME NOT NULL,
    end_time     TIME NOT NULL,
    total_price  NUMERIC(10,0) NOT NULL,
    status       VARCHAR(15) NOT NULL DEFAULT 'CONFIRMED'
                 CHECK (status IN ('CONFIRMED','CHECKED_IN','CANCELLED','EXPIRED')),
    created_at   TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE checkin_codes (
    id         SERIAL PRIMARY KEY,
    booking_id INT NOT NULL UNIQUE REFERENCES bookings(id),
    code       VARCHAR(10) NOT NULL UNIQUE,
    used       BOOLEAN NOT NULL DEFAULT FALSE,
    used_at    TIMESTAMP
);