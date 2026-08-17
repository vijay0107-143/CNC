CREATE DATABASE IF NOT EXISTS cnc_door_catalog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cnc_door_catalog;
CREATE TABLE IF NOT EXISTS admins(id INT AUTO_INCREMENT PRIMARY KEY,username VARCHAR(100) UNIQUE NOT NULL,password VARCHAR(255) NOT NULL);
CREATE TABLE IF NOT EXISTS designs(id INT AUTO_INCREMENT PRIMARY KEY,design_id VARCHAR(50) UNIQUE NOT NULL,design_name VARCHAR(180) NOT NULL,category VARCHAR(80) NOT NULL,width VARCHAR(50) NOT NULL,height VARCHAR(50) NOT NULL,material VARCHAR(120) NOT NULL,carving_type ENUM('2D','3D') NOT NULL,price DECIMAL(12,2) NOT NULL,image VARCHAR(255),description TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO admins(username,password) VALUES('admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro4Q8fWz7eH9vK6X8XzWwX6S') ON DUPLICATE KEY UPDATE username=username;
INSERT INTO designs(design_id,design_name,category,width,height,material,carving_type,price,image,description) VALUES
('CNC-001','Royal Lotus Entrance','Main Door','7 ft','3.5 ft','Teak Wood','3D',55000,'assets/images/door-1.jpg','Premium traditional CNC relief design.'),
('CNC-002','Temple Arch','Pooja Door','7 ft','3 ft','Teak Wood','2D',32000,'assets/images/door-2.jpg','Elegant pooja room design.'),
('CNC-003','Modern Geometric','WPC Door','7 ft','3.5 ft','WPC','2D',22000,'assets/images/door-3.jpg','Contemporary geometric CNC pattern.'),
('CNC-004','Classic Floral Relief','Teak Wood','7 ft','3.5 ft','Teak Wood','3D',48000,'assets/images/door-4.jpg','Deep floral relief design.'),
('CNC-005','Carved Frame Set','Door Frame','8 ft','4 ft','Teak Wood','2D',28000,'assets/images/door-5.jpg','Decorative CNC frame.'),
('CNC-006','Heritage Panel','Decorative Panel','4 ft','2 ft','MDF','3D',12000,'assets/images/door-6.jpg','Decorative relief panel.');