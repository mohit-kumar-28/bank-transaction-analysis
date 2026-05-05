-- Create database
CREATE DATABASE IF NOT EXISTS bank_analysis;
USE bank_analysis;

-- Create transactions table
CREATE TABLE transactions (
    TransactionID VARCHAR(20),
    AccountID VARCHAR(20),
    TransactionAmount DECIMAL(10,2),
    TransactionDate VARCHAR(50),
    TransactionType VARCHAR(10),
    Location VARCHAR(50),
    DeviceID VARCHAR(20),
    IP_Address VARCHAR(50),
    MerchantID VARCHAR(20),
    Channel VARCHAR(20),
    CustomerAge INT,
    CustomerOccupation VARCHAR(50),
    TransactionDuration INT,
    LoginAttempts INT,
    AccountBalance DECIMAL(12,2),
    PreviousTransactionDate VARCHAR(50)
);