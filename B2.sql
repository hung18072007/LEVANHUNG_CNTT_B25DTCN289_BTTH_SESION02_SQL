USE B2;
 -- đg thiếu not null ở fullname
 -- đg thiếu not null unique ở email
 -- đg thiếu kiểm tra độ tuổi 
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);
ALTER TABLE CUSTOMERS 
MODIFY Email VARCHAR(100) NOT NULL;
ALTER TABLE CUSTOMERS 
ADD CONSTRAINT Email UNIQUE (Email);
ALTER TABLE CUSTOMERS 
ADD CONSTRAINT Age CHECK (Age > 0 AND Age < 150);
ALTER TABLE CUSTOMERS 
MODIFY FullName VARCHAR(100) NOT NULL;