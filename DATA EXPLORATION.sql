USE your_financial_system_exploration;

SHOW TABLES FROM your_financial_system_exploration;

-- Εμφάνισε όλες τις στήλες και τις πρώτες 10 εγγραφές του dataset.
SELECT * FROM data LIMIT 10;

/* Εμφάνισε μόνο τις στήλες:
- transaction_id
- user_id
- transaction_type
- category
- amount
*/

SELECT transaction_id AS Transaction, user_id AS User, transaction_type AS Type, category AS Category, amount AS Amount FROM data;

-- Βρες όλους τους διαφορετικούς τύπους συναλλαγών που υπάρχουν στο dataset.
SELECT DISTINCT transaction_type FROM data;

/*Εμφάνισε όλες τις συναλλαγές που έχουν transaction_type = 'Expense'.

Εμφάνισε τα transaction_id, user_id, category και amount.
*/

SELECT transaction_id, user_id, category, amount FROM data 
WHERE transaction_type = 'Expense'

-- Εμφάνισε τις 20 πρώτες εγγραφές ταξινομημένες με βάση το transaction_id σε φθίνουσα σειρά.
SELECT * FROM data 
ORDER BY transaction_id  desc
LIMIT 20;

-- Εμφάνισε όλες τις συναλλαγές του χρήστη U039 που είναι έξοδα.
SELECT * FROM data 
WHERE user_id= 'U039' AND transaction_type = 'Expense'

/*
Βρες πόσες συναλλαγές έχουν:
- NULL date.
- NULL category.
- NULL amount.
- NULL payment_mode.
- NULL location.
Θέλω να παρουσιάσεις τα αποτελέσματα ξεχωριστά.
*/

SELECT COUNT(*)
FROM data 
WHERE date IS NULL;

SELECT COUNT(*)
FROM data 
WHERE category IS NULL;

SELECT COUNT(*)
FROM data 
WHERE amount IS NULL;

SELECT COUNT(*)
FROM data 
WHERE payment_mode IS NULL;

SELECT COUNT(*)
FROM data 
WHERE location IS NULL;

-- Βρες όλες τις συναλλαγές των οποίων το notes περιέχει τη λέξη Salary.
-- Εμφάνισε transaction_id, user_id, category και notes.

SELECT transaction_id, user_id, category, notes
WHERE notes LIKE %Salary%

/*
Υπολόγισε:
- Το συνολικό πλήθος συναλλαγών.
- Το πλήθος διαφορετικών χρηστών.
- Το πλήθος διαφορετικών transaction IDs.
Σύγκρινε τα αποτελέσματα και σκέψου τι μας αποκαλύπτουν
*/

SELECT COUNT(*) 
FROM data; 

SELECT COUNT(DISTINCT user_id)
FROM data

SELECT COUNT(DISTINCT transaction_id)
FROM data;

/*
Υπολόγισε πόσες συναλλαγές αντιστοιχούν σε κάθε κατηγορία.
Ταξινόμησε τα αποτελέσματα από τη μεγαλύτερη προς τη μικρότερη συχνότητα.
*/
SELECT COUNT(*), category
FROM data
GROUP BY category
ORDER BY COUNT(*) DESC

/*
Υπολόγισε πόσες συναλλαγές πραγματοποιήθηκαν με κάθε τρόπο πληρωμής (payment_mode).
Συμπερίλαβε και τις εγγραφές με NULL.
*/
SELECT COUNT(*), payment_mode
FROM data
GROUP BY payment_mode

/*
Βρες πόσες συναλλαγές έχει πραγματοποιήσει κάθε χρήστης.
Εμφάνισε μόνο τους χρήστες που έχουν περισσότερες από 100 συναλλαγές.
*/
SELECT COUNT(*), user_id
FROM data
GROUP BY user_id
HAVING COUNT(*) > 100;
