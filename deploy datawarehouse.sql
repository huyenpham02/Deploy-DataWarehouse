USE `deploy datawarehouse`;

CREATE TABLE IF NOT EXISTS Channel (
    ChannelID INT PRIMARY KEY,
    Channel VARCHAR(255) NOT NULL,
    ChannelType VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS TargetAudience (
    TAID INT PRIMARY KEY,
    Description TEXT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Promotion (
    PromotionID INT PRIMARY KEY,
    Name TEXT NOT NULL,
    Description TEXT,
    Quantity INT NOT NULL,
    DiscountAmount INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 4) Bảng không phụ thuộc (an toàn tạo trước)
CREATE TABLE IF NOT EXISTS Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(255) NOT NULL,
    Team VARCHAR(255) NOT NULL,
    PhoneNumber INT NOT NULL,
    CorpEmail VARCHAR(255) NOT NULL,
    PersonalEmail VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS SaleStatus (
    StatusID INT PRIMARY KEY,
    StatusName VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Location (
    PostalCode INT PRIMARY KEY,
    Country VARCHAR(255) NOT NULL,
    Region VARCHAR(255) NOT NULL,
    City VARCHAR(255) NOT NULL,
    Province VARCHAR(255) NOT NULL,
    Ward VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Shipper (
    ShipperID INT PRIMARY KEY,
    `Name` VARCHAR(255) NOT NULL,
    CompanyName VARCHAR(255) NOT NULL,
    PhoneNumber INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Payment (
    PaymentType VARCHAR(191) PRIMARY KEY,
    `Description` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS DeliveryType (
    DeliveryType VARCHAR(191) PRIMARY KEY,
    `Description` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



CREATE TABLE IF NOT EXISTS Package (
    PackageStatus VARCHAR(191) PRIMARY KEY,
    `Description` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS PartnerStatus (
    PartnerStatus VARCHAR(191) PRIMARY KEY,
    `Description` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Category (
    CategoryID INT PRIMARY KEY,
    ProductID TEXT NOT NULL,
    CategoryName VARCHAR(50) NOT NULL,
    `Description` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Supplier (
    SupplierID INT PRIMARY KEY,
    CompanyName TEXT NOT NULL,
    ContactName TEXT NOT NULL,
    PhoneNumber INT NOT NULL,
    Address TEXT NOT NULL,
    PostalCode INT NOT NULL,
    Website VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS ReorderLevel (
    ReorderLevel INT PRIMARY KEY,
    `Description` TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(255) NOT NULL,
    PhoneNumber INT NOT NULL,
    Email VARCHAR(255),
    Birthday DATE NOT NULL,
    Address TEXT NOT NULL,
    PostalCode INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 5) Bảng có khóa ngoại phụ thuộc các bảng trên
USE `deploy datawarehouse`;

DROP TABLE IF EXISTS Product;

CREATE TABLE Product (
    ProductID     INT PRIMARY KEY,
    ProductName   TEXT NOT NULL,
    `Unit`        VARCHAR(50) NOT NULL,
    Weight        INT NOT NULL,
    `Size`        VARCHAR(50) NOT NULL,
    SupplierID    INT NOT NULL,
    CategoryID    INT NOT NULL,
    UnitPrice     INT NOT NULL,
    UnitsInStock  INT NOT NULL,
    Discontinued  INT NOT NULL,
    ReorderLevel  INT NOT NULL,
    FOREIGN KEY (SupplierID)   REFERENCES `deploy datawarehouse`.Supplier(SupplierID),
    FOREIGN KEY (CategoryID)   REFERENCES `deploy datawarehouse`.Category(CategoryID),
    FOREIGN KEY (ReorderLevel) REFERENCES `deploy datawarehouse`.ReorderLevel(ReorderLevel)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS Social_Campaign (
    CampaignID INT PRIMARY KEY,
    CampaignName TEXT NOT NULL,
    ChannelID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    TAID INT NOT NULL,
    PromotionID INT NOT NULL,
    MKTExpense BIGINT NOT NULL,
    EmployeeID INT NOT NULL,
    Impressions BIGINT NOT NULL,
    Reach BIGINT NOT NULL,
    FOREIGN KEY (ChannelID) REFERENCES Channel(ChannelID),
    FOREIGN KEY (TAID) REFERENCES TargetAudience(TAID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (PromotionID) REFERENCES Promotion(PromotionID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS MKTInteraction (
    InteractionID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    CampaignID INT NOT NULL,
    Datetime DATETIME NOT NULL,
    ChannelID INT NOT NULL,
    isClick INT DEFAULT 0,
    isShare INT DEFAULT 0,
    isInbox INT DEFAULT 0,
    isOrder INT DEFAULT 0,
    FOREIGN KEY (ChannelID) REFERENCES Channel(ChannelID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (CampaignID) REFERENCES Social_Campaign(CampaignID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS SalesInteraction (
    SalesID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    Datetime DATETIME NOT NULL,
    ChannelID INT NOT NULL,
    StatusID INT NOT NULL,
    DetailNote TEXT,
    FOREIGN KEY (ChannelID) REFERENCES Channel(ChannelID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (StatusID) REFERENCES SaleStatus(StatusID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS OrderDetail (
    OrderID INT PRIMARY KEY,
    `Source` INT NOT NULL,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price INT NOT NULL,
    OrderDate DATE NOT NULL,
    Discount INT DEFAULT 0,
    PromotionID INT,
    RedemptionDate DATE,
    FOREIGN KEY (`Source`) REFERENCES Channel(ChannelID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
    FOREIGN KEY (PromotionID) REFERENCES Promotion(PromotionID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


CREATE TABLE IF NOT EXISTS Settlement (
    DeliveryID INT PRIMARY KEY,
    CashOnDelivery INT NOT NULL,
    PrepaidByShop INT NOT NULL,
    ReturnFeePaidByShop INT DEFAULT 0,
    DeliveryFee INT NOT NULL,
    InsuranceFee INT DEFAULT 0,
    ReturnFee INT DEFAULT 0,
    StorageFee INT DEFAULT 0,
    AddressChangeFee INT DEFAULT 0,
    InspectionFee INT DEFAULT 0,
    FOREIGN KEY (DeliveryID) REFERENCES Delivery(DeliveryID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
