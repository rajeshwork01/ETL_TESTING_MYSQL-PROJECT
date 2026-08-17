-- Section 1 – Employee Management (Tasks 1 - 10)

-- Task 1 
-- The HR team wants a report showing all employees who joined after 01-Jan-2023 and whose 
-- salary is greater than the average salary of all employees. 
-- Display: 
-- • Employee Name 
-- • Department 
-- • Joining Date 
-- • Salary 
-- Sort the result by Salary in descending order. 

CREATE DATABASE Section_1;

use Section_1;

CREATE TABLE Employees (
Emp_ID INT PRIMARY KEY,
Emp_Name VARCHAR(50),
Department VARCHAR(30),
Joining_Date DATE,
Salary DECIMAL(10,2),
Emp_Status VARCHAR(10)
);

INSERT INTO Employees 
(Emp_ID,Emp_Name,Department,Joining_Date,Salary,Emp_Status)
VALUES
(101,'RAJESH','IT','2023-02-15',85000,'Active'),
(102,'KUMAR','FINANCE','2022-11-20',65000,'Active'),
(103,'ARUN','HR','2024-01-10',95000,'Active'),
(104,'AJAY','SALES','2021-08-25',40000,'Inactive'),
(105,'ROCK','MARKETING','2023-07-18',72000,'Active'),
(106,'RAJ','IT','2023-03-12',55000,'Active'),
(107,'ROMAN','FINANCE','2022-05-20',45000,'Active'),
(108,'ROCK','HR','2021-06-30',38000,'Active'),
(109,'PRIYA','SALES','2024-02-01',62000,'Active'),
(110,'SANTHIYA','MARKETING','2023-09-15',48000,'Active'),
(111,'ARJUN','IT','2022-10-10',35000,'Active'),
(112,'DEEPAK','FINANCE','2023-04-18',42000,'Active'),
(113,'PRAVEEN','HR','2024-01-15',50000,'Active'),
(114,'ANAND','SALES','2021-03-22',39000,'Inactive'),
(115,'RAM','MARKETING','2023-08-08',45000,'Active');

select
Emp_Name,
Department,
Joining_Date,
Salary
from Employees
where Joining_Date >  '2023-01-01'
and salary > (select avg(salary) from employees)
order by salary desc;

-- Task 2
-- Management wants to identify departments where the total salary expense exceeds ₹500,000. 
-- Display: 
-- • Department 
-- • Total Employees 
-- • Total Salary 
-- Only display departments satisfying the condition. 

select Department,
count(*) As TotalEmployees,
sum(salary) as TotalSalary
from Employees
group by Department
having sum(salary) > 500000; 

-- Task 3 
-- The HR department wants to identify employees who earn more than every employee in the 
-- Sales department. 
-- Display: 
-- • Employee Name 
-- • Department 
-- • Salary 

select Emp_Name,Department,Salary
from employees
where salary > all (select salary from employees
where department = 'sales');

-- Task 4 
-- Generate a report displaying the top 5 highest-paid employees in each department. 
-- Display: 
-- • Employee Name 
-- • Department 
-- • Salary 
-- • Rank

SELECT Emp_Name,Department,Salary,
rank() over (partition by department order by salary desc) as rank_salary
from employees
limit 5;

-- Task 5 
-- Display employees whose salary is greater than the average salary of their own department.

select Emp_Name,Department,Salary
from employees e
where salary > ( select avg(salary)
from employees
where Department = e.Department);

-- Task 6 
-- Find departments where no employee earns less than ₹40,000. 

select department
from employees
group by department
having min(salary) < 40000;

-- Task 7 
-- Display employees whose names start with 'A' or end with 'N' and whose salary is between ₹40,000 and ₹90,000. 

select Emp_Name,Department,Salary
from employees
where (Emp_Name like 'A%' AND Emp_Name like '%N')
AND Salary between 40000 AND 90000;

-- Task 8 
-- Generate a report showing the second highest salary in every department.

	SELECT Department, 
    Salary AS SecondHighestSalary 
    FROM ( SELECT Department, Salary, 
    DENSE_RANK() OVER 
    ( 
    PARTITION BY Department 
    ORDER BY Salary DESC ) 
    AS RankNum FROM Employees ) 
    Employees WHERE RankNum = 2;
    
-- Task 9 
-- Display employees who never received a promotion.

SELECT
Emp_ID,
Emp_Name,
Department,
Salary
FROM Employees
WHERE Promotion_Date IS NULL;

