/*
 1.
 */
 select count(SupplierID)
 from suppliers;

 /*
  2.
  */
  SELECT sum(Salary)
  from employees;

/*
 3.
 */
SELECT min(UnitPrice)
FROM products;

/*
 4.
 */
 SELECT avg(UnitPrice)
 from products;

/*
 5.
 */
 SELECT max(UnitPrice)
 from products;

/*
 6. What is the supplier ID of each supplier and the number of items they supply?
 */

 SELECT SupplierID, count(*) AS supplier_items
 from products
 group by SupplierID;

/*
 7. What is the category ID of each category and the average price of each item in the
category? You can answer this query by only looking at the Products table.
 */
SELECT CategoryID, avg(UnitPrice) AS avg_price
from products
group by CategoryID;

/*
 8.For suppliers that provide at least 5 items to Northwind, what is the supplier ID of
each supplier and the number of items they supply? You can answer this query
by only looking at the Products table
 */
SELECT SupplierID, count(UnitsInStock)
from products
group by SupplierID
HAVING count(UnitsInStock) >=5;

/*
 9.List the product id, product name, and inventory value (unit price * units on
hand). Sort the results in descending order by value. If two or more have the
same value, order by product name.
 */
 SELECT ProductID, ProductName, (UnitPrice * UnitsOnOrder) AS inventory_value
 from products
 ORDER BY inventory_value desc , ProductName desc


