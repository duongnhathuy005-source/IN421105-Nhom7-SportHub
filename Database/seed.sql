INSERT INTO users (username, password_hash, full_name, phone, role) VALUES
 ('chusan01', 'mau-chua-bam', 'Nguyễn Văn A', '0900000001', 'OWNER'),
 ('khach01',  'mau-chua-bam', 'Trần Thị B',   '0900000002', 'CUSTOMER');

INSERT INTO fields (owner_id, name, type, address, open_time, close_time) VALUES
 (1, 'Sân mini số 1',  'BONG_MINI', '12 Nguyễn Huệ', '06:00', '22:00'),
 (1, 'Sân cầu lông A', 'CAU_LONG',  '12 Nguyễn Huệ', '06:00', '22:00');

INSERT INTO price_rules (field_id, start_time, end_time, price_per_hour, rule_type) VALUES
 (1, '06:00', '17:00', 150000, 'NORMAL'),
 (1, '17:00', '22:00', 250000, 'PEAK'),
 (2, '06:00', '17:00',  60000, 'NORMAL'),
 (2, '17:00', '22:00',  90000, 'PEAK');