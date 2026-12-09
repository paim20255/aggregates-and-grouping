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

