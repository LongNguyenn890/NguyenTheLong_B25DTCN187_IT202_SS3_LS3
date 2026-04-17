create database customers_management;
use customers_management;

CREATE TABLE CUSTOMERS2 (
CustomerID INT PRIMARY KEY auto_increment,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, 
Status VARCHAR(20),
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)
);


INSERT INTO CUSTOMERS2 (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyen Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
('Le Van C', NULL, 'Hà Nội', '2025-01-15', 'Active' ),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ),
('Hoang An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );

select FullName, Email, City, LastPurchaseDate, Status from CUSTOMERS2
where Email is not null and status = 'active' and city = 'Hà Nội' and timestampdiff(month, LastPurchaseDate,'2026-04-01') >= 6;