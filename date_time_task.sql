use shopping_db;
-- Display each customer's order date and the date before 100 days.
select subdate(order_date, interval 100 day) from orders;                                     

-- Display customers who placed orders in the first quarter and whose delivery took more than 5 days.
select * from orders where quater(order_date)=1 and datediff(delivery_date, order_date) > 5;
SELECT *
FROM orders
WHERE QUARTER(order_date) = 1
  AND DATEDIFF(delivery_date, order_date) > 5;


-- Display customers who placed orders in the fourth quarter.
select * from orders where quarter(order_date)=4;

-- Extract only the year from the order date
select year(order_date) from orders;
-- Add 20 days to every order date using ADDDATE().
select adddate(order_date,interval 20 day) from orders;
