create database bai3;
use bai3;


-- Bảng Khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (Kết nối bệnh nhân và khoa)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES 
(1, 'Nội'), 
(2, 'Ngoại');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);



--  Tạo View báo cáo

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS Department_Name,
    COUNT(DISTINCT p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Patients p ON d.Dept_ID = p.Dept_ID
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- Kiểm thử tính toàn vẹn
SELECT * FROM Department_Revenue_View;


-- Giả lập hành vi kế toán
UPDATE Department_Revenue_View
SET Total_Revenue = 999999
WHERE Department_Name = 'Nội';



