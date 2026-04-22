-- 1. Bảng Ví khách hàng
CREATE TABLE WALLETS (
    -- 1. PRIMARY KEY: Định danh duy nhất cho mỗi cái ví
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    
    -- 2. UNIQUE: Đảm bảo mỗi khách hàng chỉ có duy nhất 1 ví
    CustomerID INT NOT NULL UNIQUE,
    
    -- 3. CHECK: Chặn đứng rủi ro số dư bị âm (Rủi ro 1)
    -- 4. DEFAULT: Khi mới tạo ví, số dư mặc định là 0
    Balance DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (Balance >= 0),
    
    Currency VARCHAR(10) DEFAULT 'VND'
);

-- 2. Bảng Lịch sử giao dịch
CREATE TABLE TRANSACTIONS (
    -- PRIMARY KEY cho mỗi giao dịch
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    
    -- 5. FOREIGN KEY: Đảm bảo giao dịch phải thuộc về một ví đang tồn tại (Rủi ro 3)
    WalletID INT NOT NULL,
    
    -- 6. NOT NULL: Bắt buộc phải có loại giao dịch và số tiền
    TransactionType VARCHAR(20) NOT NULL, -- Ví dụ: 'NAP', 'RUT', 'THANHTOAN'
    
    -- CHECK: Số tiền giao dịch phải luôn là số dương
    Amount DECIMAL(18, 2) NOT NULL CHECK (Amount > 0),
    
    -- DEFAULT: Tự động ghi lại thời điểm giao dịch
    TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    Status VARCHAR(20) DEFAULT 'PENDING',
    
    CONSTRAINT FK_Transaction_Wallet 
    FOREIGN KEY (WalletID) REFERENCES WALLETS(WalletID)
);