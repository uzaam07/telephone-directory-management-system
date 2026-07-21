-- ==========================================
-- Telephone Directory Management System
-- Database Management System Project
-- Author: Uzaam Shaad
-- ==========================================

-- Create Database
CREATE DATABASE IF NOT EXISTS telephone_directory;

-- Use Database
USE telephone_directory;

-- ==========================================
-- Create Contacts Table
-- ==========================================

CREATE TABLE contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Insert Sample Records
-- ==========================================

INSERT INTO contacts
(full_name, phone_number, email, address, city, state, pincode)
VALUES
('Rahul Sharma','9876543210','rahul@gmail.com','MG Road','Bangalore','Karnataka','560001'),

('Priya Patel','9876543211','priya@gmail.com','Andheri West','Mumbai','Maharashtra','400001'),

('Amit Kumar','9876543212','amit@gmail.com','Karol Bagh','Delhi','Delhi','110001'),

('Sneha Reddy','9876543213','sneha@gmail.com','Banjara Hills','Hyderabad','Telangana','500001'),

('Arjun Singh','9876543214','arjun@gmail.com','Anna Nagar','Chennai','Tamil Nadu','600001'),

('Neha Joshi','9876543215','neha@gmail.com','Civil Lines','Jaipur','Rajasthan','302001'),

('Rohan Das','9876543216','rohan@gmail.com','Salt Lake','Kolkata','West Bengal','700001'),

('Karan Mehta','9876543217','karan@gmail.com','Sector 17','Chandigarh','Punjab','160017'),

('Divya Nair','9876543218','divya@gmail.com','Marine Drive','Kochi','Kerala','682001'),

('Ankit Verma','9876543219','ankit@gmail.com','Hazratganj','Lucknow','Uttar Pradesh','226001');

-- ==========================================
-- Display All Contacts
-- ==========================================

SELECT * FROM contacts;

-- ==========================================
-- Search Operations
-- ==========================================

SELECT * FROM contacts
WHERE full_name='Rahul Sharma';

SELECT * FROM contacts
WHERE city='Bangalore';

SELECT * FROM contacts
WHERE state='Tamil Nadu';

SELECT * FROM contacts
WHERE full_name LIKE '%Rahul%';

SELECT * FROM contacts
WHERE phone_number='9876543215';

-- ==========================================
-- Update Operations
-- ==========================================

UPDATE contacts
SET phone_number='9999999999'
WHERE contact_id=1;

UPDATE contacts
SET city='Mysore'
WHERE contact_id=1;

UPDATE contacts
SET email='rahulsharma@gmail.com'
WHERE contact_id=1;

-- ==========================================
-- Delete Operation
-- ==========================================

DELETE FROM contacts
WHERE contact_id=10;

-- ==========================================
-- Sorting
-- ==========================================

SELECT * FROM contacts
ORDER BY full_name ASC;

SELECT * FROM contacts
ORDER BY city ASC;

SELECT * FROM contacts
ORDER BY created_at DESC;

-- ==========================================
-- Aggregate Functions
-- ==========================================

SELECT COUNT(*) AS Total_Contacts
FROM contacts;

SELECT COUNT(city) AS Total_Cities
FROM contacts;

SELECT DISTINCT state
FROM contacts;

-- ==========================================
-- View
-- ==========================================

CREATE VIEW contact_summary AS

SELECT
contact_id,
full_name,
phone_number,
city

FROM contacts;

SELECT * FROM contact_summary;

-- ==========================================
-- Stored Procedure
-- ==========================================

DELIMITER //

CREATE PROCEDURE GetAllContacts()

BEGIN

SELECT * FROM contacts;

END //

DELIMITER ;

CALL GetAllContacts();

-- ==========================================
-- Create Index
-- ==========================================

CREATE INDEX idx_name
ON contacts(full_name);

-- ==========================================
-- Backup Table
-- ==========================================

CREATE TABLE contacts_backup
AS
SELECT *
FROM contacts;

SELECT * FROM contacts_backup;

-- ==========================================
-- Transaction Example
-- ==========================================

START TRANSACTION;

UPDATE contacts
SET city='Coimbatore'
WHERE contact_id=5;

ROLLBACK;

START TRANSACTION;

UPDATE contacts
SET city='Coimbatore'
WHERE contact_id=5;

COMMIT;

-- ==========================================
-- Final Output
-- ==========================================

SELECT * FROM contacts;
