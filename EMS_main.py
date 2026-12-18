
import tkinter as tk
from tkinter import ttk, messagebox
import mysql.connector


# ---------------- DATABASE CONNECTION ----------------

def connect_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Ruchi@12345",
        database="EmployeeDB"
    )


# ---------------- MAIN WINDOW ----------------

root = tk.Tk()
root.title("Employee Management System")
root.geometry("1150x700")
root.configure(bg="#eef2f7")
root.resizable(True, True)


# ---------------- TITLE ----------------

title = tk.Label(
    root,
    text="EMPLOYEE MANAGEMENT SYSTEM",
    font=("Arial", 22, "bold"),
    bg="#243b55",
    fg="white",
    pady=15
)
title.pack(fill=tk.X)


# ---------------- INPUT FRAME ----------------

form_frame = tk.LabelFrame(
    root,
    text="Employee Details",
    font=("Arial", 13, "bold"),
    bg="#eef2f7",
    padx=15,
    pady=15
)
form_frame.pack(fill=tk.X, padx=20, pady=15)


# Input fields
labels = [
    "Employee ID",
    "Employee Name",
    "Age",
    "Email",
    "Mobile Number",
    "Department",
    "Position",
    "Salary"
]

entries = {}

for i, label in enumerate(labels):
    row = i // 4
    col = (i % 4) * 2

    tk.Label(
        form_frame,
        text=label,
        font=("Arial", 10, "bold"),
        bg="#eef2f7"
    ).grid(row=row, column=col, padx=8, pady=10, sticky="w")

    entry = tk.Entry(
        form_frame,
        font=("Arial", 10),
        width=22
    )
    entry.grid(row=row, column=col + 1, padx=8, pady=10)

    entries[label] = entry


# ---------------- CLEAR FUNCTION ----------------

def clear_fields():
    for entry in entries.values():
        entry.delete(0, tk.END)


# ---------------- ADD EMPLOYEE ----------------

def add_employee():
    try:
        name = entries["Employee Name"].get().strip()
        age = entries["Age"].get().strip()
        email = entries["Email"].get().strip()
        mobile = entries["Mobile Number"].get().strip()
        department = entries["Department"].get().strip()
        position = entries["Position"].get().strip()
        salary = entries["Salary"].get().strip()

        if not all([name, age, email, mobile, department, position, salary]):
            messagebox.showwarning("Warning", "Please fill all employee details.")
            return

        age = int(age)
        salary = float(salary)

        if age <= 0 or salary < 0:
            messagebox.showwarning("Invalid Input", "Enter valid age and salary.")
            return

        if not mobile.isdigit():
            messagebox.showwarning("Invalid Input", "Mobile number must contain digits only.")
            return

        db = connect_db()
        cursor = db.cursor()

        query = """
            INSERT INTO Employee
            (Emp_name, Emp_age, EMP_email, Emp_mob_no,
             department, position, salary)
            VALUES (%s, %s, %s, %s, %s, %s, %s)
        """

        values = (
            name, age, email, mobile,
            department, position, salary
        )

        cursor.execute(query, values)
        db.commit()

        messagebox.showinfo("Success", "Employee added successfully!")

        cursor.close()
        db.close()

        clear_fields()
        display_employees()

    except mysql.connector.Error as e:
        messagebox.showerror("Database Error", str(e))

    except ValueError:
        messagebox.showerror("Input Error", "Age and salary must be numeric.")


# ---------------- REMOVE EMPLOYEE ----------------

def remove_employee():
    emp_id = entries["Employee ID"].get().strip()

    if not emp_id:
        messagebox.showwarning("Warning", "Enter Employee ID.")
        return

    if not emp_id.isdigit():
        messagebox.showwarning("Invalid Input", "Employee ID must be numeric.")
        return

    confirm = messagebox.askyesno(
        "Confirm Delete",
        "Are you sure you want to delete this employee?"
    )

    if not confirm:
        return

    try:
        db = connect_db()
        cursor = db.cursor()

        cursor.execute(
            "DELETE FROM Employee WHERE Emp_id = %s",
            (int(emp_id),)
        )

        if cursor.rowcount == 0:
            messagebox.showwarning("Not Found", "Employee ID not found.")
        else:
            db.commit()
            messagebox.showinfo("Success", "Employee removed successfully!")

        cursor.close()
        db.close()

        clear_fields()
        display_employees()

    except mysql.connector.Error as e:
        messagebox.showerror("Database Error", str(e))


# ---------------- PROMOTE EMPLOYEE ----------------

