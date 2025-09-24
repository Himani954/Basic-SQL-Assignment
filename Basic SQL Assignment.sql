/* 
Create a table called employees with the following structure:
emp_id (integer, should not be NULL and should be a primary key).
emp_name (text, should not be NULL).
age (integer, should have a check constraint to ensure the age is at least 18).
email (text, should be unique for each employee).
salary (decimal, with a default value of 30,000).
Write the SQL query to create the above table with all constraints.
*/

CREATE TABLE employees (
    emp_id INT NOT NULL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(255) UNIQUE,
    salary DECIMAL(10, 2) DEFAULT 30000
);

/* 
2. Explain the purpose of constraints and how they help maintain data integrity in a database. 
Provide examples of common types of constraints.
*/

/*
Constraints are rules applied to columns in a database table that ensure data is valid and consistent.
They help maintain data integrity by:
1. Preventing invalid or missing values (e.g., NOT NULL).
2. Avoiding duplicate values (e.g., UNIQUE).
3. Restricting data to meet specific conditions (e.g., CHECK).
4. Maintaining relationships between tables (e.g., FOREIGN KEY).

Examples of common constraints:
PRIMARY KEY – Uniquely identifies each row. Example: emp_id INT PRIMARY KEY
NOT NULL – Ensures a column cannot be empty. Example: emp_name VARCHAR(50) NOT NULL
UNIQUE – Ensures all values are different. Example: email VARCHAR(255) UNIQUE
CHECK – Validates data based on a condition. Example: age INT CHECK (age >= 18)
DEFAULT – Provides a default value. Example: salary DECIMAL(10,2) DEFAULT 30000
FOREIGN KEY – Links two tables. Example: FOREIGN KEY (dept_id) REFERENCES department(dept_id)
*/

/* 
Q3. Why would you apply the NOT NULL constraint to a column? 
Can a primary key contain NULL values? Justify your answer.
*/

/*
The NOT NULL constraint is applied to a column to ensure that it cannot store NULL (empty) values.
This is useful when a column must always have a valid value — for example, emp_name should never be empty.

A PRIMARY KEY cannot contain NULL values.
Reason: The primary key uniquely identifies each row in a table. 
If it allowed NULL, it would mean some rows do not have an identifier, which breaks the uniqueness and reliability of the primary key.
*/

/*
Q4. 4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an 
example for both adding and removing a constraint.
*/

/*
 Modifying Constraints in MySQL
Adding a Constraint
To add a constraint to an existing table in MySQL, use the ALTER TABLE statement. Here's an example of adding a primary key constraint:
ALTER TABLE employees
ADD PRIMARY KEY (employee_id);

Removing a Constraint
To remove a primary key constraint, you can use:
ALTER TABLE employees
DROP PRIMARY KEY;

Note: For other types of constraints like foreign keys or unique constraints, you'll need to specify the constraint name when dropping it:
ALTER TABLE employees
DROP FOREIGN KEY fk_constraint_name;

or
ALTER TABLE employees
DROP INDEX unique_constraint_name;

Key Points
- Use ALTER TABLE to add or remove constraints.
- Specify the constraint type and column(s) when adding a constraint.
- Use the constraint name when dropping a constraint (except for primary keys).
*/

/*
5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. 
Provide an example of an error message that might occur when violating a constraint.
*/

/*
Consequences of Violating Constraints
When you attempt to insert, update, or delete data in a way that violates constraints, the database management system (DBMS) will prevent the action and typically return an error message. This ensures data integrity and consistency.

Consequences:
- Insertion: If you try to insert data that violates a constraint (e.g., duplicate primary key, null value in a NOT NULL column), the insertion will fail.
- Update:  If an update operation would result in a constraint violation (e.g., updating a primary key to an existing value), the update will be rejected.
- Deletion:  If deleting data would violate a constraint (e.g., a foreign key constraint), the deletion might be prevented or cascaded, depending on the constraint's configuration.

Example Error Message:
Suppose you try to insert a duplicate primary key value into a table with a primary key constraint:
INSERT INTO employees (employee_id, name) 
VALUES (1, 'John Doe');

If an employee with `employee_id` = 1 already exists, you might see an error message like:
Error Code: 1062. Duplicate entry '1' for key 'PRIMARY'

This error message indicates that the insertion violates the primary key constraint, and the DBMS prevents the insertion to maintain data integrity.

 Key Takeaways
- Violating constraints results in error messages and prevents actions that would compromise data integrity.
- Understanding constraint violations helps you write more robust and error-free SQL queries.
*/

