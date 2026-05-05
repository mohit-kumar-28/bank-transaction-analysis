-- Total number of transactions
SELECT COUNT(*) AS total_transactions FROM transactions;

-- Total transaction value
SELECT SUM(TransactionAmount) AS total_value FROM transactions;

-- Transaction type distribution
SELECT TransactionType, COUNT(*) AS count
FROM transactions
GROUP BY TransactionType;

-- Channel usage analysis
SELECT Channel, COUNT(*) AS usage_count
FROM transactions
GROUP BY Channel
ORDER BY usage_count DESC;

-- Top 10 high-value customers
SELECT AccountID, SUM(TransactionAmount) AS total_spent
FROM transactions
GROUP BY AccountID
ORDER BY total_spent DESC
LIMIT 10;

-- Age-wise transaction distribution
SELECT CustomerAge, COUNT(*) AS transactions
FROM transactions
GROUP BY CustomerAge
ORDER BY CustomerAge;

-- Location-based analysis
SELECT Location, COUNT(*) AS total_transactions
FROM transactions
GROUP BY Location
ORDER BY total_transactions DESC;

-- High transaction amounts (potential risk)
SELECT *
FROM transactions
WHERE TransactionAmount > 20000;

-- Suspicious activity (fraud detection logic)
SELECT *
FROM transactions
WHERE LoginAttempts > 3 AND TransactionAmount > 10000;

-- Average account balance per user
SELECT AccountID, AVG(AccountBalance) AS avg_balance
FROM transactions
GROUP BY AccountID
ORDER BY avg_balance DESC;

-- Monthly trend (if date cleaned later)
-- SELECT MONTH(STR_TO_DATE(TransactionDate, '%m/%d/%Y')) AS month,
--        SUM(TransactionAmount)
-- FROM transactions
-- GROUP BY month;