def promote_employee():
    emp_id = entries["Employee ID"].get().strip()
    position = entries["Position"].get().strip()
    salary = entries["Salary"].get().strip()

    if not emp_id or not position or not salary:
        messagebox.showwarning(
            "Warning",
            "Enter Employee ID, new Position and new Salary."
        )
        return

    if not emp_id.isdigit():
        messagebox.showwarning("Invalid Input", "Employee ID must be numeric.")
        return

    try:
        salary = float(salary)

        if salary < 0:
            messagebox.showwarning("Invalid Input", "Salary cannot be negative.")
            return

        db = connect_db()
        cursor = db.cursor()

        query = """
            UPDATE Employee
            SET position = %s, salary = %s
            WHERE Emp_id = %s
        """

        cursor.execute(query, (position, salary, int(emp_id)))

        if cursor.rowcount == 0:
            messagebox.showwarning(
                "Not Found",
                "Employee ID not found or no changes were made."
            )
        else:
            db.commit()
            messagebox.showinfo(
                "Success",
                "Employee promoted successfully!"
            )

        cursor.close()
        db.close()

        clear_fields()
        display_employees()

    except ValueError:
        messagebox.showerror("Input Error", "Salary must be numeric.")

    except mysql.connector.Error as e:
        messagebox.showerror("Database Error", str(e))


# ---------------- DISPLAY EMPLOYEES ----------------

def display_employees():
    for item in employee_table.get_children():
        employee_table.delete(item)

    try:
        db = connect_db()
        cursor = db.cursor()

        cursor.execute("SELECT * FROM Employee ORDER BY Emp_id")

        records = cursor.fetchall()

        for record in records:
            employee_table.insert("", tk.END, values=record)

        cursor.close()
        db.close()

    except mysql.connector.Error as e:
        messagebox.showerror("Database Error", str(e))


# ---------------- SELECT EMPLOYEE ----------------

def select_employee(event):
    selected = employee_table.focus()

    if not selected:
        return

    values = employee_table.item(selected, "values")

    clear_fields()

    for label, value in zip(labels, values):
        entries[label].insert(0, value)


# ---------------- BUTTON FRAME ----------------

button_frame = tk.Frame(root, bg="#eef2f7")
button_frame.pack(pady=10)


def create_button(text, command, color):
    return tk.Button(
        button_frame,
        text=text,
        command=command,
        font=("Arial", 11, "bold"),
        bg=color,
        fg="white",
        width=17,
        pady=8,
        cursor="hand2"
    )


create_button("Add Employee", add_employee, "#198754").grid(
    row=0, column=0, padx=8
)

create_button("Remove Employee", remove_employee, "#dc3545").grid(
    row=0, column=1, padx=8
)

create_button("Promote Employee", promote_employee, "#0d6efd").grid(
    row=0, column=2, padx=8
)

create_button("Display Employees", display_employees, "#6f42c1").grid(
    row=0, column=3, padx=8
)

create_button("Clear Fields", clear_fields, "#6c757d").grid(
    row=0, column=4, padx=8
)


# ---------------- EMPLOYEE TABLE ----------------

table_frame = tk.LabelFrame(
    root,
    text="Employee Records",
    font=("Arial", 13, "bold"),
    bg="#eef2f7",
    padx=10,
    pady=10
)
table_frame.pack(fill=tk.BOTH, expand=True, padx=20, pady=15)


columns = (
    "Emp_id",
    "Emp_name",
    "Emp_age",
    "EMP_email",
    "Emp_mob_no",
    "department",
    "position",
    "salary"
)

employee_table = ttk.Treeview(
    table_frame,
    columns=columns,
    show="headings"
)

headings = [
    "ID",
    "Name",
    "Age",
    "Email",
    "Mobile",
    "Department",
    "Position",
    "Salary"
]

widths = [50, 130, 50, 190, 100, 120, 170, 90]

for col, heading, width in zip(columns, headings, widths):
    employee_table.heading(col, text=heading)
    employee_table.column(col, width=width, anchor="center")


# Scrollbars

scroll_y = ttk.Scrollbar(
    table_frame,
    orient=tk.VERTICAL,
    command=employee_table.yview
)

scroll_x = ttk.Scrollbar(
    table_frame,
    orient=tk.HORIZONTAL,
    command=employee_table.xview
)

employee_table.configure(
    yscrollcommand=scroll_y.set,
    xscrollcommand=scroll_x.set
)

scroll_y.pack(side=tk.RIGHT, fill=tk.Y)
scroll_x.pack(side=tk.BOTTOM, fill=tk.X)

employee_table.pack(fill=tk.BOTH, expand=True)

employee_table.bind(
    "<ButtonRelease-1>",
    select_employee
)


# ---------------- START APPLICATION ----------------

display_employees()

root.mainloop()