/*
6. You created a products table without constraints as follows:
CREATE TABLE products (
    product_id INT,
        product_name VARCHAR(50),
            price DECIMAL(10, 2));
*/

/*
It looks like there's a small typo in your SQL command. `VANCHAR` should be `VARCHAR`. Here's the corrected command:
CREATE TABLE products (
  product_id INT,
  product_name VARCHAR(50),
  price DECIMAL(10, 2)
);

Without constraints, this table can potentially store inconsistent or invalid data. For example:

- product_id could have duplicate values or be NULL.
- product_name could be `NULL` or an empty string.
- price could be NULL or a negative value.

To ensure data integrity, you might want to add constraints like:

- PRIMARY KEY for product_id
- NOT NULL  for product_name and price
- CHECK constraint to ensure price is non-negative

 Modifying the Table with Constraints
Given the existing table:
CREATE TABLE products (
  product_id INT,
  product_name VARCHAR(50),
  price DECIMAL(10, 2)
);

You want to add constraints:

1. Primary Key: Make product_id the primary key.
2. Default Value: Set the default value of price to 50.00.

SQL Commands:
To add these constraints, you can use the following SQL commands:
ALTER TABLE products
ADD PRIMARY KEY (product_id);

ALTER TABLE products
ALTER price SET DEFAULT 50.00;

Result:
After executing these commands, the products table will have a primary key constraint on `product_id` and a default value of 50.00 for `price`. This ensures data integrity and provides a default pricing value when not specified.

Key Changes
- product_id is now a primary key, ensuring unique and non-null values.
- price has a default value of 50.00, which will be applied if no price is specified during insertion.
*/

/*
7. You have two tables: Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
*/

/*
 INNER JOIN Query
Given the tables:

- Students with columns student_id, student_name, and class_id
- Classes with columns class_id and class_name

Here's the query to fetch `student_name` and `class_name` for each student using an INNER JOIN:
SELECT s.student_name, c.class_name
FROM Students s
INNER JOIN Classes c
ON s.class_id = c.class_id;

 Result
Running this query on the given data:

- Alice (class_id = 101) -> Math
- Bob (class_id = 102) -> Science
- Charlie (class_id = 101) -> Math

The query result will be:
student_name class_name
Alice Math
Bob Science
Charlie Math
 Key Points
- The `INNER JOIN` matches rows based on class_id.
- Only students with a matching `class_id` in the Classes table are included.
*/

/*
8. Consider the following three tables:
Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are 
listed even if they are not associated with an order Hint: (use INNER JOIN and LEFT JOIN)5
*/

/*
To show all `order_id`, `customer_name`, and `product_name`, ensuring that all products are listed even if they are not associated with an order, we need to consider the relationships between the tables.

Given tables:
- `Orders`: `order_id`, `order_date`, `customer_id`
- `Customers`: `customer_id`, `customer_name`
- `Products`: `product_id`, `product_name`, `order_id`

We want all products to be listed. Since we need to show `order_id` and `customer_name`, and considering products might not be associated with an order (`order_id` can be NULL in `Products`), we'll start with `Products` and perform a LEFT JOIN with the other tables as needed.

SQL Query:
SELECT 
    p.product_name, 
    o.order_id, 
    c.customer_name
FROM 
    Products p
LEFT JOIN 
    Orders o ON p.order_id = o.order_id
LEFT JOIN 
    Customers c ON o.customer_id = c.customer_id;

This query ensures all products are listed. If a product isn't associated with an order, `order_id` and `customer_name` will be NULL for that product.

Example output based on given data:
- For product "Laptop" (`order_id` = 1), `order_id` = 1, `customer_name` = "Alice".
- For product "Phone" (`order_id` = NULL), `order_id` = NULL, `customer_name` = NULL.
*/

/*
25 Given the following tables: Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.
*/

