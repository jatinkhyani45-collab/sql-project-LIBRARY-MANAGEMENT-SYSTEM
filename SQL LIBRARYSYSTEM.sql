create database LIBRARYSYSTEM;
use  LIBRARYSYSTEM;
-- DROP TABLES (correct order)

-- DROP TABLE IF EXISTS returned_status;
-- DROP TABLE IF EXISTS issued_table;
-- DROP TABLE IF EXISTS employees;
-- DROP TABLE IF EXISTS members;
-- DROP TABLE IF EXISTS books;
-- DROP TABLE IF EXISTS branch;

-- TABLE 1: branch

CREATE TABLE branchhhhhh (
    branch_id VARCHAR(10) PRIMARY KEY,
    manager_id VARCHAR(10),
    branch_address VARCHAR(50),
    contact_no VARCHAR(15)
);

-- TABLE 2: employees

CREATE TABLE employeeeeees(
    emp_id VARCHAR(15) PRIMARY KEY,
    emp_name VARCHAR(17),
    position VARCHAR(20),
    salary DECIMAL(10,2),
    branch_id VARCHAR(10),
    
    FOREIGN KEY (branch_id)
    REFERENCES branch(branch_id)
);

-- TABLE 3: books

CREATE TABLE books(
    isbn VARCHAR(25) PRIMARY KEY,
    book_title VARCHAR(55),
    category VARCHAR(20),
    rental_price FLOAT,  
    status VARCHAR(10),
    author VARCHAR(35),
    publisher VARCHAR(55)
);

-- TABLE 4: members

CREATE TABLE members(
    member_id VARCHAR(10) PRIMARY KEY,
    member_name VARCHAR(25),
    member_address VARCHAR(75),
    reg_date DATE
);

-- TABLE 5: issued_table

CREATE TABLE issued_table(
    issued_id VARCHAR(15) PRIMARY KEY,
    issued_member_id VARCHAR(10), 
    issued_date DATE,
    issued_book_isbn VARCHAR(25),  
    issued_emp_id VARCHAR(15), 

    FOREIGN KEY (issued_member_id)
    REFERENCES members(member_id),

    FOREIGN KEY (issued_book_isbn)
    REFERENCES books(isbn),

    FOREIGN KEY (issued_emp_id)
    REFERENCES employeeeeees(emp_id)
);


-- TABLE 6: returned_status

CREATE TABLE returned_status(
    return_id VARCHAR(15) PRIMARY KEY,
    issued_id VARCHAR(15),  
    return_date DATE,

    FOREIGN KEY (issued_id)
    REFERENCES issued_table(issued_id)
);


-- CHECK DATA

SELECT * FROM books;
SELECT * FROM branch;
SELECT * FROM employeeeeees;
SELECT * FROM issued_table;
SELECT * FROM returned_status;
SELECT * FROM members;

-- DATA VALIDATION CHECK:

SELECT COUNT(*) FROM branch;
SELECT COUNT(*) FROM employeeeeees;
SELECT COUNT(*) FROM books;
SELECT COUNT(*) FROM members;
SELECT COUNT(*) FROM issued_table;
SELECT COUNT(*) FROM returned_status;

-- PROJECT TITLE: Library Management System (SQL Project 01)
-- SUBTITLE: Query-Based Analysis Using SELECT, JOINS, CTEs, Window Functions & Business Scenarios


-- SECTION 1: Basic Queries
-- ========================


-- Q1: Retrieve all records from the books table

SELECT * FROM books;

-- Q2: Display book_title and author from books

SELECT book_title, author
	FROM books;

-- Q3: Fetch member_name along with reg_date

SELECT member_name,reg_date
 	FROM members;

-- Q4: Retrieve employees working in branch 'B001'
 
SELECT *
	FROM employeeeeees
	WHERE branch_id = 'B001';


-- Q5: List all books belonging to 'Fiction' category

SELECT * FROM books
	WHERE category='Fiction' ;

-- Q6: Find books with rental_price greater than 50

SELECT * FROM books
	WHERE  rental_price>50;

-- Q7: Display employees earning more than 30000

SELECT * FROM employeeeeees
	WHERE salary>30000
	ORDER BY salary DESC;

-- Q8: Retrieve members registered after '2023-01-01'

SELECT * FROM members
	WHERE reg_date>'2023-01-01';
	
-- Q9: List all books with status = 'yes'

SELECT * FROM books
	WHERE status = 'yes';

-- Q10: Fetch issued records for date '2024-01-10'
SELECT issued_id,
       issued_member_id,
       issued_book_isbn,
       issued_emp_id,
       issued_date
FROM issued_table
WHERE issued_date = '2024-01-10';

-- Q11: Display employees sorted by salary DESC

