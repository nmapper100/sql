import sqlite3

# Create database
conn = sqlite3.connect(":memory:")
cursor = conn.cursor()

# Create users table
cursor.execute("CREATE TABLE users (username TEXT, password TEXT)")

# Insert sample user
cursor.execute("INSERT INTO users VALUES ('admin', 'admin123')")
conn.commit()

# Take user input
username = input("Enter username: ")
password = input("Enter password: ")

# VULNERABLE CODE
query = f"SELECT * FROM users WHERE username='{username}' AND password='{password}'"

print("Generated SQL:", query)

cursor.execute(query)

# SECURE SOLUTION (Parameterized Query)
# Comment out the vulnerable code above and uncomment below

# query = "SELECT * FROM users WHERE username=? AND password=?"
# cursor.execute(query, (username, password))

# Check login
result = cursor.fetchone()

if result:
    print("Login Successful!")
else:
    print("Login Failed!")

conn.close()