/*
To find the total sales amount for each product using an INNER JOIN and the SUM() function based on the given tables:

Sales:
sale_id product_id amount
1 101 500
2 102 300
3 101 700
Products:
product_id product_name
101 Laptop
102 Phone
You can use the following SQL query:
SELECT p.product_name, SUM(s.amount) AS total_sales
FROM Sales s
INNER JOIN Products p ON s.product_id = p.product_id
GROUP BY p.product_name;

This query does the following:
- Joins the `Sales` and `Products` tables on `product_id` using an INNER JOIN.
- Groups the results by `product_name`.
- Uses the SUM() function to calculate the total sales amount for each product.

Expected output:
product_name total_sales
Laptop 1200
Phone 300
*/

/*
10. You are given three tables:
Write a query to display the order_id, customer_name, and the quantity of products ordered by each 
customer using an INNER JOIN between all three tables.
*/

/*
 The SQL query to display the `order_id`, `customer_name`, and the `quantity` of products ordered by each customer using an INNER JOIN between all three tables:
SELECT O.order_id, C.customer_name, OD.quantity
FROM Orders O
INNER JOIN Customers C ON O.customer_id = C.customer_id
INNER JOIN Order_Details OD ON O.order_id = OD.order_id;

This query:
- Joins `Orders` with `Customers` on `customer_id` to get the customer name.
- Then joins the result with `Order_Details` on `order_id` to get the quantity of products ordered.
- Displays `order_id`, `customer_name`, and `quantity` for each order detail.
*/

-- SQL COmmands--
/*
1-Identify the primary keys and foreign keys in maven movies db. Discuss the differences
*/

/*
1️ Identifying Primary Keys (PK)

A primary key uniquely identifies each row in a table. Examples:

Movies table:

movie_id → PK

Actors table:

actor_id → PK

Directors table:

director_id → PK

Genres table:

genre_id → PK

Cast table (which links movies and actors):

cast_id → PK (or a combination of movie_id + actor_id as a composite PK)

2️ Identifying Foreign Keys (FK)

A foreign key is a column (or set of columns) that establishes a link between data in two tables. It references a primary key in another table.

Examples:

Movies table:

director_id → FK referencing Directors.director_id

Cast table:

movie_id → FK referencing Movies.movie_id

actor_id → FK referencing Actors.actor_id

MovieGenres table (many-to-many for movies and genres):

movie_id → FK referencing Movies.movie_id

genre_id → FK referencing Genres.genre_id

*/

/*
2- List all details of actors
*/
SELECT * 
FROM actors;

/*
3 -List all customer information from DB.
*/
SELECT * 
FROM customers;

/*
4 -List different countries.
*/
SELECT DISTINCT country 
FROM customers;

/*
5 -Display all active customers.
*/
SELECT * 
FROM customers
WHERE active = 1;

/*
6 -List of all rental IDs for customer with ID 1.
*/
SELECT rental_id
FROM rentals
WHERE customer_id = 1;

/*
7 - Display all the films whose rental duration is greater than 5 .
*/
SELECT *
FROM films
WHERE rental_duration > 5;

/*
8 - List the total number of films whose replacement cost is greater than $15 and less than $20.
*/
SELECT COUNT(*) AS total_films
FROM films
WHERE replacement_cost > 15 AND replacement_cost < 20;

/*
9 - Display the count of unique first names of actors.
*/
SELECT COUNT(DISTINCT first_name) AS unique_first_names
FROM actors;

/*
10- Display the first 10 records from the customer table .
*/
SELECT *
FROM customers
LIMIT 10;

/*
11 - Display the first 3 records from the customer table whose first name starts with ‘b’.
*/
SELECT *
FROM customers
WHERE first_name LIKE 'b%'
LIMIT 3;

/*
12 -Display the names of the first 5 movies which are rated as ‘G’.
*/
SELECT title
FROM films
WHERE rating = 'G'
LIMIT 5;

/*
13-Find all customers whose first name starts with "a".
*/
SELECT *
FROM customers
WHERE first_name LIKE 'a%';

/*
14- Find all customers whose first name ends with "a".
*/
SELECT *
FROM customers
WHERE first_name LIKE '%a';

/*
15- Display the list of first 4 cities which start and end with ‘a’ .
*/
SELECT city
FROM cities
WHERE city LIKE 'a%a'
LIMIT 4;

