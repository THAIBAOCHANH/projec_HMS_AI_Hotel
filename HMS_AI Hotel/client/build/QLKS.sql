-- Bảng Roles
CREATE TABLE Roles (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL,
    description NVARCHAR(255) NULL
);

-- Bảng Users
CREATE TABLE Users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(100) NOT NULL,
    password NVARCHAR(255) NOT NULL,
    phone NVARCHAR(50) NULL,
    address NVARCHAR(255) NULL,
    avatar NVARCHAR(MAX) NULL,
    name NVARCHAR(50) NOT NULL,
    date_of_birth DATE NULL,
    country NVARCHAR(50) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL,
    roleId INT NULL FOREIGN KEY REFERENCES Roles(id),
    status NVARCHAR(20) NOT NULL DEFAULT 'Active',
    verificationCode NVARCHAR(10) NULL,
    verificationCodeExpiresAt DATETIME2 NULL,
    isVerified BIT NOT NULL DEFAULT 0
);

-- Bảng Hotels
CREATE TABLE Hotels (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    address NVARCHAR(255) NOT NULL,
    city NVARCHAR(60) NOT NULL,
    country NVARCHAR(60) NOT NULL,
    phone NVARCHAR(20) NULL,
    email NVARCHAR(100) NULL,
    rating DECIMAL(2,1) NULL,
    image NVARCHAR(255) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL
);

-- Bảng Room_Types
CREATE TABLE Room_Types (
    id INT IDENTITY(1,1) PRIMARY KEY,
    hotelId INT NOT NULL FOREIGN KEY REFERENCES Hotels(id),
    name NVARCHAR(60) NOT NULL,
    description NVARCHAR(MAX) NULL,
    basePrice DECIMAL(10,2) NOT NULL,
    maxAdults INT NOT NULL,
    maxChildren INT NOT NULL,
    image NVARCHAR(255) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL
);

-- Bảng Rooms
CREATE TABLE Rooms (
    id INT IDENTITY(1,1) PRIMARY KEY,
    hotelId INT NOT NULL FOREIGN KEY REFERENCES Hotels(id),
    roomTypeId INT NOT NULL FOREIGN KEY REFERENCES Room_Types(id),
    roomNumber NVARCHAR(20) NOT NULL,
    floor INT NULL,
    status NVARCHAR(20) NOT NULL,
    image NVARCHAR(255) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL,
    description NVARCHAR(255) NULL
);

-- Bảng Services
CREATE TABLE Services (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    description NVARCHAR(255),
    price DECIMAL(10,2),
    icon NVARCHAR(100),
    hotelId INT NOT NULL FOREIGN KEY REFERENCES Hotels(id),
    status NVARCHAR(20) NOT NULL DEFAULT 'Active',
    UpdatedAt DATETIME2 NULL
);

-- Bảng Amenities
CREATE TABLE Amenities (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(60) NOT NULL,
    icon NVARCHAR(100) NULL,
    status NVARCHAR(20) NOT NULL DEFAULT 'Active',
    number INT NOT NULL DEFAULT 0,
    description NVARCHAR(255) NULL
);

-- Bảng Room_Amenities
CREATE TABLE Room_Amenities (
    roomTypeId INT NOT NULL FOREIGN KEY REFERENCES Room_Types(id),
    amenityId INT NOT NULL FOREIGN KEY REFERENCES Amenities(id),
    isIncluded BIT NOT NULL DEFAULT 0,
    PRIMARY KEY (roomTypeId, amenityId)
);

-- Bảng Bookings
CREATE TABLE Bookings (
    id INT IDENTITY(1,1) PRIMARY KEY,
    userId INT NOT NULL FOREIGN KEY REFERENCES Users(id),
    hotelId INT NOT NULL FOREIGN KEY REFERENCES Hotels(id),
    roomTypeId INT NOT NULL FOREIGN KEY REFERENCES Room_Types(id),
    roomId INT NULL FOREIGN KEY REFERENCES Rooms(id),
    checkInDate DATE NOT NULL,
    checkOutDate DATE NOT NULL,
    adults INT NOT NULL,
    children INT NULL,
    status NVARCHAR(20) NOT NULL,
    totalAmount DECIMAL(10,2) NOT NULL,
    paymentStatus NVARCHAR(20) NOT NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL
);

