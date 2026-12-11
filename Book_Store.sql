Create Database book_store;

USE book_store;

Select * From Books;
Select * From Customers;
Select * From Orders;


#             Basic Queries
# Retrive All Books in The Fiction Genre.
Select * From books
where Genre = 'Fiction';

# Find The Books Published After The Year 1950.
Select * From books
Where Published_Year > 1950;

# List All Customers From The Canada
Select * From customers
Where Country = 'Canada';

#Show Order Placed In November 2023
Select * From orders
Where Order_Date between '2023-11-1' and '2023-11-30';

#Retrive The Total Stock Of Books Available
Select sum(Stock) As Total_Stock
 From books;
 
 #Find The Details Of The Most Expensive Books
 Select * From books order by price desc limit 1;
 
 #Show all Customers who orderd more than 1 quantity of books
 Select * From Orders Where Quantity > 1;
 
 #Retrive all orders Where the Total Amount exceeds $20.
 Select * From Orders Where  Total_Amount > 20;
 
 #List all the genres available in books table
 Select distinct(Genre) From books;
 
 #Find the Book with The Lowest Stock
 Select * From books order by Stock limit 100;
 
 #Calculate the total revenue generated from all orders
 Select SUM(total_amount) AS Revenue From Orders;

 
 #     ADVANCE Queries
 #Retrive The Total_Books Sold For Each Genre 
 Select b.Genre, SUM(o.Quantity) 
 From books b join orders o 
 on b.Book_ID = o.Book_ID
 Group By  Genre;
 
 #Find The Average Price Of Books in the "Fantacy" Genre
 Select AVG(Price) AS Average_Price 
 From Books
 Where Genre = "Fantasy";
 
 #List Customer Who Have Place Atleast 2 Orders
 
SELECT
    o.customer_id,
    c.Name,
    COUNT(o.order_id) AS Order_Count
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY o.customer_id,c.Name
HAVING COUNT(o.order_id) >= 2;

#Find The Most Frequently Ordered Book
Select o.book_id, b.title, count(o.order_id) AS order_count
From orders o
Join books b On o.book_id = b.book_id
Group By o.book_id, b.title
Order By order_count DESC limit 1;

# Show the TOP 3 Expensive Books Of Fantacy Genre
Select * From books
Where Genre = 'Fantasy'
Order By price DESC limit 3;

# Retrive the total Quantity of books Sold by Each Author
Select b.author, sum(o.quantity) As Total_Books_Sold
From orders o
Join books b On o.book_id = b.book_id
Group By author;

# List the Cities Where Customers Who Spend Over $30 are Located
Select Distinct(c.city), total_amount
from orders o
Join customers c On o.customer_id = c.customer_id
Where o.total_amount > 30;

# Find The customers Who Spend the Most Orders
Select c.customer_id, c.name, SUM(O.total_amount) AS Total_Spend
From orders o
Join customers c On o.customer_id = c.customer_id
Group By c.customer_id, c.name
Order By Total_Spend DESC;

# Calculate Stock Filling After Fullfilling All Orders
SELECT
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS order_quantity
FROM books AS b
LEFT JOIN orders AS o
    ON b.book_id = o.book_id
GROUP BY b.book_id;




 
 








 
 
 