/*
16- Find all customers whose first name have "NI" in any position.
*/
SELECT *
FROM customers
WHERE first_name LIKE '%NI%';

/*
17- Find all customers whose first name have "r" in the second position .
*/
SELECT *
FROM customers
WHERE first_name LIKE '_r%';

/*
18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.
*/
SELECT *
FROM customers
WHERE first_name LIKE 'a%' 
  AND LENGTH(first_name) >= 5;

/*
19- Find all customers whose first name starts with "a" and ends with "o".
*/
SELECT *
FROM customers
WHERE first_name LIKE 'a%o';

/*
20 - Get the films with pg and pg-13 rating using IN operator.
*/
SELECT *
FROM films
WHERE rating IN ('PG', 'PG-13');

/*
21 - Get the films with length between 50 to 100 using between operator.
*/
SELECT *
FROM films
WHERE length BETWEEN 50 AND 100;

/*
22 - Get the top 50 actors using limit operator.
*/
SELECT *
FROM actors
LIMIT 50;

/*
23 - Get the distinct film ids from inventory table.
*/
SELECT DISTINCT film_id
FROM inventory;



-- Functions --
-- Basic Aggregate Functions:

/*
Question 1:
Retrieve the total number of rentals made in the Sakila database.
Hint: Use the COUNT() function.
*/
SELECT COUNT(*) AS total_rentals
FROM rental;

/*
Question 2:
Find the average rental duration (in days) of movies rented from the Sakila database.
Hint: Utilize the AVG() function.
*/
SELECT AVG(rental_duration) AS average_rental_duration
FROM film;

/*
String Functions:
Question 3: Display the first name and last name of customers in uppercase.
Hint: Use the UPPER () function.
*/
SELECT UPPER(first_name) AS first_name_upper,
       UPPER(last_name) AS last_name_upper
FROM customer;

/*
Question 4: Extract the month from the rental date and display it alongside the rental ID.
Hint: Employ the MONTH() function.
*/
SELECT rental_id,
       MONTH(rental_date) AS rental_month
FROM rental;

/*
Question 5: Retrieve the count of rentals for each customer (display customer ID and the count of rentals).
Hint: Use COUNT () in conjunction with GROUP BY.
*/
SELECT customer_id,
       COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id;

/*
Question 6: Find the total revenue generated by each store.
Hint: Combine SUM() and GROUP BY.
*/
SELECT store_id,
       SUM(amount) AS total_revenue
FROM payment
GROUP BY store_id;

/*
Question 7: Determine the total number of rentals for each category of movies.
Hint: JOIN film_category, film, and rental tables, then use cOUNT () and GROUP BY.
*/
SELECT fc.category_id,
       c.name AS category_name,
       COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY fc.category_id, c.name;

/*
Question 8: Find the average rental rate of movies in each language.
Hint: JOIN film and language tables, then use AVG () and GROUP BY.
*/
SELECT l.name AS language_name,
       AVG(f.rental_rate) AS average_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

/*
Questions 9 -
Display the title of the movie, customer s first name, and last name who rented it.
Hint: Use JOIN between the film, inventory, rental, and customer tables.
*/
SELECT f.title AS movie_title,
       c.first_name,
       c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;

/*
Question 10: 
Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
Hint: Use JOIN between the film actor, film, and actor tables.
*/
SELECT a.first_name,
       a.last_name
FROM film_actor fa
JOIN film f ON fa.film_id = f.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.title = 'Gone with the Wind';

/*
Question 11:
Retrieve the customer names along with the total amount they've spent on rentals.
Hint: JOIN customer, payment, and rental tables, then use SUM() and GROUP BY.
*/
SELECT c.first_name,
       c.last_name,
       SUM(p.amount) AS total_spent
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.customer_id, c.first_name, c.last_name;

/*
Question 12:
List the titles of movies rented by each customer in a particular city (e.g., 'London').
Hint: JOIN customer, address, city, rental, inventory, and  tables, then use GROUP BY.
*/
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       GROUP_CONCAT(f.title SEPARATOR ', ') AS rented_movies
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London'
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Advanced Joins and GROUP BY:
/*
Question 13:
Display the top 5 rented movies along with the number of times they've been rented.
Hint: JOIN film, inventory, and rental tables, then use COUNT () and GROUP BY, and limit the results.
*/
SELECT f.title AS movie_title,
       COUNT(r.rental_id) AS rental_count
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 5;