SELECT emp_id,
       emp_name,
       position,
       salary
FROM employeeeeees
ORDER BY salary DESC;

-- Q12: List books sorted by rental_price ASC

SELECT book_title,
	rental_price
	FROM books
	ORDER BY  rental_price ASC;

-- Q13: Retrieve members sorted by latest registration date
SELECT member_id,
	   member_name,
	   reg_date
FROM members
ORDER BY reg_date DESC; 

-- Q14: Find books written by 'Jared Diamond'

SELECT book_title,
	   category,
	   author
FROM books
WHERE author ='Jared Diamond';
-- Q15: Display employees with position= 'Manager'

SELECT emp_id,
	   emp_name,
	   position
FROM employeeeeees
WHERE position= 'Manager';
	
-- Q16: Retrieve books with rental_price BETWEEN 2 AND 6.5

SELECT isbn,
	   book_title,
	   category,
	   rental_price
FROM books
WHERE rental_price BETWEEN 2 AND 6.5
ORDER BY rental_price DESC;

-- Q17: Find members whose address contains 'Kolkata'

SELECT member_id,
	   member_name,
	   member_address
FROM members
WHERE member_address LIKE '%Kolkata%';

-- CHECK DATA

SELECT * FROM books;
SELECT * FROM branch;
SELECT * FROM employeeeeees;
SELECT * FROM issued_table;
SELECT * FROM returned_status;
SELECT * FROM members;
-- Q18: Fetch issued records for member_id = 'C101'

SELECT issued_id,
	   issued_member_id,
	   issued_book_isbn
FROM issued_table
WHERE issued_member_id = 'C101';

-- Q19: Retrieve return records before '2025-02-01'

SELECT * FROM returned_status
WHERE return_date<'2025-02-01';

-- Q20: List books where status = 'no'
SELECT isbn,
		book_title,
		category,
		author,
		status
FROM books
WHERE status = 'no';


-- SECTION 2: Intermediate Queries
-- ===============================

-- Q21: Retrieve issued books with member_name

SELECT i.issued_id,
       m.member_name,
       i.issued_book_isbn,
       i.issued_date
FROM issued_table AS i
JOIN members AS m
ON i.issued_member_id = m.member_id;

-- Q22: Display issued books with employee name

SELECT i.issued_id,
	   i.issued_book_isbn,
	   e.emp_id,
	   emp_name
FROM issued_table AS i
join employeeeeees AS e
ON i.issued_emp_id=e.emp_id;

	  
-- Q23: Fetch issued book details with branch information
SELECT i.issued_id,
	   i.issued_book_isbn,
	   i.issued_date,
	   i.issued_member_id,
	   b.branch_id,
	   b.branch_address,
	   b.contact_no
FROM issued_table AS I
JOIN employeeeeees AS e
ON i.issued_emp_id = e.emp_id
JOIN branch AS b
ON b.branch_id = e.branch_id;

-- Q24: Count total books issued per member

SELECT issued_member_id,
       COUNT(issued_book_isbn) AS total_books_issued
FROM issued_table
GROUP BY issued_member_id;

-- Q25: Count total books handled per employee

SELECT issued_emp_id,
       COUNT(*) AS total_books_handled
FROM issued_table
GROUP BY issued_emp_id
ORDER BY total_books_handled DESC;

-- Q26: Count total books per category

SELECT category,
		COUNT(isbn) AS total_books
FROM books
GROUP BY category
ORDER BY total_books DESC;

-- Q27: Find total employees in each branch
SELECT branch_id,
	COUNT(emp_id) AS total_employeeeeees
FROM employeeeeees
GROUP BY branch_id
ORDER BY total_employeeeeees DESC;

-- Q28: Calculate average salary per branch

SELECT branch_id,
	 ROUND(AVG(salary), 2) AS avg_salary
FROM employeeeeees
GROUP BY branch_id
ORDER BY avg_salary DESC;


-- Q29: Compute total rental revenue per book

SELECT b.isbn,
       b.book_title,
       COUNT(i.issued_id) * b.rental_price AS total_revenue
FROM books AS b
JOIN issued_table AS i
ON b.isbn = i.issued_book_isbn
GROUP BY b.isbn, b.book_title, b.rental_price
ORDER BY total_revenue DESC;


-- Q30: Count how many times each book is issued
 SELECT issued_book_isbn,
 	COUNT(*) AS  total_times_issued
	FROM issued_table
	GROUP BY issued_book_isbn
	ORDER BY  total_times_issued DESC;

-- Q31: Identify members issuing more than 3 books
SELECT m.member_id,
       m.member_name,
       COUNT(i.issued_id) AS total_books_issued
