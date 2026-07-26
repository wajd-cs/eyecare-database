-- ============================================
-- EyeCare Database
-- Relational Database & Data Analysis Project
-- ============================================

CREATE DATABASE IF NOT EXISTS EyeCare;
USE EyeCare;

DROP TABLE IF EXISTS ORDER_PRODUCT;
DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS PRODUCT;
DROP TABLE IF EXISTS CUSTOMER;

-- ===== TABLE CREATION =====
CREATE TABLE CUSTOMER (
    Customer_ID INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE PRODUCT (
    Product_ID INT PRIMARY KEY,
    Brand VARCHAR(50) NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

CREATE TABLE ORDERS (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE NOT NULL,
    Total_Price DECIMAL(10,2) NOT NULL,
    Customer_ID INT NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES CUSTOMER(Customer_ID)
);

CREATE TABLE ORDER_PRODUCT (
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES ORDERS(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID)
);

-- ===== DATA POPULATION =====
INSERT INTO CUSTOMER VALUES
(1, 'Lamar', 'Batouk', '0501111111'),
(2, 'Raghad', 'Almatrfy', '0502222222'),
(3, 'Wajd', 'Al-Haibi', '0503333333'),
(4, 'Sara', 'Ali', '0504444444'),
(5, 'Nora', 'Ahmed', '0505555555');

INSERT INTO PRODUCT VALUES
(101, 'Ray-Ban', 'Sunglasses', 450.00),
(102, 'Essilor', 'Medical', 650.00),
(103, 'Gucci', 'Sunglasses', 900.00),
(104, 'Oakley', 'Sunglasses', 700.00),
(105, 'Zeiss', 'Medical', 500.00);

INSERT INTO ORDERS VALUES
(1001, '2026-04-10', 450.00, 1),
(1002, '2026-04-11', 650.00, 2),
(1003, '2026-04-12', 900.00, 3),
(1004, '2026-04-13', 700.00, 4),
(1005, '2026-04-14', 500.00, 5);

INSERT INTO ORDER_PRODUCT VALUES
(1001, 101),
(1002, 102),
(1003, 103),
(1004, 104),
(1005, 105);

-- ===== BASIC QUERIES =====
SELECT * FROM CUSTOMER;
SELECT * FROM PRODUCT;
SELECT * FROM ORDERS;
SELECT * FROM ORDER_PRODUCT;

-- Customers with a specific phone prefix
SELECT Customer_ID, First_Name, Last_Name, Phone
FROM CUSTOMER
WHERE Phone LIKE '0503%';

-- Total orders and spending per customer
SELECT Customer_ID, COUNT(*) AS Total_Orders, SUM(Total_Price) AS Total_Amount
FROM ORDERS
GROUP BY Customer_ID;

-- ===== 4-TABLE JOIN (ORDER HISTORY REPORT) =====
SELECT C.First_Name, C.Last_Name, P.Brand, P.Type, P.Price
FROM CUSTOMER C
JOIN ORDERS O ON C.Customer_ID = O.Customer_ID
JOIN ORDER_PRODUCT OP ON O.Order_ID = OP.Order_ID
JOIN PRODUCT P ON OP.Product_ID = P.Product_ID;

-- ===== SUBQUERY: ABOVE-AVERAGE ORDERS =====
SELECT Order_ID, Total_Price
FROM ORDERS
WHERE Total_Price > (
    SELECT AVG(Total_Price) FROM ORDERS
);

-- ===== REPORTING VIEW =====
CREATE VIEW Customer_Orders_View AS
SELECT C.First_Name, C.Last_Name, O.Order_ID, O.Total_Price
FROM CUSTOMER C
JOIN ORDERS O ON C.Customer_ID = O.Customer_ID;

SELECT * FROM Customer_Orders_View;
