-- Creating Database:
CREATE DATABASE Project2;

-- Using Database:
USE Project2;

-- Creating Customers table:
CREATE TABLE Customers(
  CustomerID INT PRIMARY KEY,
  FirstName VARCHAR(20) NOT NULL,
  LastName VARCHAR(20) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  RegistrationDate DATE
);

-- Inserting sample data into the customers table:
INSERT INTO Customers(CustomerId, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', '  john.doe@email.com  ', '22-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

-- Creating Orders table:
CREATE TABLE Orders(
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  OrderDate DATE,
  TotalAmount DECIMAL(10,2),
  FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)
);

-- Inserting sample data into the orders table:
INSERT INTO Orders(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

-- Creating Employees table:
CREATE TABLE Employees(
  EmployeeID INT PRIMARY KEY,
  FirstName VARCHAR(20) NOT NULL,
  LastName VARCHAR(20) NOT NULL,
  Department VARCHAR(10),
  HireDate DATE,
  Salary DECIMAL(10,2)
);

-- Inserting sample data into the employees table:
INSERT INTO Employees(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

-- INNER JOIN
SELECT * FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- LEFT JOIN
SELECT * FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN
SELECT * FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- FULL OUTER JOIN
SELECT * FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;
UNION
SELECT * FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID;

-- Subquery to find customers who have placed orders worth more than the average amount:
SELECT c.CustomerID, c.FirstName, c.LastName, o.TotalAmount FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) AS Average_Amount FROM Orders);

-- Subquery to find employees with salaries above the average salary:
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Extract the year and month from the OrderDate:
SELECT YEAR(OrderDate) AS 'Year', MONTH(OrderDate) AS 'Month' FROM Orders;

-- Calculate the difference in days between two dates (orders date and current date):
SELECT DATEDIFF(CURDATE(), OrderDate) AS 'Difference_in_Days' FROM Orders;

-- Format the OrderDate to a more readable format (e.g.'DD-MM-YYYY'):
SELECT OrderDate AS 'Unformatted_Date', DATE_FORMAT(OrderDate, '%d-%m-%Y') AS 'Formatted_Date' FROM Orders;

-- Concatenate FirstName and LastName to form a full name:
SELECT CONCAT(FirstName, ' ', LastName) AS 'FullName' FROM Customers;

-- Replace part of a string (e.g., replace 'John' with 'Jonathan'):
SELECT FirstName AS 'Before_Replace', REPLACE(FirstName, 'John', 'Jonathan') AS 'After_Replace' FROM Customers;

-- Convert FirstName to uppercase and LastName to lowercase:
SELECT FirstName, LastName, UPPER(FirstName) AS 'UpperCase', LOWER(LastName) AS 'LowerCase' FROM Customers;

-- Trim extra spaces from the Email field:
SELECT email AS 'Before_Trimming', TRIM(email) AS 'After_Trimming' FROM Customers;

-- Calculate the running total of TotalAmount for each order:
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER(ORDER BY OrderDate) AS 'Running_Total'
FROM Orders;

-- Rank orders based on TotalAmount using the RANK() function:
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount,
    RANK() OVER(ORDER BY TotalAmount DESC)
FROM Orders;

-- Assign a discount on TotalAmount in orders(e.g.,>1000: 10% off,>500: 5% off):
SELECT *,
    CASE
        WHEN TotalAmount > 1000 THEN '10% off'
        WHEN TotalAmount > 500 THEN '5% off'
        ELSE 'No Discount'
    END AS 'Discount'
FROM Orders;

-- Categorize employee's salaries as high, medium, or low:
SELECT *,
    CASE
        WHEN Salary >= 55000 THEN 'High'
        WHEN Salary >= 45000 THEN 'Medium'
        ELSE 'Low'
    END AS Salary_Category
FROM employees;