-- Task 10 
-- Create a reusable View that displays only active employees working in the IT department.

create VIEW Active_It_Employees as
select 
Emp_ID,
Emp_Name,
Department ,
Joining_Date ,
Salary,
Emp_Status
from employees
where Department = 'IT'
AND Emp_Status = 'Active';

select * from active_it_employees;


-- Section 2 – Customer & Orders (Tasks 11–20) 
-- Task 11 
-- Find customers who placed more than five orders.


create database section_2;

use section_2;

CREATE TABLE Customers (
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(50),
City VARCHAR(30)
);

INSERT INTO Customers (Customer_ID,Customer_Name,City)
VALUES
(1,'Arun','Chennai'),
(2,'Bala','Coimbatore'),
(3,'Charles','Madurai'),
(4,'Divya','Salem'),
(5,'Esha','Chennai'),
(6,'Farhan','Trichy'),
(7,'Gokul','Vellore'),
(8,'Harini','Erode'),
(9,'Ishaan','Chennai'),
(10,'John','Madurai'),
(11,'Keerthi','Salem'),
(12,'Lakshmi','Trichy');

select * from Customers;

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Department VARCHAR(30),
    Price DECIMAL(10,2));

INSERT INTO Products (Product_ID,Product_Name,Department,Price) 
VALUES
(101,'Laptop','Electronics',60000),
(102,'Mouse','Electronics',800),
(103,'Keyboard','Electronics',1500),
(104,'Office Chair','Furniture',7000),
(105,'Study Table','Furniture',12000),
(106,'Notebook','Stationery',100),
(107,'Printer','Electronics',15000),
(108,'Pen Pack','Stationery',250);

select * from Products;

CREATE TABLE Orders (
Order_ID INT PRIMARY KEY,
Customer_ID INT,
Product_ID INT,
Order_Date DATE,
Quantity INT,
Total_Amount DECIMAL(10,2)
);
    
INSERT INTO Orders ( Order_ID,Customer_ID,Product_ID,Order_Date,Quantity,Total_Amount)
VALUES
(1001,1,101,'2026-01-10',1,60000),
(1002,1,102,'2026-02-05',2,1600),
(1003,1,103,'2026-03-12',1,1500),
(1004,1,104,'2026-04-15',1,7000),
(1005,1,105,'2026-05-08',1,12000),
(1006,1,106,'2026-06-20',5,500),
(1007,1,108,'2026-07-08',8,2000),
(1008,1,107,'2026-08-21',1,15000),
(1009,2,101,'2026-01-15',1,60000),
(1010,2,104,'2026-02-18',1,7000),
(1011,2,108,'2026-03-11',4,1000),
(1012,3,107,'2026-01-20',1,15000),
(1013,3,106,'2026-02-25',10,1000),
(1014,3,105,'2026-05-15',1,12000),
(1015,4,101,'2026-04-18',1,60000),
(1016,5,104,'2026-03-05',1,7000),
(1017,1,102,'2026-06-10',1,12000),
(1018,6,107,'2026-07-14',1,15000),
(1019,7,101,'2026-08-02',1,60000),
(1020,7,108,'2026-08-18',10,2500),
(1021,8,106,'2026-09-09',20,2000),
(1022,8,104,'2026-10-01',1,7000),
(1023,9,101,'2026-11-13',1,60000),
(1024,10,107,'2026-12-05',1,15000),
(1025,1,108,'2026-07-08',8,2000);

select * from orders;
select * from Customers;

select c.customer_id,c.customer_name,
count(o.order_id) as total_orders
from Customers c 
join orders o
on c.customer_id = o.Customer_ID
group by c.customer_id, c.customer_Name
having count(o.order_id) > 5;

-- Task 12 
-- Display customers whose total purchase amount is greater than the average purchase amount of all customers. 
 
select c.customer_id,c.customer_name,
sum(Total_Amount) as Total_purchase
from Customers c 
join orders o
on c.customer_id = o.Customer_ID
group by c.customer_id, c.customer_Name
having sum(o.Total_Amount) > 
(
select avg(customer_total)
from (
SELECT SUM(Total_Amount) AS Customer_Total
FROM Orders
GROUP BY Customer_ID
) AS Avg_Purchase
);

-- Task 13 
-- Display the top 10 customers based on total spending.

