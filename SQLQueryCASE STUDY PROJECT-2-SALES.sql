create table Sales(userid int, created_date varchar (max), product_id int)
select *from sales
insert into sales values (1 ,'19-04-2017', 2), (3, '18-12-2019', 1), (2, '20-07-2020', 3), (1 ,'23-10-2019', 2),
(1, '19-03-2018', 3),(3, '20-12-2016', 2),(1,' 09-11-2016', 1),(1 ,'20-05-2016', 3),(2 ,'24-09-2017', 1),(1 ,'11-03-2017', 2),(1, '11-03-2016', 1),
(3 ,'10-11-2016', 1),(3 ,'07-12-2017', 2),(3 ,'15-12-2016', 2),(2 ,'08-11-2017', 2),(2 ,'10-09-2018', 3),(4, '01-05-2019', 1),
(5,' 23-11-2018', 3),(6,' 30-06-2017', 9),(7,' 12-08-2018 ',8),(8 ,'19-03-2019', 7),(9,' 04-12-2017', 6),(10 ,'22-09-2018', 2),
(4 ,'17-08-2020', 1),(5 ,'12-05-2017', 10),(6,' 27-01-2014', 11),(7,' 02-04-2014', 7),(8,' 15-12-2020 ',8),(9,' 08-09-2017', 8)

create table Product(product_id int, product_name varchar (max),price int)
select *from product
insert into product values(1,'Dal Makani',160),(2,'Shahi Panner',170),(3,'Butter Chicken',340),(4,'aloo gobi', 150),
(5,'Chole bhature',100),(6,'fish curry',380),(7,'chicken tikka',300),(8,'mutton biryani',450),(9,'veg pulao',200),(10,'mango lassi',80),
(11,'gulab jamun',100)

create table UserName (user_id int, names varchar(max))
select *from  UserName
insert into Username values (1,'anshul'), (2,'rohan'), (3,'shreya'),(4,'priya'),(5,'aryan'),(6,'sara'),(7,'sahil'),
(8,'tanvi'),(9,'ritika'),(10,'gaurav')

create table USERS(USER_ID INT, SIGNUP_DATE VARCHAR(MAX))
SELECT* FROM USERS
insert into UserS values (1 ,'02-09-2014'),(2 ,'15-01-2015'),(3 ,'11-04-2014'),(4 ,'17-11-2015'),(10 ,'02-01-2016'),(9 ,'02-01-2016'),
(7 ,'02-04-2013'),(8 ,'15-12-2013'),(5 ,'08-09-2015'),(6 ,'13-07-2014')

create table goldusers(USER_ID INT, SIGNUP_DATE VARCHAR(MAX))
insert into goldUsers values (1 ,'02-09-2014'),(2 ,'15-01-2015'),(3 ,'11-04-2014'),(4 ,'17-11-2015'),(10 ,'02-01-2016'),(9 ,'02-01-2016'),
(7 ,'02-04-2013'),(8 ,'15-12-2013'),(5 ,'08-09-2015'),(6 ,'13-07-2014')


---solutions---

SELECT p.product_name,
       SUM(p.price) AS total_revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name;


SELECT top 3
    p.product_name,
    SUM(p.price) AS total_revenue
FROM
    sales s
JOIN
    product p ON s.product_id = p.product_id
GROUP BY
    p.product_name
ORDER BY
    total_revenue DESC 

select *from product
	select *from sales


SELECT COUNT(DISTINCT user_id) AS gold_users
FROM goldusers


SELECT 
    s.userid,
    SUM(p.price) AS revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
JOIN goldusers g ON s.userid = g.user_id
GROUP BY s.userid;


SELECT 
    SUM(p.price) AS total_gold_revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
JOIN goldusers g ON s.userid = g.user_id;


SELECT 
    user_id,
    DATEDIFF(
        DAY,
        TRY_CONVERT(DATE, signup_date),
        GETDATE()
    ) AS days_as_gold
FROM goldusers


SELECT top 1
    p.product_name,
    COUNT(*) AS order_count
