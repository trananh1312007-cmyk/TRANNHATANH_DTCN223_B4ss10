CREATE DATABASE pharmacy_db;
USE pharmacy_db;

-- 1. Tạo bảng
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

-- 2. Dữ liệu mẫu
INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-01-01', 100),
('Paracetamol', 'B002', '2025-12-01', 200),
('Aspirin', 'B003', '2025-11-01', 150),
('Amoxicillin', 'B004', '2026-05-01', 300),
('Vitamin C', 'B005', '2025-10-01', 250);

-- 3. Tạo 2 index đơn
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

-- 4. Test truy vấn (chưa tối ưu)
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-12-01';

-- 5. Xóa index đơn
DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

-- 6. Tạo composite index
CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- 7. Test lại (tối ưu hơn)
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-12-01';

-- 8. Test LIKE (không dùng index)
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%ceta%';

-- 9. Test LIKE tối ưu (có dùng index)
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%';

-- 10. Fulltext search
ALTER TABLE Pharmacy_Inventory 
ADD FULLTEXT(Drug_Name);

SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('ceta');