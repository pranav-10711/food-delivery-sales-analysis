create database OD;
use OD;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    city VARCHAR(50),
    restaurant_name VARCHAR(100),
    order_value INT,
    discount INT
);
INSERT INTO orders VALUES
(1,'2024-01-01','Bangalore','Pizza Hub',500,50),
(2,'2024-01-02','Bangalore','Burger Town',300,20),
(3,'2024-01-03','Bangalore','Pizza Hub',450,40),
(4,'2024-01-04','Mumbai','Spicy Kitchen',600,60),
(5,'2024-01-05','Mumbai','Pizza Hub',700,70),
(6,'2024-01-06','Delhi','Tandoori Nights',550,30),
(7,'2024-01-07','Delhi','Burger Town',350,25),
(8,'2024-01-08','Delhi','Pizza Hub',720,80),

(9,'2024-02-01','Bangalore','Tandoori Nights',480,40),
(10,'2024-02-02','Bangalore','Burger Town',320,20),
(11,'2024-02-03','Mumbai','Spicy Kitchen',650,50),
(12,'2024-02-04','Mumbai','Burger Town',400,30),
(13,'2024-02-05','Delhi','Pizza Hub',750,90),
(14,'2024-02-06','Delhi','Spicy Kitchen',610,60),
(15,'2024-02-07','Bangalore','Pizza Hub',520,30),

(16,'2024-03-01','Mumbai','Tandoori Nights',670,50),
(17,'2024-03-02','Mumbai','Pizza Hub',680,60),
(18,'2024-03-03','Delhi','Burger Town',360,20),
(19,'2024-03-04','Bangalore','Spicy Kitchen',640,50),
(20,'2024-03-05','Delhi','Tandoori Nights',590,40),

(21,'2024-03-06','Bangalore','Burger Town',330,15),
(22,'2024-03-07','Mumbai','Pizza Hub',710,70),
(23,'2024-03-08','Delhi','Spicy Kitchen',730,80),
(24,'2024-03-09','Bangalore','Tandoori Nights',490,35);

select * from orders;
select restaurant_name,sum(order_value-discount) as Total_revenue from orders group by restaurant_name;
select restaurant_name,sum(order_value-discount) as Total_revenue ,rank() over(order by sum(order_value-discount) desc) as rank_position from orders group by restaurant_name;
select restaurant_name,order_value,rank() over(partition by restaurant_name order by order_value desc) as rnk from orders;
select * from(select restaurant_name,order_value, rank() over(partition by restaurant_name order by order_value desc)as rnk from orders)t where rnk=1;
select * from(select restaurant_name,order_value, rank() over(partition by restaurant_name order by order_value desc)as rnk from orders)t where rnk<=2;
select city,sum(order_value-discount) as Total_Revenue from orders group by city;
select city,sum(order_value-discount) as Total_Revenue,rank() over( order by sum(order_value-discount)desc) as city_rank from orders group by city;
select * from(select city,restaurant_name,sum(order_value-discount)as Revenue,rank() over(partition by city order by sum(order_value-discount) desc)as rnk from orders group by city,restaurant_name)as t where rnk=1;
select month(order_date)as month,sum(order_value-discount)as Revenue from orders group by month(order_date) order by month;
select order_date,restaurant_name,order_value,lag(order_value) over(partition by restaurant_name order by order_date) as previous_order from orders;
select restaurant_name,order_date,order_value,sum(order_value) over(partition by restaurant_name order by order_date)as running_total from orders;