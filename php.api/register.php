<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

$conn = new mysqli("localhost", "root", "", "fitnest_tracking");

if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Connection failed"]));
}

// รับค่าจาก POST
$fName = $_POST['firstName'] ?? '';
$lName = $_POST['lastName'] ?? '';
$phone = $_POST['phone'] ?? '';
$user  = $_POST['username'] ?? '';
$pass  = $_POST['password'] ?? '';

if (empty($fName) || empty($user) || empty($pass)) {
    echo json_encode(["status" => "error", "message" => "กรุณากรอกข้อมูลสำคัญให้ครบ"]);
    exit;
}

// เช็ค Username ซ้ำ
$sql_check = "SELECT username FROM customers WHERE username = '$user'";
$res_check = $conn->query($sql_check);

if ($res_check->num_rows > 0) {
    echo json_encode(["status" => "error", "message" => "Username นี้ถูกใช้ไปแล้ว"]);
} else {
    // บันทึกลงตาราง customers
    $sql = "INSERT INTO customers (firstName, lastName, phone, username, password) 
            VALUES ('$fName', '$lName', '$phone', '$user', '$pass')";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["status" => "success", "message" => "สมัครสมาชิกเรียบร้อย"]);
    } else {
        echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
    }
}

$conn->close();
?>