-- create database pizzahut;
-- SELECT 
    COUNT(order_id) AS total_orders
FROM
    orders;
-- SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS total_sales
FROM
    order_details
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id;
-- select pizza_types.name , pizzas.price from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id order by pizzas.price desc limit 1;
--  select pizzas.size, count(order_details.order_detail_id) as total_orders from pizzas join 
-- order_details on pizzas.pizza_id = order_details.pizza_id group by pizzas.size order by total_orders desc limit 1;
-- select pizza_types.name , sum(order_details.quantity) as quantity from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id join order_details
--  on order_details.pizza_id = pizzas.pizza_id group by pizza_types.name order by quantity desc limit 5;

-- INTERMEDIATE 

-- Select pizza_types.category , sum(order_details.quantity) as quantity from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id join order_details on 
-- order_details.pizza_id = pizzas.pizza_id group by pizza_types.category order by quantity desc;
-- select hour(time) as hour , count(order_id) as order_count from orders group by hour(time) ;
-- select category , count(name ) from pizza_types group by category ;
-- select round( avg(quantity),0) from ( select orders.date, sum(order_details.quantity) as quantity from orders join order_details on orders.order_id = order_details.order_id group by 
-- orders.date) as order_quantity;
-- select pizza_types.name, sum(order_details.quantity*pizzas.price) as revenue from pizza_types join pizzas on pizzas.pizza_type_id = pizza_types.pizza_type_id join order_details on order_details
-- .pizza_id = pizzas.pizza_id group by pizza_types.name order by revenue desc limit 3;

-- ADVANCED 
-- select date , sum(revenue) over ( order by date ) as cum_revenue from ( select orders.date, sum(order_details.quantity * pizzas.price) as revenue from order_details join pizzas 
-- on order_details.pizza_id = pizzas.pizza_id join orders on orders.order_id = order_details.order_id group by orders.date) as sales ;
select name , revenue from 
(select category,name,revenue, rank() over( partition by category order by revenue desc ) as RN from 
(select pizza_types.category,pizza_types.name , sum((order_details.quantity) * pizzas.price) as revenue from pizza_types join pizzas on pizza_types.pizza_type_id=
pizzas.pizza_type_id join order_details on order_details.pizza_id = pizzas.pizza_id group by pizza_types.category, pizza_types.name) as A) as B where RN<=3;
