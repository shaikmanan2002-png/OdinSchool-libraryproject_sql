-- Problem 1: Comprehensive Library Report

-- 1. Books Not Loaned Out in the Last 6 Months
select books.bookid,title,genre,loandate,returned from books
left join loans 
on books.BookID = loans.BookID
where LoanDate between '2024-06-15' and '2024-12-15';



-- 2. Top Members by Number of Books Borrowed in the Last Year
select MemberID,count(BookID) as booksborrowedlastyear from loans
where loandate between '2024-01-01' and '2024-12-01'
group by memberid
order by booksborrowedlastyear desc;

-- 3. Overdue Books Report
select books.bookid,title,duedate,ReturnDate from books
join loans on books.BookID=loans.BookID
where ReturnDate is null;



-- 4. Top 3 Most Borrowed Categories
select genre, count(loans.bookid) from loans
join books on books.BookID = loans.BookID
group by genre
order by count(loans.bookid) desc
limit 3;

-- 5. Are there any books Belonging to Multiple Categories
select books.bookid,title,genre,count(CategoryID) as countcategory
from books
join bookcategories on books.BookID = bookcategories.BookID
group by books.BookID,Title;


-- Problem 2: Advanced Library Data Analysis

-- 6. Average Number of Days Books Are Kept
select avg(datediff(returndate,loandate)) as avgdayskept from loans;

-- 7. Members with Reservations but No Loans in the Last Year
select memberid from reservations
where MemberID not in (select MemberID from loans
where loandate between '2023-01-01' and '2023-12-01');


-- 8. Percentage of Books Loaned Out per Category
SELECT c.CategoryName,COUNT(DISTINCT CASE WHEN l.BookID IS NOT NULL THEN b.BookID END) * 100.0 / COUNT(DISTINCT b.BookID) 
AS PercentageLoaned
FROM categories c
JOIN bookcategories bc ON c.CategoryID = bc.CategoryID
JOIN books b ON bc.BookID = b.BookID
LEFT JOIN loans l ON b.BookID = l.BookID
GROUP by c.CategoryName;
-- 9. Total Number of Loans and Reservations Per Member
select count(reservationid),count(loanid),m.MemberID from members m
left join reservations r on m.MemberID = r.MemberID
join loans l on m.MemberID = l.MemberID
group by m.MemberID
order by count(ReservationID) desc,count(loanid) desc;
-- 10. Find Members Who Borrowed Books by the Same Author More Than Once
select books.authorid,members.memberid,count(*) as timesborrow from books
join loans
on loans.bookid = books.BookID
join members
on members.memberid = loans.MemberID
group by books.authorid,members.memberid
having count(*)>1;

-- 11. List Members Who Have Both Borrowed and Reserved the Same Book
select m.MemberID,m.firstname,m.lastname,b.bookid,r.reservationid from members m
join loans l
on m.MemberID=l.MemberID
join reservations r
on r.MemberID=m.MemberID
and l.bookid=r.bookid
join books b
on l.bookid=b.bookid;


-- 12. Books Loaned and Never Returned
select bookid,loanid,loandate,returndate from loans
where returndate is null;

-- 13. Authors with the Most Borrowed Books
select authorid,count(bookid) as mostborrowed from books
group by authorid
order by mostborrowed desc;

-- 14. Books Borrowed by Members Who Joined in the Last 6 Months
select members.memberid,bookid,loanid,MembershipStartDate from members
join loans on loans.MemberID=members.MemberID
where MembershipStartDate > '2023-06-01';