/*
Question 14: Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).
Hint: Use JOINS with rental, inventory, and customer tables and consider COUNT() and GROUP BY.
*/
SELECT c.customer_id,
       c.first_name,
       c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
WHERE i.store_id IN (1, 2)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;


-- Windows Function:
/*
1. Rank the customers based on the total amount they've spent on rentals.
*/
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(p.amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(p.amount) DESC) AS customer_rank
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.customer_id, c.first_name, c.last_name;

/*
2. Calculate the cumulative revenue generated by each film over time.
*/
SELECT f.film_id,
       f.title,
       r.rental_date,
       SUM(p.amount) OVER (PARTITION BY f.film_id ORDER BY r.rental_date) AS cumulative_revenue
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN payment p ON r.rental_id = p.rental_id
ORDER BY f.film_id, r.rental_date;

/*
3. Determine the average rental duration for each film, considering films with similar lengths.
*/
SELECT f.film_id,
       f.title,
       FLOOR(f.length / 10) * 10 AS length_group,
       AVG(f.rental_duration) AS average_rental_duration
FROM film f
GROUP BY f.film_id, f.title, length_group
ORDER BY length_group, f.film_id;

/*
4. Identify the top 3 films in each category based on their rental counts.
*/
SELECT category_name,
       title,
       rental_count
FROM (
    SELECT c.name AS category_name,
           f.title,
           COUNT(r.rental_id) AS rental_count,
           RANK() OVER (PARTITION BY c.category_id ORDER BY COUNT(r.rental_id) DESC) AS rank_in_category
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name, f.film_id, f.title
) AS ranked_films
WHERE rank_in_category <= 3
ORDER BY category_name, rank_in_category;

/*
5. Calculate the difference in rental counts between each customer's total rentals and the average rentals
across all customers.
*/
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(r.rental_id) AS customer_rentals,
       AVG(COUNT(r.rental_id)) OVER () AS average_rentals,
       COUNT(r.rental_id) - AVG(COUNT(r.rental_id)) OVER () AS rental_difference
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY rental_difference DESC;

/*
6. Find the monthly revenue trend for the entire rental store over time.
*/
SELECT DATE_FORMAT(r.rental_date, '%Y-%m') AS month,
       SUM(p.amount) AS monthly_revenue
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY month
ORDER BY month;

/*
7. Identify the customers whose total spending on rentals falls within the top 20% of all customers.
*/
SELECT customer_id,
       first_name,
       last_name,
       total_spent
FROM (
    SELECT c.customer_id,
           c.first_name,
           c.last_name,
           SUM(p.amount) AS total_spent,
           PERCENT_RANK() OVER (ORDER BY SUM(p.amount) DESC) AS spending_percentile
    FROM customer c
    JOIN rental r ON c.customer_id = r.customer_id
    JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) AS ranked_customers
WHERE spending_percentile <= 0.2
ORDER BY total_spent DESC;

/*
8. Calculate the running total of rentals per category, ordered by rental count.
*/
SELECT category_name,
       rental_count,
       SUM(rental_count) OVER (ORDER BY rental_count DESC) AS running_total_rentals
FROM (
    SELECT c.name AS category_name,
           COUNT(r.rental_id) AS rental_count
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name
) AS category_rentals
ORDER BY rental_count DESC;

/*
9. Find the films that have been rented less than the average rental count for their respective categories.
*/
SELECT f.title,
       c.name AS category_name,
       COUNT(r.rental_id) AS film_rentals,
       AVG(COUNT(r.rental_id)) OVER (PARTITION BY c.category_id) AS avg_rentals_in_category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title, c.category_id, c.name
HAVING COUNT(r.rental_id) < AVG(COUNT(r.rental_id)) OVER (PARTITION BY c.category_id)
ORDER BY c.name, film_rentals;

/*
10. Identify the top 5 months with the highest revenue and display the revenue generated in each month.
*/
SELECT DATE_FORMAT(r.rental_date, '%Y-%m') AS month,
       SUM(p.amount) AS monthly_revenue
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY month
ORDER BY monthly_revenue DESC
LIMIT 5;


