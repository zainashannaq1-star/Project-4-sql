CREATE DATABASE LibraryDB;
GO
USE LibraryDB;
Go
CREATE TABLE Books (
    ID INT PRIMARY KEY IDENTITY,
    CategorieID INT,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    PublicationYear INT,
    AvailabilityStatus VARCHAR(20),
    FOREIGN KEY (CategorieID) REFERENCES Categories(ID) 
);
CREATE TABLE Members (
    ID INT PRIMARY KEY IDENTITY,
    Name VARCHAR(100),
    Contact VARCHAR(20),
    MembershipType VARCHAR(20),
    RegistrationDate DATE
);
--MemberBook( Junction Table,يربط Members و Books,خاص بالاستعارة)
CREATE TABLE MemberBook (
    ID INT PRIMARY KEY IDENTITY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    DueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(ID),
    FOREIGN KEY (BookID) REFERENCES Books(ID)
);
CREATE TABLE Staff (
    ID INT PRIMARY KEY IDENTITY,
    Name VARCHAR(100),
    Contact VARCHAR(20),
    Section VARCHAR(50),
    EmploymentDate DATE
);
CREATE TABLE Categories (
    ID INT PRIMARY KEY IDENTITY,
    Name VARCHAR(50),
    Description VARCHAR(200)
);
--Reservations (Junction Table, يربط Members و Books , خاص بالحجز)

CREATE TABLE Reservations (
    ID INT PRIMARY KEY IDENTITY,
    MemberID INT,
    BookID INT,
    ReservationDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (MemberID) REFERENCES Members(ID),
    FOREIGN KEY (BookID) REFERENCES Books(ID)
);
CREATE TABLE Fines (
    ID INT PRIMARY KEY IDENTITY,
    MemberID INT,
    Amount DECIMAL(10,2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (MemberID) REFERENCES Members(ID)
);
INSERT INTO Books VALUES
(1,'Database Fundamentals','John Smith','Education',2020,'Available'),
(2,'SQL for Beginners','Ali Ahmad','Education',2021,'Available'),
(3,'C# Programming','Sara Ali','Programming',2019,'Available'),
(4,'AI Basics','Omar Khaled','Technology',2022,'Available'),
(5,'ReturnDate','Lina Noor','Science',2023,'Available');

INSERT INTO Members VALUES
('Ahmad','123456789','Student','2025-01-01'),
('Lina','987654321','Teacher','2024-05-06'),
('Omar','555666777','Student','2024-06-05'),
('Sara','444555666','Visitor','2023-03-10'),
('Khaled','777888999','Student','2024-01-05');

INSERT INTO MemberBook VALUES
(1,2,'2024-01-02','2024-01-05','2024-01-06'),
(2,3,'2024-01-03','2024-01-06','2024-01-06'),
(3,1,'2024-01-04','2024-01-07',NULL),
(4,3,'2024-01-05','2024-01-08','2024-01-10'),
(5,2,'2024-01-06','2024-01-09','2024-01-09');

INSERT INTO Reservations VALUES
(1,1,'2024-01-01','Pending'),
(2,2,'2024-01-02','Completed'),
(3,3,'2024-01-03','Cancelled'),
(4,4,'2024-01-04','Pending'),
(5,5,'2024-01-05','Completed');

INSERT INTO Categories VALUES
('Education','Educational books'),
('Programming','Coding books'),
('Technology','Tech related books'),
('Science','Scientific books'),
('Literature','Novels and stories');

INSERT INTO Staff VALUES
('Ali','111222333','IT','2022-01-01'),
('Sara','222333444','Management','2021-05-10'),
('Omar','333444555','Support','2023-02-15'),
('Lina','444555666','Books','2020-07-20'),
('Ahmad','555666777','Archives','2019-09-25');

INSERT INTO Fines VALUES
(1,10.50,'Paid'),
(2,5.00,'Unpaid'),
(3,7.25,'Paid'),
(1,3.00,'Unpaid'),
(4,12.00,'Paid');

--Q1
SELECT * 
FROM Members
WHERE RegistrationDate = '2025-01-01';

--Q2
SELECT * 
FROM Books
WHERE Title = 'Database Fundamentals';
--Q3
ALTER TABLE Members
ADD Email VARCHAR(100);
--Q4
INSERT INTO Members (Name, Contact, MembershipType, RegistrationDate, Email)
VALUES ('Omar','9876543210','Student','2024-06-05','Omar@gmail.com');
--Q5
SELECT Members.*
FROM Members
JOIN Reservations ON Members.ID = Reservations.MemberID;
--Q6

SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
JOIN Books ON Books.ID = MemberBook.BookID
WHERE Books.Title ='SQL for Beginners';
--Q7
SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
JOIN Books ON Books.ID = MemberBook.BookID
WHERE Books.Title = 'C# Programming'
AND ReturnDate IS NOT NULL;
--Q8
SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
WHERE  DueDate != ReturnDate

--SELECT Members.*
--FROM Members
--JOIN MemberBook ON Members.ID = MemberBook.MemberID
--WHERE ReturnDate > DueDate;
--Q9
SELECT BookID, COUNT(*) AS TimesBorrowed
FROM MemberBook
GROUP BY BookID
HAVING COUNT(*) > 3;

--Q10

SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
WHERE BorrowDate BETWEEN '2024-01-01' AND '2024-01-10';
--Q11
SELECT  COUNT(Title) As TotalBooks
FROM Books;
--Q12
SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
WHERE ReturnDate IS NULL;
--Q13
SELECT Members.*
FROM Members
JOIN MemberBook ON Members.ID = MemberBook.MemberID
JOIN Books ON Books.ID = MemberBook.BookID
WHERE Books.Title =' Fiction category';