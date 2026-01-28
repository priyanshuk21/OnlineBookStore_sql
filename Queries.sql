-- Q1.  Retrieve all books in the "Fiction" genre
select *
from books 
where Genre = "Fiction";

-- Q2. Find books published after the year 1950
select *
from books 
where Published_Year > 1950;

-- Q3.  List all customers from the Canada
select *
from customers
where Country = "Canada";

-- Q4. Show orders placed in November 2023
select *
from orders
where Order_Date between "2023-11-01" and "2023-11-30";

-- Q5. Retrieve the total stock of books available
select sum(Stock) as "totalStocks"
from books;

-- Q6. Find the details of the most expensive book
select *
from books
order by Price desc
limit 1;

-- Q7. Show all customers who ordered more than 1 quantity of a book
select Customer_id, SUM(Quantity) as Total_quantity
from orders
group by  (Customer_id)
having Sum(Quantity) > 1;

-- Q8. Retrieve all orders where the total amount exceeds $20
select *
from orders
where Total_Amount > 20;

-- Q9. List all genres available in the Books table
select distinct Genre 
from books;

-- Q10. Find the book with the lowest stock
select *
from books
order by Stock asc
limit 1;

-- Q10. Calculate the total revenue generated from all orders
select sum(Total_Amount) as total_revenue
from orders;

-- Q11. Retrieve the total number of books sold for each genre
select Genre, sum(Quantity) as total_books
from orders
join books using (book_id)
group by Genre;

-- Q12. Find the average price of books in the "Fantasy" genre.
select avg(Price) as average_price
from books
where Genre = "Fantasy";

-- Q13. List customers who have placed at least 2 orders
select Customer_id
from orders
group by Customer_id
having count(order_id) >= 2;

-- Q14.  Find the most frequently ordered book
SELECT b.book_id, b.title, SUM(o.quantity) AS total_ordered
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY total_ordered DESC
LIMIT 1;

-- Q15. Show the top 3 most expensive books of 'Fantasy' Genre 
select Book_id, Title, Price
from books
where Genre = "Fantasy"
order by Price desc
limit 3;

-- Q16. Retrieve the total quantity of books sold by each author
select sum(Quantity) as total_quantity, Author
from orders
join books using (Book_id)
group by Author;

-- Q17.  List the cities where customers who spent over $30 are located.
select distinct City
from orders
join customers using (Customer_id)
group by city, Customer_id
having sum(Total_Amount) > 30;

-- Q18. Find the customer who spent the most on orders
select Customer_id, Name, sum(Total_Amount) as total_spent
from customers
join orders using (Customer_id)
group by Customer_id, Name
order by Sum(Total_Amount) desc
limit 1;

-- Q19. Calculate the stock remaining after fulfilling all orders
SELECT 
    b.book_id,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.stock;