FROM members AS m
JOIN issued_table AS i
ON i.issued_member_id = m.member_id
GROUP BY m.member_id, m.member_name
HAVING COUNT(i.issued_id) > 3;


-- Q32: Find employees handling more than 5 issues
SELECT e.emp_id,
	   e.emp_name,
	   COUNT(i.issued_emp_id) AS NO_OF_handling
	   FROM employeeeeees AS e
	   JOIN issued_table AS i
	   ON  e.emp_id = i.issued_emp_id
	   GROUP BY  e.emp_id,e.emp_name
	   HAVING COUNT(i.issued_emp_id) > 5;

-- Q33: List branches having more than 2 employees

SELECT b.branch_id,
       b.branch_address,
	   COUNT(e.emp_id) AS total_emp
	   FROM branch AS b
	   JOIN employeeeeees AS e
	   ON b.branch_id=e.branch_id
	   GROUP BY  b.branch_id,b.branch_address
	   HAVING COUNT(e.emp_id) > 2;

-- Q34: Identify categories having more than 5 books

SELECT category,
	   COUNT(isbn) as total_boook
	   FROM books
	   GROUP BY category
	   HAVING COUNT(isbn) > 5;

-- Q35: Calculate total books issued per day

SELECT issued_date,
		COUNT(issued_book_isbn) AS sum_of_book_by_day
		FROM issued_table
		GROUP BY issued_date
		ORDER BY issued_date ;

-- Q36: Display books with their issue count

SELECT issued_book_isbn,
	COUNT(*) AS NO_OF_ISSUED
	FROM issued_table
	GROUP BY issued_book_isbn
	ORDER BY  NO_OF_ISSUED DESC;


-- Q37: Count total books returned per member
SELECT i.issued_member_id,
       COUNT(r.return_id) AS total_books_returned				
FROM issued_table AS i
JOIN returned_status AS r
ON i.issued_id = r.issued_id
GROUP BY i.issued_member_id
ORDER BY total_books_returned DESC;
-- Q38: Calculate total books handled per employee

SELECT e.emp_id,
       e.emp_name,
       COUNT(i.issued_id) AS total_books_handled					
FROM employeeeeees AS e
JOIN issued_table AS i
ON e.emp_id = i.issued_emp_id
GROUP BY e.emp_id, e.emp_name
ORDER BY total_books_handled DESC;

-- Q39: Compute branch-wise total issued books

SELECT b.branch_id,
	   b.branch_address,
	   COUNT(i.issued_book_isbn) AS total_books_per_branch
	   FROM branch AS b
	   JOIN employeeeeees AS e
	   ON b.branch_id =e.branch_id
	   JOIN issued_table AS i
	   ON i.issued_emp_id = e.emp_id
	   GROUP BY  b.branch_id, b.branch_address
	   ORDER BY total_books_per_branch DESC;
	   


-- Q40: Identify publishers with more than 3 books
SELECT publisher,
       COUNT(isbn) AS total_books				
FROM books
GROUP BY publisher
HAVING COUNT(isbn) > 3;

-- SECTION 3: Advanced Queries
-- ===========================



-- Q41: Find books with rental_price above average
SELECT isbn,book_title,category
	FROM books
	WHERE rental_price>( SELECT AVG(rental_price)  
	FROM books
);

-- Q42: Retrieve employees earning above average salary
 SELECT emp_id,emp_name,position
 	FROM employeeeeees
    WHERE salary > (
    select avg(salary)
	from employeeeeees
	);

-- Q43: Identify members with maximum issued books
SELECT issued_member_id,
        COUNT(issued_book_isbn) AS total_books_issued
		FROM issued_table
		GROUP BY issued_member_id
		HAVING COUNT(issued_book_isbn) =(SELECT MAX(book_count)
   	    FROM(SELECT COUNT(issued_book_isbn) AS book_count
        FROM issued_table
        GROUP BY issued_member_id) AS max_table);

-- Q44: Find most frequently issued book

SELECT issued_book_isbn,
       COUNT(*) AS total_issue_count
FROM issued_table
GROUP BY issued_book_isbn
HAVING COUNT(*) =
(
    SELECT MAX(issue_count)
    FROM
    (
        SELECT COUNT(*) AS issue_count
        FROM issued_table
        GROUP BY issued_book_isbn
    ) AS max_table
);

-- Q45: Identify employees with highest issues handled

SELECT issued_emp_id,
       COUNT(*) AS total_issues_handled
FROM issued_table
GROUP BY issued_emp_id
HAVING COUNT(*) =
(
    SELECT MAX(issue_count)
    FROM
    (
        SELECT COUNT(*) AS issue_count
        FROM issued_table
        GROUP BY issued_emp_id
    ) AS max_table
);


