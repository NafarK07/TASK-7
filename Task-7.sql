USE LibraryManagement;

-- Simple View: Books with Authors
CREATE VIEW BookDetails AS
SELECT 
    b.book_id,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author_name,
    b.publication_year,
    b.total_copies,
    b.available_copies
FROM Books b
JOIN Book_Authors ba ON b.book_id = ba.book_id
JOIN Authors a ON ba.author_id = a.author_id;

-- View usage
SELECT * FROM BookDetails;

-- View with Filtering
CREATE VIEW AvailableBooks AS
SELECT 
    title, 
    available_copies
FROM Books
WHERE available_copies > 0;

SELECT * FROM AvailableBooks;

-- View with Aggregation
CREATE VIEW BorrowCountPerMember AS
SELECT 
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    COUNT(br.borrowing_id) AS total_borrowed
FROM Members m
LEFT JOIN Borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.first_name, m.last_name;

SELECT * FROM BorrowCountPerMember;

-- View for Security (hiding emails)
CREATE VIEW MemberPublicInfo AS
SELECT 
    member_id,
    first_name,
    last_name,
    join_date
FROM Members;

SELECT * FROM MemberPublicInfo;

-- View using Subquery (Nested)
CREATE VIEW MostBorrowedBooks AS
SELECT 
    b.title,
    (SELECT COUNT(*) FROM Borrowings br WHERE br.book_id = b.book_id) AS total_borrowed
FROM Books b
ORDER BY total_borrowed DESC;

SELECT * FROM MostBorrowedBooks;

-- View with WITH CHECK OPTION (to enforce rule)
CREATE VIEW ActiveMembers AS
SELECT * FROM Members
WHERE join_date <= CURDATE()
WITH CHECK OPTION;

SELECT * FROM ActiveMembers;

-- Updating data through a simple view (works only for base-table views)
UPDATE AvailableBooks
SET available_copies = 5
WHERE title = 'Murder on the Orient Express';

-- Drop a view
DROP VIEW IF EXISTS MemberPublicInfo;
