<?php
include '../includes/db.php';

if(isset($_POST['submit'])){
    $name = $_POST['student_name'];
    $reg = $_POST['register_no'];
    $dept = $_POST['department'];

    mysqli_query($conn,"INSERT INTO students(student_name,register_no,department)
    VALUES('$name','$reg','$dept')");

    echo "Student Added Successfully";
}
?>

<form method="POST">
<input type="text" name="student_name" placeholder="Student Name">
<input type="text" name="register_no" placeholder="Register Number">
<input type="text" name="department" placeholder="Department">
<button type="submit" name="submit">Add Student</button>
</form>
