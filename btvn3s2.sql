create database newCustom ; 
use newCustom; 

-- (Bảng cha)
CREATE TABLE IF NOT EXISTS customers (
    customerId INT PRIMARY KEY, 
    fullName VARCHAR(100) NOT NULL, 
    email VARCHAR(100) UNIQUE NOT NULL, 
    age INT CHECK (age >= 0)
);

--  (Bảng con)
CREATE TABLE IF NOT EXISTS orders (
    orderId INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    totalAmount DECIMAL(19, 4) NOT NULL,
    customerId INT NOT NULL,
    CONSTRAINT FK_Order_Customer 
    FOREIGN KEY (customerId) REFERENCES customers(customerId)
); 