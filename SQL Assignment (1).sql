# Question 1 : Explain the fundamental differences between DDL, DML, and DQL
# commands in SQL. Provide one example for each type of command.

# DDL (Data Definition Language) : DDL commands control structure of database or table.
# We can create, Alter, Drop, and truncate
# Example : 
create database Students_details;
use students_details;
create table Students (
Roll_no int primary key,
Name char(50),
Marks int
);

# DML (Data Manipulation Language) : It is used manipulate data in a database.
# It includes commands like Update, insert, delete and retrieve
Insert into Students (Roll_no, Name, Marks) values 
(101, 'Satya', 80),
(102, 'Ajay', 77),
(103, 'Sunil', 85),
(104, 'Sushil', 97);

# DQL (Data Query Language) : It is used to fetch or retrieve data from a database
# it does not change data. It only reads data.
# The main DQL command is : SELECT
# For all data we use * this

select * from Students;

# For specific data we will use column name
select Name, Roll_no from Students;


# Question 2 : What is the purpose of SQL constraints? Name and describe three common types
# of constraints, providing a simple scenario where each would be useful

# Constraints : A constraint is a rule applied on a table column to restrict the type of data that can be stored.
# It ensures data accuracy.
# it maintains data integrity.
# It prevents wrong or invalid data.

# 1 : Unique : it ensures all values in a coulumn are different and also null is allowed.
# Not Null : it ensures a column cannot have null value.
# Primary Key : A primary key is a column (or sets of columns) that uniquely identifies each row in a table.
# It must be unique.
# it cannot be null or duplicate
# one table can have only one primary key.

# Question 3 : Explain the difference between LIMIT and OFFSET clauses in SQL. How
# would you use them together to retrieve the third page of results, assuming each page has 10 records?

# Limit : LIMIT is used to restrict the number of rows returned in a query.
select * from students
limit 3;

# Offset : OFFSET is used to skip a specific number of rows before starting to return rows.
select * from students 
limit 3 offset 1;

# would you use them together to retrieve the third page of results, assuming each page has 10 records?
# it means total 1 page = 10 records then 3 page = 30 recors
# If I want to see the 3 page of results then I will have to skip 20 records
select * from students
limit 10 offset 20;

# Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main
# benefits? Provide a simple SQL example demonstrating its usage.

# Common Table Expression : A Common Table Expression (CTE) is a temporary result set defined using the WITH keyword that 
# you can reference within a SELECT, INSERT, UPDATE, or DELETE statement.
# It exists only for the duration of that query

# Benefit : Improve Readability, Reusability in Same Query, Useful for Complex Calculations

WITH avg_marks AS (
    SELECT AVG(marks) AS average_marks
    FROM students
)
SELECT name, marks
FROM students, avg_marks
WHERE students.marks > avg_marks.average_marks;

# Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly
# explain the first three normal forms (1NF, 2NF, 3NF).

# Normalization : It is the process of organizing data is a database to - Remove duplicate, Reduce data redundancy, Improve data consistancy.
# it divides large table into smaller relate table.

# 1F : No repeating groups
#      Each column must contain atomic (single) values

# 2F : Must be in 1NF
#      No partial dependency (Non-key column should depend on full primary key)

# 3F : Must be in 2NF
#      No transitive dependency  (Non-key column should not depend on another non-key column)



# Question 6:
create database EcommerceDB;
use EcommerceDB;
# 1.
create table Categories (
CategoryID INT Primary Key,
CategoryName Varchar(50) Not Null unique
);

create table Products (
ProductID INT Primary Key,
ProductName Varchar(100) NOT NULL UNIQUE,
CategoryID INT, 
Foreign Key (CategoryID) references categories(CategoryID),
Price Decimal(10, 2) NOT NULL,
StockQuantity INT
);

Create table Customers (
CustomerID INT Primary key,
CustomerName Varchar(100) NOT Null,
Email varchar(100) UNIQUE,
JoinDate date
);

create table Orders (
OrderID INT Primary key,
CustomerID INT,
foreign key (CustomerID) references customers(CustomerId),
OrderDate Date Not Null,
TotalAmount decimal(10, 2)
);

# 2.
Insert Into Categories (CategoryID, CategoryName) values
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

select * from Categories;

# For Products Table
Insert Into Products(ProductID, ProductName, CategoryID, Price, StockQuantity) values
(101, 'Laptop Pro', 1, 1200.00, 50), 
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75, 80),
(105, 'Novel: The Great SQL', 2, 25, 120),
(106, 'Wireless Earbuds', 1, 150, 100),
(107, 'Blender X', 3, 120, 60),
(108, 'T-Shirt Casual', 4, 20, 300);

select * from products;

Insert Into Customers (CustomerID, CustomerName, Email, JoinDate) values
(1, 'Alice Wonderland', 'alice@exampli.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@exampli.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@exampli.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@exampli.com', '2021-04-26');

select * from customers;

Insert Into Orders (OrderID, CustomerID, OrderDate, TotalAmount) values
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145),
(1004, 3, '2023-01-14', 150),
(1005, 2, '2023-09-24', 120),
(1006, 1, '2023-06-19', 20);

select * from orders;


#Question 7 : Generate a report showing CustomerName, Email, and the
# TotalNumberofOrders for each customer. Include customers who have not placed
# any orders, in which case their TotalNumberofOrders should be 0. Order the results by CustomerName.

SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.Email
ORDER BY c.CustomerName;

# Question 8 : Retrieve Product Information with Category: Write a SQL query to
# display the ProductName, Price, StockQuantity, and CategoryName for all
# products. Order the results by CategoryName and then ProductName alphabetically

SELECT 
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM Products p
INNER JOIN Categories c
    ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;


# Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a
# Window Function (specifically ROW_NUMBER() or RANK()) to display the
# CategoryName, ProductName, and Price for the top 2 most expensive products in each CategoryName

WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    INNER JOIN Categories c
        ON p.CategoryID = c.CategoryID
)
SELECT 
    CategoryName,
    ProductName,
    Price
FROM RankedProducts
WHERE rn <= 2
ORDER BY CategoryName, Price DESC;

use sakila;
select * from 