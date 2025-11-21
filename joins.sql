USE LibraryDB;

-- ======================================
-- 1. INNER JOIN
-- Books with their authors
-- ======================================
SELECT 
    Books.title,
    Author.name AS author_name
FROM Books
INNER JOIN Author
    ON Books.author_id = Author.author_id;

-- Members with their borrowed books
SELECT 
    Members.name AS member_name,
    Books.title AS book_title,
    Borrow_Records.borrow_date
FROM Borrow_Records
INNER JOIN Members ON Borrow_Records.member_id = Members.member_id
INNER JOIN Books ON Borrow_Records.book_id = Books.book_id;

-- ======================================
-- 2. LEFT JOIN
-- All books even if not borrowed
-- ======================================
SELECT 
    Books.title,
    Borrow_Records.borrow_date
FROM Books
LEFT JOIN Borrow_Records
    ON Books.book_id = Borrow_Records.book_id;

-- All authors even if they wrote no books
SELECT 
    Author.name,
    Books.title
FROM Author
LEFT JOIN Books
    ON Author.author_id = Books.author_id;

-- ======================================
-- 3. RIGHT JOIN (MySQL supports it)
-- All borrow records even if book missing
-- ======================================
SELECT 
    Books.title,
    Borrow_Records.borrow_date
FROM Books
RIGHT JOIN Borrow_Records
    ON Books.book_id = Borrow_Records.book_id;

-- ======================================
-- 4. FULL OUTER JOIN
-- (MySQL workaround using UNION)
-- ======================================

-- All authors and their books, even unmatched ones
SELECT 
    A.name AS author_name,
    B.title AS book_title
FROM Author A
LEFT JOIN Books B ON A.author_id = B.author_id

UNION

SELECT 
    A.name AS author_name,
    B.title AS book_title
FROM Author A
RIGHT JOIN Books B ON A.author_id = B.author_id;

-- ======================================
-- 5. CROSS JOIN
-- (Cartesian product)
-- ======================================
SELECT 
    Members.name AS member_name,
    Books.title AS book_title
FROM Members
CROSS JOIN Books;

-- ======================================
-- 6. SELF JOIN (Example)
-- (Assume comparing authors from same country)
-- ======================================
SELECT 
    A1.name AS author1,
    A2.name AS author2,
    A1.country
FROM Author A1
JOIN Author A2
    ON A1.country = A2.country
    AND A1.author_id <> A2.author_id;