-- Normalisation & CTE
/*
1. First Normal Form (1NF): a. Identify a table in the Sakila database that violates 1NF. Explain how you
 would normalize it to achieve 1NF.
*/

/*
Answer – First Normal Form (1NF):

Table that may violate 1NF:

Let’s consider a hypothetical customer_orders table (not directly in Sakila) that stores multiple phone numbers in a single column or multiple movies rented in a single column for a customer. For example:

customer_id	name	phone_numbers	rented_movies
1	John Doe	123, 456	Movie1, Movie2, Movie3

Violation:

1NF requires atomic (indivisible) values in each column.

In the above table, phone_numbers and rented_movies contain multiple values in a single column, which violates 1NF.

Normalization to 1NF:

Break the multi-valued attributes into separate rows or tables.

Step 1: Separate phone numbers into a new table

Customer table:

customer_id	name
1	John Doe

Customer_Phone table:

customer_id	phone_number
1	123
1	456

Step 2: Separate rented movies into a new table

Customer_Rented_Movies table:

customer_id	movie_title
1	Movie1
1	Movie2
1	Movie3

Result:

Each column now has atomic values.

The table now satisfies 1NF.

In Sakila, most tables like customer, rental, payment are already in 1NF because they store atomic values. However, any hypothetical table storing multiple movies or phone numbers in one column would violate 1NF.

/*
2. Second Normal Form (2NF):
 a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. 
  If it violates 2NF, explain the steps to normalize it.
*/

/*
Answer – Second Normal Form (2NF):

Step 1: Identify a table

Let’s consider the payment table in Sakila:

| payment_id | customer_id | rental_id | staff_id | amount | payment_date |

Step 2: Check for 2NF requirements

2NF requires:

The table must be in 1NF.

No partial dependency: No non-prime attribute should depend on part of a composite primary key.

In Sakila, payment_id is the primary key, which is a single column, so no composite key exists.

Non-key columns (customer_id, rental_id, staff_id, amount, payment_date) depend entirely on payment_id.

 Therefore, payment already satisfies 2NF.

Example of a 2NF violation (hypothetical):

Suppose we had a table rental_details with a composite primary key (rental_id, film_id) and columns like customer_name and film_title:

| rental_id | film_id | customer_name | film_title | rental_date |

Violation:

customer_name depends on rental_id only, not on the combination (rental_id, film_id).

film_title depends on film_id only.

This is a partial dependency, violating 2NF.

Normalization to 2NF:

Separate rental and film information into different tables:

Rental table:

| rental_id | customer_id | rental_date |

Film table:

| film_id | film_title |

Rental_Film table:

| rental_id | film_id |

Now, all non-key attributes depend on the whole primary key, satisfying 2NF.
*/

/*
3. Third Normal Form (3NF):
 a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies 
 present and outline the steps to normalize the table to 3NF.
*/

/*
Answer – Third Normal Form (3NF):

Step 1: Identify a table

Consider a hypothetical rental_info table in Sakila (combining multiple attributes for illustration):

| rental_id | customer_id | customer_name | rental_date | store_id | store_address |

Step 2: Check for 3NF requirements

3NF requires:

The table must be in 2NF.

No transitive dependency: Non-key attributes should not depend on other non-key attributes.

Transitive dependencies in this table:

customer_name depends on customer_id → transitive dependency.

store_address depends on store_id → transitive dependency.

So, the table violates 3NF because non-key columns (customer_name, store_address) depend on other non-key columns (customer_id, store_id) instead of the primary key (rental_id).

Step 3: Normalize to 3NF

Separate customer information:

Customer table:

| customer_id | customer_name | ...other customer details... |

Separate store information:

Store table:

| store_id | store_address | ...other store details... |

Rental table:

| rental_id | customer_id | rental_date | store_id |

Now, all non-key attributes in rental depend only on the primary key (rental_id).

This satisfies 3NF, eliminating transitive dependencies.

In Sakila, most tables are already normalized, but if a table combined multiple entity details into one, this approach would be required.
*/ 

