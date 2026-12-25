select * from customers;
select * from order_items;
select * from orders;
select * from payments;
select * from products;
select * from shipping;  

SET SQL_SAFE_UPDATES = 1;
delete  from shipping where delivery_date IS Null;
SET SQL_SAFE_UPDATES = 0;

--- 1. Find customers who placed more than 5 orders

SELECT c.customer_id,
		c.first_name,
		c.last_name,
       count(distinct o.order_id) AS quantity
FROM customers as c LEFT JOIN
        orders o 
ON c.customer_id=o.customer_id JOIN 
        order_items as oi 
  ON oi.order_id=o.order_id group by c.customer_id,
		c.first_name,
		c.last_name
		having quantity>=5;
        
        
---- 2. Find the second-highest order value.
SELECT * from
(SELECT 
        customer_id,
        order_id,
        total_amount,
        dense_rank() over(order by total_amount desc) as ranks
        from orders ) as ranks_table where ranks=2 limit 1;
        
with exp as
(SELECT 
        customer_id,
        order_id,
        total_amount,
        dense_rank() over(order by total_amount desc) as ranks
        from orders)
	select * from exp where ranks=2 limit 1;
    
SELECT MAX(total_amount) AS second_highest
FROM orders
WHERE total_amount <
      (SELECT MAX(total_amount) FROM orders);
      
select customer_id,
		order_id,
        total_amount
        from orders where total_amount =
        (select max(total_amount) from orders where total_amount <
        (select max(total_amount) from orders 
	) limit 1
);
--- 3. Find customers who never placed an order.
select c.customer_id
       from customers c left join orders o
       on c.customer_id=o.customer_id where order_id is null;
       
---- 4. Find products that have never been purchased.

select p.product_id,
	   p.product_name 
       from products p left join
       order_items oi on p.product_id=oi.product_id
       where oi.product_id is null;
       
----- 5. Calculate total revenue from completed orders.     
select  
     sum(total_amount)
     from orders 
     where status='Completed';
     
--- 6. Find the number of orders placed each month.
 SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

--- 7. Find the average order value.

select avg(total_amount)as average_order_value from orders;

---- 8. Classify orders as Low, Medium, or High value using CASE WHEN.

select order_id,
		total_amount,
          CASE 
             WHEN total_amount>=1500 then 'high'
             WHEN total_amount between 1000 AND 1499 then 'medium'
             WHEN total_amount<=999 then 'low'
			end as level
		FROM orders;
        
	
------  #9. Find each customer's first and most recent order
select 
      customer_id,
      min(order_date) as first_order_date,
      max(order_date) as most_recent_order_date
from orders
           group by customer_id;

------ #10. Find the top 10 customers by total spending.


select customer_id,
	   sum(total_amount) as total_spending
       from orders
          group by customer_id order by sum(total_amount) desc  limit 10;

----- #11. Find the average order value for each customer.

select customer_id,
	   avg(total_amount) as avg_spending
       from orders
          group by customer_id ;
          
------ #12. Find products with more than 100 units sold.
select product_id,
     sum(quantity) as total_products
     from order_items group by product_id having count(quantity)>100;
     
----- #13. Find customers whose latest order is larger than their average order.
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC, order_id DESC
        ) AS rn
    FROM orders
),
customer_avg AS (
    SELECT
        customer_id,
        AVG(total_amount) AS avg_order_value
    FROM orders
    GROUP BY customer_id
)
SELECT
    r.customer_id,
    r.order_id,
    r.order_date,
    r.total_amount AS latest_order_amount,
    ca.avg_order_value
FROM ranked_orders r
JOIN customer_avg ca
    ON r.customer_id = ca.customer_id
WHERE r.rn = 1
AND r.total_amount > ca.avg_order_value;
  ----- 14. Find the percentage of orders that were cancelled.

select 
       count(  case
			WHEN 
               status="Cancelled" THEN 1 end) as count_of_cancelled,
		round(count(  case
			WHEN 
               status="Cancelled" THEN 1 end)*100.0/count(order_id),2) avg_of_cancelled
			from orders;  
     
----- 15. Find the month with the highest revenue.    
 select 
		extract(month from order_date)as month,
        sum(total_amount) total_amount 
from orders 
           where status="completed"
			group by extract(month from order_date)
            order by total_amount desc limit 1;
 
----- 16. Find customers who purchased from at least 3 product categories.
 
 select 
       c.customer_id,
       count(distinct(p.category)) purchased_cats
       from customers c left join 
             orders o on c.customer_id=o.customer_id join  order_items oi
             on oi.order_id=o.order_id join products p 
                on oi.product_id=p.product_id where o.status='completed'group  by  c.customer_id having purchased_cats>=3 order by customer_id asc;
		
 

     
     


        