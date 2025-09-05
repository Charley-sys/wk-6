-- ============================================================
-- Assignment: Joins and Relationships in SQL
-- ============================================================

/* ============================================================
   PART 1: DATABASE SETUP
   Creating tables and insert mock data for testing
============================================================ */

-- Drop and create database
DROP DATABASE IF EXISTS companyDB;
CREATE DATABASE companyDB;
USE companyDB;

-- Offices table
CREATE TABLE offices (
    officeCode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO offices (officeCode, city, country) VALUES
('1', 'Nairobi', 'Kenya'),
('2', 'Mombasa', 'Kenya'),
('3', 'Kampala', 'Uganda');

-- Employees table
CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY AUTO_INCREMENT,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    email VARCHAR(100),
    officeCode VARCHAR(10),
    FOREIGN KEY (officeCode) REFERENCES offices(officeCode)
);

INSERT INTO employees (firstName, lastName, email, officeCode) VALUES
('James', 'Otieno', 'james.otieno@company.com', '1'),
('Mary', 'Njeri', 'mary.njeri@company.com', '2'),
('Paul', 'Okoth', 'paul.okoth@company.com', '3');

-- Productlines table
CREATE TABLE productlines (
    productLine VARCHAR(50) PRIMARY KEY,
    textDescription VARCHAR(255)
);

INSERT INTO productlines (productLine, textDescription) VALUES
('Lab Equipment', 'Devices used in laboratory settings'),
('Consumables', 'Single-use medical items'),
('Imaging Devices', 'Medical imaging and scanning devices');

-- Products table
CREATE TABLE products (
    productCode INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(100),
    productVendor VARCHAR(100),
    productLine VARCHAR(50),
    FOREIGN KEY (productLine) REFERENCES productlines(productLine)
);

INSERT INTO products (productName, productVendor, productLine) VALUES
('Microscope', 'Olympus', 'Lab Equipment'),
('X-Ray Machine', 'GE Healthcare', 'Imaging Devices'),
('Gloves', 'MedSupply Ltd', 'Consumables');

-- Customers table
CREATE TABLE customers (
    customerNumber INT PRIMARY KEY AUTO_INCREMENT,
    customerName VARCHAR(100),
    contactLastName VARCHAR(50),
    contactFirstName VARCHAR(50)
);

INSERT INTO customers (customerName, contactLastName, contactFirstName) VALUES
('Kenyatta Hospital', 'Mwangi', 'John'),
('Aga Khan Hospital', 'Ali', 'Fatma'),
('Mulago Hospital', 'Okello', 'Peter');

-- Orders table
CREATE TABLE orders (
    orderNumber INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATE,
    shippedDate DATE,
    status VARCHAR(50),
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

INSERT INTO orders (orderDate, shippedDate, status, customerNumber) VALUES
('2025-01-01', '2025-01-05', 'Shipped', 1),
('2025-02-10', '2025-02-15', 'Pending', 2),
('2025-03-12', '2025-03-18', 'Shipped', 3),
('2025-04-20', '2025-04-25', 'Cancelled', 1),
('2025-05-15', '2025-05-20', 'Shipped', 2),
('2025-06-01', '2025-06-05', 'Processing', 3),
('2025-06-20', '2025-06-25', 'Shipped', 1),
('2025-07-10', '2025-07-15', 'Shipped', 2),
('2025-08-01', '2025-08-05', 'Pending', 3),
('2025-08-15', '2025-08-20', 'Shipped', 1);


/* ============================================================
   PART 2: ASSIGNMENT QUERIES
============================================================ */

-- ============================================================
-- Question 1 🧑‍💼
-- Get firstName, lastName, email, and officeCode of all employees
-- INNER JOIN employees with offices on officeCode
-- ============================================================
SELECT 
    e.firstName, 
    e.lastName, 
    e.email, 
    e.officeCode, 
    o.city AS officeCity,     
    o.country AS officeCountry
FROM employees e
INNER JOIN offices o 
    ON e.officeCode = o.officeCode;


-- ============================================================
-- Question 2 🛍️
-- Get productName, productVendor, and productLine from products
-- LEFT JOIN products with productlines on productLine
-- ============================================================
SELECT 
    p.productName, 
    p.productVendor, 
    p.productLine, 
    pl.textDescription AS productLineDescription
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;


-- ============================================================
-- Question 3 📦
-- Retrieve orderDate, shippedDate, status, and customerNumber 
-- for the first 10 orders
-- RIGHT JOIN customers with orders on customerNumber
-- ============================================================
SELECT 
    o.orderDate, 
    o.shippedDate, 
    o.status, 
    o.customerNumber, 
    c.customerName
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate ASC
LIMIT 10;
