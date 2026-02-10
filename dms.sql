CREATE TABLE RetailSales (
    SaleID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    SaleDate DATE
);



INSERT INTO RetailSales VALUES
(1, 'Amit Sharma', 'Kathmandu', 'Laptop', 'Electronics', 1, 80000, '2025-01-10'),
(2, 'Amit Sharma', 'Kathmandu', 'Mobile Phone', 'Electronics', 2, 40000, '2025-01-12'),
(3, 'Rina Thapa', 'Pokhara', 'Mobile Phone', 'Electronics', 1, 40000, '2025-01-15'),
(4, 'Suman Karki', 'Kathmandu', 'Office Chair', 'Furniture', 4, 15000, '2025-01-20'),
(5, 'Suman Karki', 'Kathmandu', 'Table', 'Furniture', 1, 20000, '2025-01-22'),
(6, 'Anil Gurung', 'Butwal', 'Laptop', 'Electronics', 2, 80000, '2025-01-25'),
(7, 'Rina Thapa', 'Pokhara', 'Table', 'Furniture', 3, 20000, '2025-01-26');



INSERT INTO RetailSales VALUES
(8,  'Amit Sharma',  'Kathmandu', 'Mouse',        'Electronics', 3, 1200,  '2025-02-01'),
(9,  'Rina Thapa',   'Pokhara',   'Keyboard',     'Electronics', 2, 2500,  '2025-02-02'),
(10, 'Anil Gurung',  'Butwal',    'Office Chair', 'Furniture',   1, 15000, '2025-02-03'),
(11, 'Suman Karki',  'Kathmandu', 'Laptop',       'Electronics', 1, 80000, '2025-02-04'),
(12, 'Bikash Rana',  'Biratnagar','Mobile Phone', 'Electronics', 2, 40000, '2025-02-05'),
(13, 'Bikash Rana',  'Biratnagar','Table',        'Furniture',   1, 20000, '2025-02-06'),
(14, 'Nisha Adhikari','Kathmandu','Keyboard',     'Electronics', 3, 2500,  '2025-02-07'),
(15, 'Nisha Adhikari','Kathmandu','Mouse',        'Electronics', 5, 1200,  '2025-02-07'),
(16, 'Anil Gurung',  'Butwal',    'Table',        'Furniture',   2, 20000, '2025-02-08'),
(17, 'Rina Thapa',   'Pokhara',   'Office Chair', 'Furniture',   2, 15000, '2025-02-09'),
(18, 'Amit Sharma',  'Kathmandu', 'Table',        'Furniture',   1, 20000, '2025-02-10'),
(19, 'Bikash Rana',  'Biratnagar','Laptop',       'Electronics', 1, 80000, '2025-02-11'),
(20, 'Suman Karki',  'Kathmandu', 'Mouse',        'Electronics', 4, 1200,  '2025-02-12');


SELECT * from retailsales;


-- Display total quantity sold for each ProductName.
SELECT quantity, productname from retailsales;

-- Show total sales amount (Quantity * UnitPrice) for each ProductName.
SELECT sum(quantity*unitprice), productname from retailsales group by productname;

-- Find the total number of sales records for each City.
SELECT distinct city,count(quantity) from retailsales group by city;

-- Display the total quantity sold by each CustomerName.
SELECT distinct CustomerName,count(quantity) from retailsales group by customername;

SELECT * from retailsales;
Show category-wise total quantity sold.
SELECT distinct Category,count(quantity) from retailsales group by Category;

Find the minimum unit price for each Category.
SELECT category,min(UnitPrice) from retailsales group by Category;

Display the maximum unit price for each ProductName.
SELECT distinct ProductName,max(UnitPrice) from retailsales group by ProductName;

Show the average unit price of products for each Category.
SELECT distinct Category,avg(UnitPrice) from retailsales group by Category;



SELECT * from retailsales;
Display total sales amount for each City.
SELECT distinct City,sum(quantity) from retailsales group by city;

Count how many times each ProductName was sold.
SELECT distinct count(ProductName),ProductName from retailsales group by ProductName;


Display products whose total quantity sold is greater than 3.
SELECT distinct sum(Quantity) as ajay ,ProductName from retailsales group by ProductName having sum(Quantity) > 3;

Find customers whose total purchase amount exceeds 100,000.
SELECT distinct sum(UnitPrice) as ajay ,CustomerName from retailsales group by customername
having sum(UnitPrice)  > 100000;

Show cities where total sales amount is more than 150,000.
SELECT distinct sum(UnitPrice) as ajay ,City from retailsales group by city
having sum(UnitPrice)  > 150000;

SELECT * from retailsales;

Display categories having more than 5 items sold in total.
SELECT distinct count(category),category as ajay  from retailsales group by category
having count(category)  > 5;

Find products that were sold more than 2 times.
SELECT distinct count(ProductName),productname from retailsales group by productname
having count(ProductName)  > 2;

Display customers who purchased more than 5 items in total.
SELECT distinct sum(Quantity),CustomerName from retailsales group by CustomerName
having sum(Quantity)  > 5;

Show categories whose average unit price is greater than 20,000.
SELECT distinct avg(UnitPrice),Category from retailsales group by Category
having avg(UnitPrice)  >   20000;

Display cities having more than 3 sales records.
SELECT distinct count(city),Category from retailsales group by Category
having COUNT(City)  >  3;


SELECT * from retailsales;
Find products whose total sales amount exceeds 50,000.
SELECT distinct sum(UnitPrice),Category from retailsales group by Category
having sum(UnitPrice)  >  50000;

Show customers who have made more than one purchase.
SELECT distinct count(CustomerName),CustomerName from retailsales group by CustomerName
having count(CustomerName)  >  1;


Display customers who purchased products from more than one category.
SELECT * from retailsales;
SELECT count(category),CustomerName from retailsales group by CustomerName
having count(Category)  >  1;


Find products that were sold in more than one city.
SELECT count(city),city from retailsales group by City
having count(city)  >  1;


Display cities where more than 2 different products were sold.
SELECT count(ProductName),city from retailsales group by City
having count(productname)  > 2  ;

Find categories having more than 2 different products sold.

SELECT count(ProductName),Category from retailsales group by Category
having count(productname)  > 2  ;


Display customers whose average purchase amount per sale is greater than 30,000.
SELECT sum(UnitPrice),CustomerName from retailsales group by CustomerName
having sum(UnitPrice)  > 30000  ;


Show products where average quantity per sale is greater than 2.
SELECT avg(Quantity),ProductName from retailsales group by ProductName
having AVG(Quantity)  > 2  ;


Find customers who made purchases on more than one date.
SELECT count(SaleDate),CustomerName from retailsales group by CustomerName
having COUNT(SaleDate)  > 1  ;

SELECT * from retailsales;

Display products sold on more than 3 different days.
SELECT count(SaleDate),ProductName from retailsales group by ProductName
having COUNT(SaleDate)  > 3 ;

Show cities where customers purchased both Electronics and Furniture.
SELECT  DISTINCT count(category),city from retailsales group by city
having count(category) >1


Find customers who bought the same product more than once.
SELECT DISTINCT count(productname),CustomerName from retailsales group by CustomerName
having count(productname)  >   1;





















