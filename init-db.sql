-- Tạo bảng lưu trữ thông tin khách hàng nhạy cảm
CREATE TABLE customer_profiles (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    credit_card_hash VARCHAR(255),
    notes TEXT
);

-- Bơm dữ liệu mồi vào bảng
INSERT INTO customer_profiles (full_name, email, credit_card_hash, notes) VALUES
('John Doe', 'john.doe@example.com', 'bcrypt_hash_xxxx', 'Standard customer'),
('Alice Smith', 'alice.smith@example.com', 'bcrypt_hash_yyyy', 'VIP customer'),
('System Admin', 'admin@vercel.shop', 'bcrypt_hash_zzzz', 'Administrator');

-- Tạo thêm một bảng cấu hình hệ thống
CREATE TABLE system_config (
    config_key VARCHAR(50),
    config_value TEXT
);

INSERT INTO system_config (config_key, config_value) VALUES
('maintenance_mode', 'false'),
('debug_token', 'token_stg_9918273645');