FROM sales s
JOIN product p ON s.product_id = p.product_id
JOIN goldusers g ON s.userid = g.user_id
GROUP BY p.product_name
ORDER BY order_count DESC


SELECT 
    YEAR(try_convert(date,s.created_date)) AS year,
    SUM(p.price) AS yearly_revenue
FROM sales s
JOIN product p 
ON s.product_id = p.product_id
GROUP BY YEAR(try_convert(date,s.created_date))
ORDER BY year;


WITH YearlyRevenue AS (
    SELECT
        YEAR(TRY_CONVERT(date, s.created_date)) AS sales_year,
        SUM(p.price) AS total_revenue
    FROM sales s
    JOIN product p
        ON s.product_id = p.product_id
    WHERE TRY_CONVERT(date, s.created_date) IS NOT NULL
    GROUP BY YEAR(TRY_CONVERT(date, s.created_date))
)
SELECT
    sales_year,
    total_revenue
FROM YearlyRevenue
ORDER BY sales_year;


SELECT 
    CAST((SELECT COUNT(*) FROM goldusers) AS FLOAT)
    / (SELECT COUNT(*) FROM users) * 100 
    AS gold_user_percentage;


	SELECT 
    s.userid,
    COUNT(*) AS total_orders
FROM sales s
JOIN goldusers g
    ON s.userid = g.user_id
GROUP BY s.userid;


SELECT 
    s.userid,
    SUM(p.price) AS total_amount_spent
FROM sales s
JOIN product p
    ON s.product_id = p.product_id
GROUP BY s.userid;


SELECT 
    userid,
    COUNT(created_date) AS visit_frequency
FROM sales
GROUP BY userid;


SELECT 
    userid,
    product_id,
    created_date
FROM (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY userid ORDER BY created_date) AS rn
    FROM sales
) t
WHERE rn = 1;


SELECT TOP 1
    p.product_name,
    COUNT(*) AS purchase_count
FROM sales s
JOIN product p
    ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY purchase_count DESC;


SELECT 
    userid,
    product_name
FROM (
    SELECT 
        s.userid,
        p.product_name,
        COUNT(*) AS cnt,
        ROW_NUMBER() OVER 
        (PARTITION BY s.userid ORDER BY COUNT(*) DESC) AS rn
    FROM sales s
    JOIN product p
        ON s.product_id = p.product_id
    GROUP BY s.userid, p.product_name
) t
WHERE rn = 1;


SELECT 
    userid,
    product_id,
    created_date
FROM (
    SELECT 
        s.userid,
        s.product_id,
        s.created_date,
        ROW_NUMBER() OVER 
        (PARTITION BY s.userid ORDER BY s.created_date) AS rn
    FROM sales s
    JOIN goldusers g
        ON s.userid = g.user_id
    WHERE s.created_date >= g.signup_date
) t
WHERE rn = 1;


SELECT 
    userid,
    product_id,
    created_date
FROM (
    SELECT 
        s.userid,
        s.product_id,
        s.created_date,
        ROW_NUMBER() OVER 
        (PARTITION BY s.userid ORDER BY s.created_date DESC) AS rn
    FROM sales s
    JOIN users g
        ON s.userid = g.user_id
    WHERE s.created_date < g. signup_date
) t
where rn=1


SELECT 
    s.userid,
    COUNT(*) AS total_orders,
    SUM(p.price) AS total_amount_spent
FROM sales s
JOIN product p
    ON s.product_id = p.product_id
JOIN goldusers g
    ON s.userid = g.user_id
WHERE s.created_date < g.signup_date
GROUP BY s.userid;

select *from goldusers


SELECT
    s.userid,
    s.created_date,
    p.product_name,
    CASE
        WHEN g.user_id IS NOT NULL THEN transaction_rank
        ELSE 'NA'
    END AS transaction_rank
FROM (
    SELECT
        s.*,
        CAST(
            RANK() OVER (
                PARTITION BY s.userid
                ORDER BY s.created_date
            ) AS VARCHAR(10)
        ) AS transaction_rank
    FROM sales s
) s
LEFT JOIN product p
    ON s.product_id = p.product_id
LEFT JOIN goldusers g
    ON s.userid = g.user_id;





