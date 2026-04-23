import 'package:flutter/material.dart';
// 1. ต้อง import login.dart เพื่อให้เรียกใช้ Class LoginPage ได้
import 'login.dart';

class HomePage extends StatelessWidget {
  final String name; // ตัวแปรรับชื่อจากหน้า Login

  const HomePage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "FitNest Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          // ปุ่มรูป Logout ที่มุมขวาบน
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text("ยินดีต้อนรับคุณ", style: TextStyle(fontSize: 18)),
            Text(
              name, // แสดงชื่อที่รับมา
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => _showLogoutDialog(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                "ออกจากระบบ",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันแสดงหน้าต่างยืนยันการ Logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // ป้องกันการกดปิดนอกกรอบ
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("ยืนยัน"),
          content: const Text("คุณต้องการออกจากระบบใช่หรือไม่?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // ปิดแค่ Popup
              child: const Text("ยกเลิก"),
            ),
            TextButton(
              onPressed: () {
                // --- โค้ด Logout ที่คุณต้องการ ---
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false, // ล้างประวัติหน้าเก่าทั้งหมด
                );
              },
              child: const Text("ตกลง", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