/*
4. Normalization Process:
 a. Take a specific table in Sakila and guide through the process of normalizing it from the initial 
  unnormalized form up to at least 2NF.
*/
-- Step 1: Create 1NF Tables
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL
);
-- Customer_Phone Table:
CREATE TABLE Customer_Phone (
    customer_id INT,
    phone_number VARCHAR(20),
    PRIMARY KEY (customer_id, phone_number),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
-- Rental Table:
CREATE TABLE Rental (
    rental_id INT PRIMARY KEY,
    customer_id INT,
    rental_date DATE,
    store_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
-- Rental_Film Table:
CREATE TABLE Rental_Film (
    rental_id INT,
    film_id INT,
    PRIMARY KEY (rental_id, film_id),
    FOREIGN KEY (rental_id) REFERENCES Rental(rental_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id)
);

/*
5. CTE Basics:
 a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they 
  have acted in from the actor and film_actor tables.
*/
WITH ActorFilmCount AS (
    SELECT a.actor_id,
           a.first_name,
           a.last_name,
           COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, a.first_name, a.last_name
)
SELECT first_name,
       last_name,
       film_count
FROM ActorFilmCount
ORDER BY film_count DESC;

/*
6. CTE with Joins:
 a. Create a CTE that combines information from the film and language tables to display the film title, 
  language name, and rental rate.
*/
WITH FilmLanguage AS (
    SELECT f.film_id,
           f.title AS film_title,
           l.name AS language_name,
           f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT film_title,
       language_name,
       rental_rate
FROM FilmLanguage
ORDER BY film_title;

/*
7. CTE for Aggregation:
 a. Write a query using a CTE to find the total revenue generated by each customer (sum of payments) 
  from the customer and payment tables.
*/
WITH CustomerRevenue AS (
    SELECT c.customer_id,
           c.first_name,
           c.last_name,
           SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT first_name,
       last_name,
       total_revenue
FROM CustomerRevenue
ORDER BY total_revenue DESC;

/*
8. CTE with Window Functions:
 a. Utilize a CTE with a window function to rank films based on their rental duration from the film table.
*/
WITH FilmRank AS (
    SELECT film_id,
           title,
           rental_duration,
           RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
    FROM film
)
SELECT title,
       rental_duration,
       duration_rank
FROM FilmRank
ORDER BY duration_rank;

/*
9. CTE for Date Calculations:
 a. Write a query using a CTE to find the total number of rentals made each month, considering the 
  rental_date from the rental table.
  */
  WITH MonthlyRentals AS (
    SELECT DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
           COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY rental_month
)
SELECT rental_month,
       total_rentals
FROM MonthlyRentals
ORDER BY rental_month;

/*
11. CTE and Self-Join:
 a. Create a CTE to generate a report showing pairs of actors who have appeared in the same film 
  together, using the film_actor table.
  */
  WITH ActorPairs AS (
    SELECT fa1.film_id,
           fa1.actor_id AS actor1_id,
           fa2.actor_id AS actor2_id
    FROM film_actor fa1
    JOIN film_actor fa2 
      ON fa1.film_id = fa2.film_id
     AND fa1.actor_id < fa2.actor_id
)
SELECT ap.film_id,
       a1.first_name AS actor1_first_name,
       a1.last_name AS actor1_last_name,
       a2.first_name AS actor2_first_name,
       a2.last_name AS actor2_last_name
FROM ActorPairs ap
JOIN actor a1 ON ap.actor1_id = a1.actor_id
JOIN actor a2 ON ap.actor2_id = a2.actor_id
ORDER BY ap.film_id, actor1_last_name, actor2_last_name;

/*
12. CTE for Recursive Search:
 a. Implement a recursive CTE to find all employees in the staff table who report to a specific manager, 
  considering the reports_to column
  */
  WITH RECURSIVE StaffHierarchy AS (
    -- Anchor member: start with the manager
    SELECT staff_id,
           first_name,
           last_name,
           reports_to
    FROM staff
    WHERE staff_id = 1  -- Replace 1 with the manager's staff_id

    UNION ALL

    -- Recursive member: find employees who report to the current staff
    SELECT s.staff_id,
           s.first_name,
           s.last_name,
           s.reports_to
    FROM staff s
    INNER JOIN StaffHierarchy sh ON s.reports_to = sh.staff_id
)
SELECT staff_id,
       first_name,
       last_name,
       reports_to
FROM StaffHierarchy
WHERE staff_id != 1  -- Exclude the manager themselves
ORDER BY staff_id;