-- Bảng Payments
CREATE TABLE Payments (
    id INT IDENTITY(1,1) PRIMARY KEY,
    bookingId INT NOT NULL FOREIGN KEY REFERENCES Bookings(id),
    userId INT NOT NULL FOREIGN KEY REFERENCES Users(id),
    amount DECIMAL(10,2) NOT NULL,
    method NVARCHAR(30) NOT NULL,
    status NVARCHAR(20) NOT NULL,
    orderId NVARCHAR(50) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL
);

-- Bảng Stays
CREATE TABLE Stays (
    id INT IDENTITY(1,1) PRIMARY KEY,
    bookingId INT NOT NULL FOREIGN KEY REFERENCES Bookings(id),
    roomId INT NOT NULL FOREIGN KEY REFERENCES Rooms(id),
    actualCheckIn DATETIME2 NULL,
    actualCheckOut DATETIME2 NULL,
    note NVARCHAR(MAX) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL
);

-- Bảng Reviews
CREATE TABLE Reviews (
    id INT IDENTITY(1,1) PRIMARY KEY,
    bookingId INT NOT NULL FOREIGN KEY REFERENCES Bookings(id),
    userId INT NOT NULL FOREIGN KEY REFERENCES Users(id),
    rating INT NOT NULL,
    comment NVARCHAR(MAX) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

-- Bảng Chatbot_Sessions
CREATE TABLE Chatbot_Sessions (
    id INT IDENTITY(1,1) PRIMARY KEY,
    userId INT NULL FOREIGN KEY REFERENCES Users(id),
    startedAt DATETIME2 NOT NULL,
    endedAt DATETIME2 NULL,
    channel NVARCHAR(20) NOT NULL
);

-- Bảng Chatbot_Messages
CREATE TABLE Chatbot_Messages (
    id INT IDENTITY(1,1) PRIMARY KEY,
    sessionId INT NOT NULL FOREIGN KEY REFERENCES Chatbot_Sessions(id),
    sender NVARCHAR(10) NOT NULL,
    message NVARCHAR(MAX) NOT NULL,
    intent NVARCHAR(50) NULL,
    confidence DECIMAL(3,2) NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

-- Bảng Notifications
CREATE TABLE Notifications (
    id INT IDENTITY(1,1) PRIMARY KEY,
    userId INT NOT NULL FOREIGN KEY REFERENCES Users(id),
    title NVARCHAR(100) NOT NULL,
    message NVARCHAR(255) NOT NULL,
    type NVARCHAR(20) NOT NULL,
    sentAt DATETIME2 NOT NULL,
    isRead BIT NOT NULL DEFAULT 0
);

-- Bảng Promotions
CREATE TABLE Promotions (
    id INT IDENTITY(1,1) PRIMARY KEY,
    code NVARCHAR(30) NOT NULL UNIQUE,
    description NVARCHAR(255) NULL,
    discountType NVARCHAR(10) NOT NULL,
    discountValue DECIMAL(10,2) NOT NULL,
    startDate DATETIME2 NOT NULL,
    endDate DATETIME2 NOT NULL,
    minOrderAmount DECIMAL(10,2) NULL,
    maxDiscount DECIMAL(10,2) NULL,
    isActive BIT NOT NULL DEFAULT 1,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updatedAt DATETIME2 NULL,
    createdBy INT NULL FOREIGN KEY REFERENCES Users(id)
);

-- Bảng Blacklisted_Tokens
CREATE TABLE Blacklisted_Tokens (
    id INT IDENTITY(1,1) PRIMARY KEY,
    userId INT NOT NULL FOREIGN KEY REFERENCES Users(id),
    token NVARCHAR(MAX) NOT NULL,
    createdAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    expiresAt DATETIME2 NOT NULL
);

------------------------------------------------------------
-- ROLES
------------------------------------------------------------
SET IDENTITY_INSERT Roles ON;
INSERT INTO Roles (id,name,description) VALUES
(1,'Admin',N'Quản trị hệ thống'),
(2,'Customer',N'Khách đặt phòng'),
(3,'Staff',N'Nhân viên khách sạn');
SET IDENTITY_INSERT Roles OFF;

------------------------------------------------------------
-- USERS (mật khẩu giả mã hóa/băm placeholder)
------------------------------------------------------------
SET IDENTITY_INSERT Users ON;
INSERT INTO Users (id,email,password,phone,address,avatar,name,date_of_birth,country,roleId,status,isVerified)
VALUES
(1,'admin@gmail.com',123,N'0900000001',N'Hà Nội',NULL,N'Quản Trị Viên', '1990-01-01',N'Vietnam',1,'active',1),
(2,'nv1@gmail.com',123,N'0900000003',N'Hà Nội',NULL,N'Nhân Viên 1','1992-03-02',N'Vietnam',3,'active',1),
(3,'nv2@gmail.com',123,N'0900000004',N'Hồ Chí Minh',NULL,N'Nhân Viên 2','1993-07-15',N'Vietnam',3,'active',1);
SET IDENTITY_INSERT Users OFF;

------------------------------------------------------------
-- HOTELS
------------------------------------------------------------
SET IDENTITY_INSERT Hotels ON;
INSERT INTO Hotels (id,name,address,city,country,phone,email,rating,image)
VALUES
(1,N'HSM Hotel Hanoi',N'12 Phố Huế',N'Hà Nội',N'Vietnam',N'0241111111','hanoi@gmail.com',4.5,Null),
(2,N'Saigon HSM Hotel',N'88 Lê Lợi',N'Hồ Chí Minh',N'Vietnam',N'0282222222','saigon@gmail.com',4.6,NULL),
(3,N'Da Nang HSM Hotel',N'55 Võ Nguyên Giáp',N'Đà Nẵng',N'Vietnam',N'0236323232','danang@gmail.com',4.4,NULL);
SET IDENTITY_INSERT Hotels OFF;

------------------------------------------------------------
-- ROOM TYPES (3 hạng phòng mỗi khách sạn)
------------------------------------------------------------
SET IDENTITY_INSERT Room_Types ON;
INSERT INTO Room_Types (id,hotelId,name,description,basePrice,maxAdults,maxChildren,image)
VALUES
(1,1,N'De Luxe Room - HaNoi',N'Phòng De Luxe tiêu chuẩn',1200000,2,1,NULL),
(2,1,N'De Luxe Sea View - HaNoi',N'Phòng De Luxe nhìn thành phố (HN không có biển)',1350000,2,1,NULL),
(3,1,N'The Wellhall Family Suite - HaNoi',N'Suite gia đình cao cấp',2500000,4,2,NULL),
(4,2,N'De Luxe Room - SaiGon',N'Phòng De Luxe',1300000,2,1,NULL),
(5,2,N'De Luxe Sea View - SaiGon',N'Phòng De Luxe nhìn sông',1500000,2,1,NULL),
(6,2,N'The Wellhall Family Suite - SaiGon',N'Suite gia đình',2700000,4,2,NULL),
(7,3,N'De Luxe Room - DaNang',N'Phòng De Luxe',1250000,2,1,NULL),
(8,3,N'De Luxe Sea View - DaNang',N'Phòng nhìn biển Mỹ Khê',1800000,2,1,NULL),
(9,3,N'The Wellhall Family Suite - DaNang',N'Suite gia đình hướng biển',3000000,4,2,NULL);
SET IDENTITY_INSERT Room_Types OFF;

------------------------------------------------------------
-- AMENITIES (trạng thái: Active / Maintenance)
------------------------------------------------------------
SET IDENTITY_INSERT Amenities ON;
INSERT INTO Amenities (id,name,icon,status,number,description) VALUES
(1,N'Wi-Fi',N'wifi',N'Active',0,N'Internet tốc độ cao'),
(2,N'Điều hòa',N'ac_unit',N'Active',0,N'Điều hòa 2 chiều'),
(3,N'Bồn tắm',N'bath',N'Active',0,N'Bồn tắm tiện nghi'),
(4,N'Máy sấy tóc',N'hair_dryer',N'Active',0,N'Máy sấy tóc'),
(5,N'Bàn làm việc',N'desk',N'Active',0,N'Bàn làm việc'),
(6,N'Minibar',N'minibar',N'Maintenance',0,N'Minibar đang bảo trì'),
(7,N'TV 50"',N'tv',N'Active',0,N'Tivi màn hình phẳng'),
(8,N'Két sắt',N'safe',N'Active',0,N'Két an toàn'),
(9,N'Ấm đun nước',N'kettle',N'Active',0,N'Ấm điện'),
(10,N'Sofa bed',N'sofa',N'Active',0,N'Sofa chuyển đổi giường');
SET IDENTITY_INSERT Amenities OFF;

------------------------------------------------------------
-- ROOMS (mỗi hạng phòng vài phòng với trạng thái khác nhau)
-- Status: Available / Cleaning / Maintenance / Occupied
------------------------------------------------------------
SET IDENTITY_INSERT Rooms ON;
INSERT INTO Rooms (id,hotelId,roomTypeId,roomNumber,floor,status,image,description)
VALUES
-- Hotel 1
(1,1,1,N'HN101',1,'Available',N'/images/r_hn101.jpg',N'De Luxe'),
(2,1,1,N'HN102',1,'Cleaning',N'/images/r_hn102.jpg',N'De Luxe'),
(3,1,2,N'HN201',2,'Available',N'/images/r_hn201.jpg',N'De Luxe View'),
(4,1,2,N'HN202',2,'Occupied',N'/images/r_hn202.jpg',N'De Luxe View'),
(5,1,3,N'HN301',3,'Available',N'/images/r_hn301.jpg',N'Family Suite'),
-- Hotel 2
(6,2,4,N'SG101',1,'Available',N'/images/r_sg101.jpg',N'De Luxe'),
(7,2,5,N'SG201',2,'Maintenance',N'/images/r_sg201.jpg',N'De Luxe View'),
(8,2,5,N'SG202',2,'Available',N'/images/r_sg202.jpg',N'De Luxe View'),
(9,2,6,N'SG301',3,'Occupied',N'/images/r_sg301.jpg',N'Family Suite'),
-- Hotel 3
(10,3,7,N'DN101',1,'Available',N'/images/r_dn101.jpg',N'De Luxe'),
(11,3,8,N'DN201',2,'Cleaning',N'/images/r_dn201.jpg',N'De Luxe Sea View'),
(12,3,9,N'DN301',3,'Available',N'/images/r_dn301.jpg',N'Family Suite'),
-- Hotel 1 - Room_Type 1 (De Luxe Room) (đã có HN101,HN102)
(13,1,1,N'HN103',1,'Available',N'/images/r_hn103.jpg',N'De Luxe'),
(14,1,1,N'HN104',1,'Cleaning',N'/images/r_hn104.jpg',N'De Luxe'),
(15,1,1,N'HN105',1,'Occupied',N'/images/r_hn105.jpg',N'De Luxe'),
(16,1,1,N'HN106',1,'Maintenance',N'/images/r_hn106.jpg',N'De Luxe'),
(17,1,1,N'HN107',1,'Available',N'/images/r_hn107.jpg',N'De Luxe'),
(18,1,1,N'HN108',1,'Cleaning',N'/images/r_hn108.jpg',N'De Luxe'),
(19,1,1,N'HN109',1,'Occupied',N'/images/r_hn109.jpg',N'De Luxe'),
(20,1,1,N'HN110',1,'Maintenance',N'/images/r_hn110.jpg',N'De Luxe'),
(21,1,1,N'HN111',1,'Available',N'/images/r_hn111.jpg',N'De Luxe'),
(22,1,1,N'HN112',1,'Cleaning',N'/images/r_hn112.jpg',N'De Luxe'),
(23,1,1,N'HN113',1,'Occupied',N'/images/r_hn113.jpg',N'De Luxe'),
(24,1,1,N'HN114',1,'Maintenance',N'/images/r_hn114.jpg',N'De Luxe'),
(25,1,1,N'HN115',1,'Available',N'/images/r_hn115.jpg',N'De Luxe'),

-- Hotel 1 - Room_Type 2 (De Luxe Sea View) (đã có HN201,HN202)
(26,1,2,N'HN203',2,'Available',N'/images/r_hn203.jpg',N'De Luxe View'),
(27,1,2,N'HN204',2,'Cleaning',N'/images/r_hn204.jpg',N'De Luxe View'),
(28,1,2,N'HN205',2,'Occupied',N'/images/r_hn205.jpg',N'De Luxe View'),
(29,1,2,N'HN206',2,'Maintenance',N'/images/r_hn206.jpg',N'De Luxe View'),
(30,1,2,N'HN207',2,'Available',N'/images/r_hn207.jpg',N'De Luxe View'),
(31,1,2,N'HN208',2,'Cleaning',N'/images/r_hn208.jpg',N'De Luxe View'),
(32,1,2,N'HN209',2,'Occupied',N'/images/r_hn209.jpg',N'De Luxe View'),
(33,1,2,N'HN210',2,'Maintenance',N'/images/r_hn210.jpg',N'De Luxe View'),
(34,1,2,N'HN211',2,'Available',N'/images/r_hn211.jpg',N'De Luxe View'),
(35,1,2,N'HN212',2,'Cleaning',N'/images/r_hn212.jpg',N'De Luxe View'),
(36,1,2,N'HN213',2,'Occupied',N'/images/r_hn213.jpg',N'De Luxe View'),
(37,1,2,N'HN214',2,'Maintenance',N'/images/r_hn214.jpg',N'De Luxe View'),
(38,1,2,N'HN215',2,'Available',N'/images/r_hn215.jpg',N'De Luxe View'),

-- Hotel 1 - Room_Type 3 (Family Suite) (đã có HN301)
(39,1,3,N'HN302',3,'Available',N'/images/r_hn302.jpg',N'Family Suite'),
(40,1,3,N'HN303',3,'Cleaning',N'/images/r_hn303.jpg',N'Family Suite'),
(41,1,3,N'HN304',3,'Occupied',N'/images/r_hn304.jpg',N'Family Suite'),
(42,1,3,N'HN305',3,'Maintenance',N'/images/r_hn305.jpg',N'Family Suite'),
(43,1,3,N'HN306',3,'Available',N'/images/r_hn306.jpg',N'Family Suite'),
(44,1,3,N'HN307',3,'Cleaning',N'/images/r_hn307.jpg',N'Family Suite'),
(45,1,3,N'HN308',3,'Occupied',N'/images/r_hn308.jpg',N'Family Suite'),
(46,1,3,N'HN309',3,'Maintenance',N'/images/r_hn309.jpg',N'Family Suite'),
(47,1,3,N'HN310',3,'Available',N'/images/r_hn310.jpg',N'Family Suite'),
(48,1,3,N'HN311',3,'Cleaning',N'/images/r_hn311.jpg',N'Family Suite'),
(49,1,3,N'HN312',3,'Occupied',N'/images/r_hn312.jpg',N'Family Suite'),
(50,1,3,N'HN313',3,'Maintenance',N'/images/r_hn313.jpg',N'Family Suite'),
(51,1,3,N'HN314',3,'Available',N'/images/r_hn314.jpg',N'Family Suite'),
(52,1,3,N'HN315',3,'Cleaning',N'/images/r_hn315.jpg',N'Family Suite'),

-- Hotel 2 - Room_Type 4 (De Luxe Room) (đã có SG101)
(53,2,4,N'SG102',1,'Available',N'/images/r_sg102.jpg',N'De Luxe'),
(54,2,4,N'SG103',1,'Cleaning',N'/images/r_sg103.jpg',N'De Luxe'),
(55,2,4,N'SG104',1,'Occupied',N'/images/r_sg104.jpg',N'De Luxe'),
(56,2,4,N'SG105',1,'Maintenance',N'/images/r_sg105.jpg',N'De Luxe'),
(57,2,4,N'SG106',1,'Available',N'/images/r_sg106.jpg',N'De Luxe'),
(58,2,4,N'SG107',1,'Cleaning',N'/images/r_sg107.jpg',N'De Luxe'),
(59,2,4,N'SG108',1,'Occupied',N'/images/r_sg108.jpg',N'De Luxe'),
(60,2,4,N'SG109',1,'Maintenance',N'/images/r_sg109.jpg',N'De Luxe'),
(61,2,4,N'SG110',1,'Available',N'/images/r_sg110.jpg',N'De Luxe'),
(62,2,4,N'SG111',1,'Cleaning',N'/images/r_sg111.jpg',N'De Luxe'),
(63,2,4,N'SG112',1,'Occupied',N'/images/r_sg112.jpg',N'De Luxe'),
(64,2,4,N'SG113',1,'Maintenance',N'/images/r_sg113.jpg',N'De Luxe'),
(65,2,4,N'SG114',1,'Available',N'/images/r_sg114.jpg',N'De Luxe'),
(66,2,4,N'SG115',1,'Cleaning',N'/images/r_sg115.jpg',N'De Luxe'),

-- Hotel 2 - Room_Type 5 (De Luxe Sea View) (đã có SG201, SG202)
(67,2,5,N'SG203',2,'Available',N'/images/r_sg203.jpg',N'De Luxe View'),
(68,2,5,N'SG204',2,'Cleaning',N'/images/r_sg204.jpg',N'De Luxe View'),
(69,2,5,N'SG205',2,'Occupied',N'/images/r_sg205.jpg',N'De Luxe View'),
(70,2,5,N'SG206',2,'Maintenance',N'/images/r_sg206.jpg',N'De Luxe View'),
(71,2,5,N'SG207',2,'Available',N'/images/r_sg207.jpg',N'De Luxe View'),
(72,2,5,N'SG208',2,'Cleaning',N'/images/r_sg208.jpg',N'De Luxe View'),
(73,2,5,N'SG209',2,'Occupied',N'/images/r_sg209.jpg',N'De Luxe View'),
(74,2,5,N'SG210',2,'Maintenance',N'/images/r_sg210.jpg',N'De Luxe View'),
(75,2,5,N'SG211',2,'Available',N'/images/r_sg211.jpg',N'De Luxe View'),
(76,2,5,N'SG212',2,'Cleaning',N'/images/r_sg212.jpg',N'De Luxe View'),
(77,2,5,N'SG213',2,'Occupied',N'/images/r_sg213.jpg',N'De Luxe View'),
(78,2,5,N'SG214',2,'Maintenance',N'/images/r_sg214.jpg',N'De Luxe View'),
(79,2,5,N'SG215',2,'Available',N'/images/r_sg215.jpg',N'De Luxe View'),

-- Hotel 2 - Room_Type 6 (Family Suite) (đã có SG301)
(80,2,6,N'SG302',3,'Available',N'/images/r_sg302.jpg',N'Family Suite'),
(81,2,6,N'SG303',3,'Cleaning',N'/images/r_sg303.jpg',N'Family Suite'),
(82,2,6,N'SG304',3,'Occupied',N'/images/r_sg304.jpg',N'Family Suite'),
(83,2,6,N'SG305',3,'Maintenance',N'/images/r_sg305.jpg',N'Family Suite'),
(84,2,6,N'SG306',3,'Available',N'/images/r_sg306.jpg',N'Family Suite'),
(85,2,6,N'SG307',3,'Cleaning',N'/images/r_sg307.jpg',N'Family Suite'),
(86,2,6,N'SG308',3,'Occupied',N'/images/r_sg308.jpg',N'Family Suite'),
(87,2,6,N'SG309',3,'Maintenance',N'/images/r_sg309.jpg',N'Family Suite'),
(88,2,6,N'SG310',3,'Available',N'/images/r_sg310.jpg',N'Family Suite'),
(89,2,6,N'SG311',3,'Cleaning',N'/images/r_sg311.jpg',N'Family Suite'),
(90,2,6,N'SG312',3,'Occupied',N'/images/r_sg312.jpg',N'Family Suite'),
(91,2,6,N'SG313',3,'Maintenance',N'/images/r_sg313.jpg',N'Family Suite'),
(92,2,6,N'SG314',3,'Available',N'/images/r_sg314.jpg',N'Family Suite'),
(93,2,6,N'SG315',3,'Cleaning',N'/images/r_sg315.jpg',N'Family Suite'),

-- Hotel 3 - Room_Type 7 (De Luxe Room) (đã có DN101)
(94,3,7,N'DN102',1,'Available',N'/images/r_dn102.jpg',N'De Luxe'),
(95,3,7,N'DN103',1,'Cleaning',N'/images/r_dn103.jpg',N'De Luxe'),
(96,3,7,N'DN104',1,'Occupied',N'/images/r_dn104.jpg',N'De Luxe'),
(97,3,7,N'DN105',1,'Maintenance',N'/images/r_dn105.jpg',N'De Luxe'),
(98,3,7,N'DN106',1,'Available',N'/images/r_dn106.jpg',N'De Luxe'),
(99,3,7,N'DN107',1,'Cleaning',N'/images/r_dn107.jpg',N'De Luxe'),
(100,3,7,N'DN108',1,'Occupied',N'/images/r_dn108.jpg',N'De Luxe'),
(101,3,7,N'DN109',1,'Maintenance',N'/images/r_dn109.jpg',N'De Luxe'),
(102,3,7,N'DN110',1,'Available',N'/images/r_dn110.jpg',N'De Luxe'),
(103,3,7,N'DN111',1,'Cleaning',N'/images/r_dn111.jpg',N'De Luxe'),
(104,3,7,N'DN112',1,'Occupied',N'/images/r_dn112.jpg',N'De Luxe'),
(105,3,7,N'DN113',1,'Maintenance',N'/images/r_dn113.jpg',N'De Luxe'),
(106,3,7,N'DN114',1,'Available',N'/images/r_dn114.jpg',N'De Luxe'),
(107,3,7,N'DN115',1,'Cleaning',N'/images/r_dn115.jpg',N'De Luxe'),

-- Hotel 3 - Room_Type 8 (De Luxe Sea View) (đã có DN201)
(108,3,8,N'DN202',2,'Available',N'/images/r_dn202.jpg',N'De Luxe Sea View'),
(109,3,8,N'DN203',2,'Cleaning',N'/images/r_dn203.jpg',N'De Luxe Sea View'),
(110,3,8,N'DN204',2,'Occupied',N'/images/r_dn204.jpg',N'De Luxe Sea View'),
(111,3,8,N'DN205',2,'Maintenance',N'/images/r_dn205.jpg',N'De Luxe Sea View'),
(112,3,8,N'DN206',2,'Available',N'/images/r_dn206.jpg',N'De Luxe Sea View'),
(113,3,8,N'DN207',2,'Cleaning',N'/images/r_dn207.jpg',N'De Luxe Sea View'),
(114,3,8,N'DN208',2,'Occupied',N'/images/r_dn208.jpg',N'De Luxe Sea View'),
(115,3,8,N'DN209',2,'Maintenance',N'/images/r_dn209.jpg',N'De Luxe Sea View'),
(116,3,8,N'DN210',2,'Available',N'/images/r_dn210.jpg',N'De Luxe Sea View'),
(117,3,8,N'DN211',2,'Cleaning',N'/images/r_dn211.jpg',N'De Luxe Sea View'),
(118,3,8,N'DN212',2,'Occupied',N'/images/r_dn212.jpg',N'De Luxe Sea View'),
(119,3,8,N'DN213',2,'Maintenance',N'/images/r_dn213.jpg',N'De Luxe Sea View'),
(120,3,8,N'DN214',2,'Available',N'/images/r_dn214.jpg',N'De Luxe Sea View'),
(121,3,8,N'DN215',2,'Cleaning',N'/images/r_dn215.jpg',N'De Luxe Sea View'),

-- Hotel 3 - Room_Type 9 (Family Suite) (đã có DN301)
(122,3,9,N'DN302',3,'Available',N'/images/r_dn302.jpg',N'Family Suite'),
(123,3,9,N'DN303',3,'Cleaning',N'/images/r_dn303.jpg',N'Family Suite'),
(124,3,9,N'DN304',3,'Occupied',N'/images/r_dn304.jpg',N'Family Suite'),
(125,3,9,N'DN305',3,'Maintenance',N'/images/r_dn305.jpg',N'Family Suite'),
(126,3,9,N'DN306',3,'Available',N'/images/r_dn306.jpg',N'Family Suite'),
(127,3,9,N'DN307',3,'Cleaning',N'/images/r_dn307.jpg',N'Family Suite'),
(128,3,9,N'DN308',3,'Occupied',N'/images/r_dn308.jpg',N'Family Suite'),
(129,3,9,N'DN309',3,'Maintenance',N'/images/r_dn309.jpg',N'Family Suite'),
(130,3,9,N'DN310',3,'Available',N'/images/r_dn310.jpg',N'Family Suite'),
(131,3,9,N'DN311',3,'Cleaning',N'/images/r_dn311.jpg',N'Family Suite'),
(132,3,9,N'DN312',3,'Occupied',N'/images/r_dn312.jpg',N'Family Suite'),
(133,3,9,N'DN313',3,'Maintenance',N'/images/r_dn313.jpg',N'Family Suite'),
(134,3,9,N'DN314',3,'Available',N'/images/r_dn314.jpg',N'Family Suite'),
(135,3,9,N'DN315',3,'Cleaning',N'/images/r_dn315.jpg',N'Family Suite');
SET IDENTITY_INSERT Rooms OFF;

------------------------------------------------------------
-- SERVICES
------------------------------------------------------------
SET IDENTITY_INSERT Services ON;
INSERT INTO Services (id,name,description,price,icon,HotelId,status,updatedAt) VALUES
(1,N'Spa',N'Dịch vụ spa thư giãn',500000,N'spa',1,'Active',GETDATE()),
(2,N'Giặt ủi',N'Dịch vụ giặt ủi',80000,N'laundry',1,'Active',GETDATE()),
(3,N'Đưa đón sân bay',N'Dịch vụ shuttle sân bay',300000,N'airport_shuttle',1,'Active',GETDATE()),
(4,N'Ăn sáng buffet',N'Bữa sáng tự chọn',200000,N'breakfast',1,'Active',GETDATE()),
(5,N'Phòng Gym',N'Phòng tập thể hình',0,N'gym',1,'Active',GETDATE()),

(6,N'Spa',N'Dịch vụ spa thư giãn',600000,N'spa',2,'Active',GETDATE()),
(7,N'Giặt ủi',N'Dịch vụ giặt ủi',90000,N'laundry',2,'Active',GETDATE()),
(8,N'Đưa đón sân bay',N'Dịch vụ shuttle sân bay',350000,N'airport_shuttle',2,'Active',GETDATE()),
(9,N'Ăn sáng buffet',N'Bữa sáng tự chọn',220000,N'breakfast',2,'Active',GETDATE()),
(10,N'Phòng Gym',N'Phòng tập thể hình',0,N'gym',2,'Active',GETDATE()),

(11,N'Spa',N'Dịch vụ spa thư giãn',550000,N'spa',3,'Active',GETDATE()),
(12,N'Giặt ủi',N'Dịch vụ giặt ủi',85000,N'laundry',3,'Active',GETDATE()),
(13,N'Đưa đón sân bay',N'Dịch vụ shuttle sân bay',320000,N'airport_shuttle',3,'Active',GETDATE()),
(14,N'Ăn sáng buffet',N'Bữa sáng tự chọn',210000,N'breakfast',3,'Active',GETDATE()),
(15,N'Phòng Gym',N'Phòng tập thể hình',0,N'gym',3,'Active',GETDATE());
SET IDENTITY_INSERT Services OFF;

------------------------------------------------------------
-- ROOM_AMENITIES 
-- isIncluded = 1: có trong hạng phòng
INSERT INTO Room_Amenities (roomTypeId,amenityId,isIncluded) VALUES
(1,1,1),(1,2,1),(1,7,1),(1,9,1),
(2,1,1),(2,2,1),(2,3,1),(2,7,1),(2,8,1),
(3,1,1),(3,2,1),(3,3,1),(3,5,11);