SELECT
C.Customer_ID,
C.Customer_Name,
SUM(O.Total_Amount) AS Total_Spending
FROM Customers C
JOIN Orders O
ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Customer_Name
ORDER BY Total_Spending DESC
LIMIT 10;

-- Task 14 
-- Find customers who have never placed an order.

SELECT 
C.Customer_ID,
C.Customer_Name
FROM Customers C
LEFT JOIN Orders O
ON C.Customer_ID = O.Customer_ID
WHERE O.Order_ID IS NULL;

-- Task 15 
-- Generate monthly revenue along with the previous month's revenue.

WITH MonthlyRevenue AS (
SELECT
DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
SUM(Total_Amount) AS Revenue
FROM Orders
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT
Sales_Month,
Revenue,
LAG(Revenue) OVER (
ORDER BY Sales_Month
) AS Previous_Month_Revenue
FROM MonthlyRevenue
ORDER BY Sales_Month;

-- Task 16 
-- Find the month having the highest sales.

SELECT
YEAR(Order_Date) AS Year,
MONTH(Order_Date) AS Month,
SUM(Total_Amount) AS Total_Sales
FROM Orders
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Total_Sales DESC
LIMIT 1;

-- Task 17 
-- Display products that were ordered in every month of the current year. 

SELECT
    Product_ID
FROM Orders
WHERE YEAR(Order_Date) = YEAR(CURDATE())
GROUP BY Product_ID
HAVING COUNT(DISTINCT MONTH(Order_Date)) = 12;

-- Task 18 
-- Generate department-wise revenue using CTE. 

WITH DepartmentRevenue AS
(
SELECT
P.Department,
SUM(O.Total_Amount) AS Revenue
FROM Products P
JOIN Orders O
ON P.Product_ID = O.Product_ID
GROUP BY P.Department
)

SELECT *
FROM DepartmentRevenue;

-- Task 19 
-- Create a View that displays customer order history.

CREATE VIEW Customer_Order_History AS
SELECT
c.Customer_ID,
c.Customer_Name,
o.Order_ID,
o.Product_ID,
o.Order_Date,
o.Quantity,
o.Total_Amount
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID; 

SELECT *
FROM Customer_Order_History;

-- Task 19 
-- Create a View that displays customer order history.

CREATE VIEW Customer_Order_History AS
SELECT
c.Customer_ID,
c.Customer_Name,
o.Order_ID,
o.Product_ID,
o.Order_Date,
o.Quantity,
o.Total_Amount
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID;

SELECT *
FROM Customer_Order_History;

-- Task 20 
-- Write a Stored Procedure that returns customer orders for a given customer ID.

DELIMITER //

CREATE PROCEDURE Customer_Orders(IN p_Customer_ID INT)
BEGIN
SELECT
Order_ID,
Customer_ID,
Product_ID,
Order_Date,
Quantity,
Total_Amount
FROM Orders
WHERE Customer_ID = p_Customer_ID;
END //
DELIMITER ;

CALL Customer_Orders(101);

-- Section 3 – Sales Analysis (Tasks 21–30) 
-- Task 21 
-- Display the top-selling product in each category

create database Section_3;

CREATE TABLE Sales (
Sale_ID INT PRIMARY KEY,
Product_ID INT,
Category VARCHAR(50),
Salesperson_ID INT,
Customer_ID INT,
Invoice_No VARCHAR(50),
Sale_Date DATE,
Quantity INT,
Amount DECIMAL(10,2)
);

INSERT INTO Sales
(Sale_ID, Product_ID, Category, Salesperson_ID, Customer_ID,Invoice_No, Sale_Date, Quantity, Amount)
VALUES
(1, 101, 'Electronics', 501, 1001, 'INV001', '2026-01-05', 2, 50000.00),
(2, 102, 'Electronics', 502, 1002, 'INV002', '2026-01-10', 1, 30000.00),
(3, 103, 'Furniture', 501, 1003, 'INV003', '2026-01-15', 3, 45000.00),
(4, 104, 'Clothing', 503, 1004, 'INV004', '2026-02-02', 5, 25000.00),
(5, 105, 'Furniture', 502, 1005, 'INV005', '2026-02-10', 2, 40000.00),
(6, 106, 'Electronics', 504, 1001, 'INV006', '2026-02-18', 1, 55000.00),
(7, 107, 'Clothing', 503, 1006, 'INV007', '2026-03-05', 4, 20000.00),
(8, 108, 'Furniture', 501, 1007, 'INV008', '2026-03-12', 2, 60000.00),
(9, 109, 'Electronics', 504, 1008, 'INV009', '2026-03-20', 3, 75000.00),
(10, 110, 'Clothing', 502, 1009, 'INV010', '2026-04-01', 6, 30000.00);

CREATE TABLE Salesperson (
Salesperson_ID INT PRIMARY KEY,
Salesperson_Name VARCHAR(100)
);

INSERT INTO Salesperson VALUES
(1,'Ramesh'),
(2,'Suresh'),
(3,'Karthik'),
(4,'Arun'),
(5,'Vijay');

WITH P AS
(
SELECT
Product_ID,
Category,
SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Product_ID, Category
),
R AS
(
SELECT *,
DENSE_RANK() OVER
(
PARTITION BY Category
ORDER BY Total_Quantity DESC
) AS Rnk
FROM P
)
SELECT *
FROM R
WHERE Rnk = 1;

-- Task 22 
-- Find categories whose total sales exceed the company average.

WITH C AS
(
SELECT Category, SUM(Amount) AS Total_Sales
FROM Sales
GROUP BY Category
)
SELECT *
FROM C
WHERE Total_Sales > (SELECT AVG(Total_Sales) FROM C);

-- Task 23 
-- Display the top three salespersons using DENSE_RANK().

WITH S AS
(
SELECT
Salesperson_ID,
SUM(Amount) AS Total_Sales
FROM Sales
GROUP BY Salesperson_ID
),
R AS
(
SELECT *,
DENSE_RANK() OVER
(ORDER BY Total_Sales DESC) AS Rnk
FROM S
)
SELECT *
FROM R
WHERE Rnk <= 3;

-- Task 24 
-- Find duplicate invoices.

SELECT
Invoice_No,
COUNT(*) AS Duplicate_Count
FROM Sales
GROUP BY Invoice_No
HAVING COUNT(*) > 1;

-- Task 25 
-- Generate a running total of sales. 

SELECT
Sale_Date,
Amount,
SUM(Amount) OVER
(
ORDER BY Sale_Date
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
) AS Running_Total
FROM Sales;

-- Task 26 
-- Display daily sales with previous day sales and next day sales. 

WITH D AS
(
SELECT
Sale_Date,
SUM(Amount) AS Daily_Sales
FROM Sales
GROUP BY Sale_Date
)
SELECT
Sale_Date,
Daily_Sales,
LAG(Daily_Sales) OVER
(ORDER BY Sale_Date) AS Previous_Day,
LEAD(Daily_Sales) OVER
(ORDER BY Sale_Date) AS Next_Day
FROM D;

-- Task 27 
-- Find the longest gap between two customer purchases.	

WITH P AS
(
SELECT DISTINCT Customer_ID, Sale_Date
FROM Sales
),
G AS
(
SELECT
Customer_ID,
Sale_Date,
LEAD(Sale_Date) OVER
(
PARTITION BY Customer_ID
ORDER BY Sale_Date
) AS Next_Date
FROM P
)
SELECT
Customer_ID,
Sale_Date,
Next_Date,
DATEDIFF(Next_Date, Sale_Date) AS Gap_Days
FROM G
WHERE Next_Date IS NOT NULL
ORDER BY Gap_Days DESC
LIMIT 1;

-- Task 28 
-- Identify products that were never sold.

SELECT
p.Product_ID,
p.Product_Name
FROM Product p
LEFT JOIN Sales s
ON p.Product_ID = s.Product_ID
WHERE s.Product_ID IS NULL;

-- Task 29 
-- Create a Temporary Table containing products sold in the last 30 days and generate three 
-- different reports from it. 

CREATE TEMPORARY TABLE Recent_Sales AS
SELECT *
FROM Sales
WHERE Sale_Date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT Product_ID, SUM(Quantity) AS Total_Quantity
FROM Recent_Sales
GROUP BY Product_ID;

SELECT Category, SUM(Amount) AS Total_Sales
FROM Recent_Sales
GROUP BY Category;

SELECT Sale_Date, SUM(Amount) AS Daily_Sales
FROM Recent_Sales
GROUP BY Sale_Date;

-- Task 30 
-- Create an Index strategy to improve the performance of frequently executed sales reports.

CREATE INDEX idx_sales_date
ON Sales(Sale_Date);
CREATE INDEX idx_sales_product
ON Sales(Product_ID);
CREATE INDEX idx_sales_customer
ON Sales(Customer_ID);
CREATE INDEX idx_sales_salesperson
ON Sales(Salesperson_ID);

-- Section 4 – Banking Scenarios (Tasks 31–40)
-- Task 31 
-- Display customers whose account balance is greater than the average balance of their branch. 

create database Section_4;

CREATE TABLE Branch (
Branch_ID INT PRIMARY KEY,
Branch_Name VARCHAR(100),
Location VARCHAR(100)
);

INSERT INTO Branch VALUES
(101, 'Chennai Main', 'Chennai'),
(102, 'Tambaram', 'Chennai'),
(103, 'Bangalore Main', 'Bangalore'),
(104, 'Coimbatore', 'Coimbatore'),
(105, 'Madurai', 'Madurai'),
(106, 'Salem', 'Salem');

CREATE TABLE Customer (
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(100),
Branch_ID INT,
FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);

INSERT INTO Customer VALUES
(1, 'Arun', 101),
(2, 'Bala', 101),
(3, 'Charan', 102),
(4, 'Deepak', 102),
(5, 'Elango', 103),
(6, 'Farooq', 103),
(7, 'Gokul', 104),
(8, 'Hari', 104),
(9, 'Imran', 105),
(10, 'Karthik', 105),
(11, 'Lokesh', 106),
(12, 'Manoj', 106);

CREATE TABLE Account (
Account_ID INT PRIMARY KEY,
Customer_ID INT,
Account_Type VARCHAR(50),
Balance DECIMAL(12,2),
FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Account VALUES
(1001, 1, 'Savings', 50000),
(1002, 1, 'Current', 30000),
(1003, 2, 'Savings', 75000),
(1004, 3, 'Savings', 40000),
(1005, 4, 'Current', 70000),
(1006, 5, 'Savings', 80000),
(1007, 6, 'Savings', 60000),
(1008, 7, 'Current', 90000),
(1009, 8, 'Savings', 55000),
(1010, 9, 'Savings', 100000),
(1011, 10, 'Current', 45000),
(1012, 11, 'Savings', 65000),
(1013, 12, 'Savings', 35000);

CREATE TABLE Transactions (
Transaction_ID INT PRIMARY KEY,
Account_ID INT,
Customer_ID INT,
Transaction_Type VARCHAR(50),
Amount DECIMAL(12,2),
Transaction_Date DATE,
FOREIGN KEY (Account_ID) REFERENCES Account(Account_ID),
FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Transactions VALUES
(1,1001,1,'Deposit',10000,'2026-08-01'),
(2,1001,1,'Withdrawal',5000,'2026-08-05'),
(3,1002,1,'Deposit',15000,'2026-07-20'),
(4,1003,2,'Deposit',20000,'2026-08-02'),
(5,1004,3,'Deposit',10000,'2026-06-15'),
(6,1005,4,'Withdrawal',5000,'2026-07-10'),
(7,1006,5,'Deposit',25000,'2026-08-03'),
(8,1007,6,'Deposit',15000,'2026-05-10'),
(9,1008,7,'Deposit',30000,'2026-08-04'),
(10,1009,8,'Withdrawal',5000,'2026-04-10'),
(11,1010,9,'Deposit',20000,'2026-08-06'),
(12,1011,10,'Deposit',10000,'2026-03-01'),
(13,1012,11,'Deposit',12000,'2026-08-07'),
(14,1013,12,'Deposit',8000,'2025-12-01');

SELECT
c.Customer_ID,
c.Customer_Name,
c.Branch_ID,
a.Balance
FROM Customer c
JOIN Account a
ON c.Customer_ID = a.Customer_ID
WHERE a.Balance >
(
SELECT AVG(a2.Balance)
FROM Customer c2
JOIN Account a2
ON c2.Customer_ID = a2.Customer_ID
WHERE c2.Branch_ID = c.Branch_ID
);

-- Task 32 
-- Generate the top five branches based on total deposits. 

SELECT
b.Branch_ID,
b.Branch_Name,
SUM(t.Amount) AS Total_Deposits
FROM Branch b
JOIN Customer c
ON b.Branch_ID = c.Branch_ID
JOIN Transactions t
ON c.Customer_ID = t.Customer_ID
WHERE t.Transaction_Type = 'Deposit'
GROUP BY b.Branch_ID, b.Branch_Name
ORDER BY Total_Deposits DESC
LIMIT 5;

-- Task 33 
-- Find customers having multiple account types.

SELECT
c.Customer_ID,
c.Customer_Name,
COUNT(DISTINCT a.Account_Type) AS Account_Type_Count
FROM Customer c
JOIN Account a
ON c.Customer_ID = a.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING COUNT(DISTINCT a.Account_Type) > 1;

-- Task 34 
-- Display the latest transaction of every customer. 

SELECT
t.Customer_ID,
c.Customer_Name,
t.Transaction_ID,
t.Transaction_Type,
t.Amount,
t.Transaction_Date
FROM Transactions t
JOIN Customer c
ON t.Customer_ID = c.Customer_ID
WHERE t.Transaction_Date =
(
SELECT MAX(t2.Transaction_Date)
FROM Transactions t2
WHERE t2.Customer_ID = t.Customer_ID
);

-- Task 35 
-- Identify inactive customers who have not performed any transactions in the last six months.

SELECT
c.Customer_ID,
c.Customer_Name
FROM Customer c
WHERE NOT EXISTS
(
SELECT 1
FROM Transactions t
WHERE t.Customer_ID = c.Customer_ID
AND t.Transaction_Date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
);

-- Task 36 
-- Create a View for branch-wise transaction summary. 

CREATE VIEW Branch_Transaction_Summary AS
SELECT
b.Branch_ID,
b.Branch_Name,
COUNT(t.Transaction_ID) AS Total_Transactions,
SUM(t.Amount) AS Total_Amount,
AVG(t.Amount) AS Average_Amount
FROM Branch b
JOIN Customer c
ON b.Branch_ID = c.Branch_ID
JOIN Transactions t
ON c.Customer_ID = t.Customer_ID
GROUP BY
b.Branch_ID,
b.Branch_Name;

SELECT *
FROM Branch_Transaction_Summary;

-- Task 37 
-- Write a Stored Procedure that transfers money between two accounts while maintaining transaction consistency. 

DELIMITER //

CREATE PROCEDURE TransferMoney(
IN p_from_account INT,
IN p_to_account INT,
IN p_amount DECIMAL(12,2)
)
BEGIN
DECLARE v_balance DECIMAL(12,2);
START TRANSACTION;
SELECT Balance
INTO v_balance
FROM Account
WHERE Account_ID = p_from_account
FOR UPDATE;
IF v_balance >= p_amount THEN
UPDATE Account
SET Balance = Balance - p_amount
WHERE Account_ID = p_from_account;
UPDATE Account
SET Balance = Balance + p_amount
WHERE Account_ID = p_to_account;
COMMIT;
ELSE
ROLLBACK;
END IF;
END //
DELIMITER ;

CALL TransferMoney(1001, 1003, 5000);

-- Task 38 
-- Create a Trigger that stores deleted transaction details into an audit table.

CREATE TABLE Transaction_Audit (
Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
Transaction_ID INT,
Account_ID INT,
Customer_ID INT,
Transaction_Type VARCHAR(50),
Amount DECIMAL(12,2),
Transaction_Date DATE,
Deleted_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
Create Trigger
DELIMITER //

CREATE TRIGGER trg_transaction_delete
AFTER DELETE ON Transactions
FOR EACH ROW
BEGIN

INSERT INTO Transaction_Audit
(
Transaction_ID,
Account_ID,
Customer_ID,
Transaction_Type,
Amount,
Transaction_Date
)
VALUES
(
OLD.Transaction_ID,
OLD.Account_ID,
OLD.Customer_ID,
OLD.Transaction_Type,
OLD.Amount,
OLD.Transaction_Date
);
END //

DELIMITER ;

DELETE FROM Transactions
WHERE Transaction_ID = 14;

SELECT *FROM Transaction_Audit;

-- Task 39 
-- Create a BEFORE INSERT Trigger that prevents negative deposit amounts.

DELIMITER //

CREATE TRIGGER trg_prevent_negative_deposit
BEFORE INSERT ON Transactions
FOR EACH ROW
BEGIN
IF NEW.Transaction_Type = 'Deposit'
AND NEW.Amount < 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT ='Deposit amount cannot be negative';

END IF;

END //

DELIMITER ;

INSERT INTO Transactions
VALUES
(15, 1001, 1, 'Deposit', -5000, '2026-08-10');

-- Task 40 
-- Identify suspicious transactions where the transaction amount is three times greater than the 
-- customer's average transaction amount.

CREATE TABLE Transactions (
Transaction_ID INT PRIMARY KEY,
Customer_ID INT,
Transaction_Amount DECIMAL(10,2),
Transaction_Date DATE
);

INSERT INTO Transactions
(Transaction_ID, Customer_ID, Transaction_Amount, Transaction_Date)
VALUES
(101, 1, 1000.00, '2026-01-10'),
(102, 1, 1200.00, '2026-02-15'),
(103, 1, 1100.00, '2026-03-20'),
(104, 1, 10000.00, '2026-04-05'),
(105, 2, 2000.00, '2026-01-12'),
(106, 2, 2200.00, '2026-02-18'),
(107, 2, 2100.00, '2026-03-25'),
(108, 2, 15000.00, '2026-04-10'),
(109, 3, 500.00, '2026-01-15'),
(110, 3, 600.00, '2026-02-20'),
(111, 3, 550.00, '2026-03-22'),
(112, 3, 700.00, '2026-04-12');

SELECT
t.Transaction_ID,
t.Customer_ID,
t.Transaction_Amount,
t.Transaction_Date,
ROUND(a.Average_Amount, 2) AS Average_Amount
FROM Transactions t
JOIN (
SELECT
Customer_ID,
AVG(Transaction_Amount) AS Average_Amount
FROM Transactions
GROUP BY Customer_ID
) a
ON t.Customer_ID = a.Customer_ID
WHERE t.Transaction_Amount > 3 * a.Average_Amount;

-- Section 5 – ETL Testing Scenarios (Tasks 41-50)
-- Task 41 
-- Compare Source and Target tables and identify records that exist in Source but not in Target.

create database Section_5;

CREATE TABLE Source_Employee (
Emp_ID INT,
Emp_Name VARCHAR(100),
Department VARCHAR(50),
Salary DECIMAL(10,2),
Batch_ID INT
);

INSERT INTO Source_Employee VALUES
(1,'Arun','IT',75000,101),
(2,'Bala','IT',65000,101),
(3,'Anand','HR',85000,101),
(4,'Kumar','Sales',60000,102),
(5,'Ravi','Finance',70000,102);

CREATE TABLE Target_Employee (
Emp_ID INT,
Emp_Name VARCHAR(100),
Department VARCHAR(50),
Salary DECIMAL(10,2),
Batch_ID INT
);

INSERT INTO Target_Employee VALUES
(1,'Arun','IT',75000,101),
(2,'Bala','IT',60000,101),
(2,'Bala','IT',60000,101),
(4,'Kumar','Marketing',60000,102);

SELECT s.*
FROM Source_Employee s
LEFT JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE t.Emp_ID IS NULL;

-- Task 42 
-- Identify duplicate records after ETL execution.

SELECT
Emp_ID,
COUNT(*) AS Duplicate_Count
FROM Target_Employee
GROUP BY Emp_ID
HAVING COUNT(*) > 1;

-- Task 43 
-- Generate a data quality report showing NULL values for every column.

SELECT
SUM(Emp_ID IS NULL) AS Emp_ID_NULL,
SUM(Emp_Name IS NULL) AS Emp_Name_NULL,
SUM(Department IS NULL) AS Department_NULL,
SUM(Salary IS NULL) AS Salary_NULL,
SUM(Batch_ID IS NULL) AS Batch_ID_NULL
FROM Target_Employee;

-- Task 44 
-- Find records where Source and Target salary values do not match. 

SELECT
s.Emp_ID,
s.Salary AS Source_Salary,
t.Salary AS Target_Salary
FROM Source_Employee s
JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE s.Salary <> t.Salary;

-- Task 45 
-- Generate batch-wise record counts. 

SELECT
Batch_ID,
COUNT(*) AS Record_Count
FROM Target_Employee
GROUP BY Batch_ID
ORDER BY Batch_ID;

-- Task 46 
-- Find employees whose department changed after ETL loading.

SELECT
s.Emp_ID,
s.Department AS Source_Department,
t.Department AS Target_Department
FROM Source_Employee s
JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE s.Department <> t.Department;

-- Task 47 
-- Create a Temporary Table to store rejected records and generate validation reports.

CREATE TEMPORARY TABLE Rejected_Records AS
SELECT *
FROM Source_Employee
WHERE Emp_ID IS NULL
OR Emp_Name IS NULL
OR Department IS NULL
OR Salary IS NULL
OR Salary < 0;

SELECT COUNT(*) AS Rejected_Count
FROM Rejected_Records;

SELECT Department, COUNT(*) AS Rejected_Count
FROM Rejected_Records
GROUP BY Department;

SELECT *
FROM Rejected_Records
WHERE Salary < 0;

-- Task 48 
-- Create a Stored Procedure that validates incoming employee records before loading them into the 
-- target table. 

DELIMITER //

CREATE PROCEDURE ValidateEmployee(
IN p_Emp_ID INT,
IN p_Emp_Name VARCHAR(100),
IN p_Department VARCHAR(50),
IN p_Salary DECIMAL(10,2)
)
BEGIN
IF p_Emp_ID IS NULL THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Emp_ID cannot be NULL';
ELSEIF p_Emp_Name IS NULL OR p_Emp_Name = '' THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Emp_Name cannot be NULL';
ELSEIF p_Department IS NULL OR p_Department = '' THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Department cannot be NULL';
ELSEIF p_Salary IS NULL OR p_Salary < 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Invalid Salary';

ELSE
INSERT INTO Target_Employee
(Emp_ID, Emp_Name, Department, Salary)
VALUES
(p_Emp_ID, p_Emp_Name, p_Department, p_Salary);

END IF;

END //

DELIMITER ;



CALL ValidateEmployee(
    10,
    'Rajesh',
    'IT',
    65000
);

-- Task 49 
-- Create a Trigger that automatically records every INSERT, UPDATE, and DELETE performed 
-- on the Employee table into an Audit table. 

CREATE TABLE Employee_Audit (
Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
Emp_ID INT,
Action_Type VARCHAR(20),
Old_Name VARCHAR(100),
New_Name VARCHAR(100),
Old_Department VARCHAR(50),
New_Department VARCHAR(50),
Old_Salary DECIMAL(10,2),
New_Salary DECIMAL(10,2),
Action_Date DATETIME
);

INSERT
DELIMITER //

CREATE TRIGGER trg_emp_insert
AFTER INSERT ON Employee
FOR EACH ROW
BEGIN

INSERT INTO Employee_Audit
(
Emp_ID,
Action_Type,
New_Name,
New_Department,
New_Salary,
Action_Date
)
VALUES
(
NEW.Emp_ID,'INSERT',NEW.Emp_Name,NEW.Department,NEW.Salary,
NOW()
);

END //

DELIMITER ;
UPDATE
DELIMITER //

CREATE TRIGGER trg_emp_update
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN

    INSERT INTO Employee_Audit
    (
        Emp_ID,
        Action_Type,
        Old_Name,
        New_Name,
        Old_Department,
        New_Department,
        Old_Salary,
        New_Salary,
        Action_Date
    )
    VALUES
    (
        NEW.Emp_ID,
        'UPDATE',
        OLD.Emp_Name,
        NEW.Emp_Name,
        OLD.Department,
        NEW.Department,
        OLD.Salary,
        NEW.Salary,
        NOW()
    );

END //

DELIMITER ;
DELETE
DELIMITER //

CREATE TRIGGER trg_emp_delete
AFTER DELETE ON Employee
FOR EACH ROW
BEGIN

    INSERT INTO Employee_Audit
    (
        Emp_ID,
        Action_Type,
        Old_Name,
        Old_Department,
        Old_Salary,
        Action_Date
    )
    VALUES
    (
        OLD.Emp_ID,
        'DELETE',
        OLD.Emp_Name,
        OLD.Department,
        OLD.Salary,
        NOW()
    );

END //

DELIMITER ;


SELECT * FROM Employee_Audit;

-- Task 50 (Capstone Interview Scenario) 
-- A company has completed an ETL load from multiple source systems into a Data Warehouse.

-- 1. Source count
SELECT COUNT(*) FROM Source_Employee;

-- 2. Target count
SELECT COUNT(*) FROM Target_Employee;

-- 3. Missing records
SELECT s.*
FROM Source_Employee s
LEFT JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE t.Emp_ID IS NULL;

-- 4. Duplicate records
SELECT Emp_ID, COUNT(*)
FROM Target_Employee
GROUP BY Emp_ID
HAVING COUNT(*) > 1;

-- 5. Salary mismatch
SELECT s.Emp_ID, s.Salary, t.Salary
FROM Source_Employee s
JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE s.Salary <> t.Salary;

-- 6. Department mismatch
SELECT s.Emp_ID, s.Department, t.Department
FROM Source_Employee s
JOIN Target_Employee t
ON s.Emp_ID = t.Emp_ID
WHERE s.Department <> t.Department;








