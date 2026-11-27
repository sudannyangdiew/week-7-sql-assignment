-- ============================================================================
-- Week 7 Assignment: Database Design and Normalization
-- ============================================================================

-- ============================================================================
-- Question 1: Achieving First Normal Form (1NF)
-- ============================================================================
-- Issue: The Products column in ProductDetail holds multiple comma-separated
-- values in a single cell, violating 1NF (atomicity).
-- Solution: Create a normalized table (ProductDetail_1NF) where each row
-- represents a single product for an order, using a composite primary key
-- (OrderID, Product).

CREATE TABLE ProductDetail_1NF (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Product VARCHAR(100) NOT NULL,
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');

-- Verify Question 1 result
SELECT * FROM ProductDetail_1NF;


-- ============================================================================
-- Question 2: Achieving Second Normal Form (2NF)
-- ============================================================================
-- Issue: In OrderDetails with composite primary key (OrderID, Product),
-- CustomerName depends only on OrderID (a partial dependency), violating 2NF.
-- Solution: Decompose into two tables:
--   1. Orders (OrderID PK, CustomerName)
--   2. OrderItems (OrderID, Product composite PK, Quantity, FK -> Orders)

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerName)
VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');

INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);

-- Verify Question 2 results
SELECT * FROM Orders;
SELECT * FROM OrderItems;
