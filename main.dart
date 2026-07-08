import 'package:flutter/material.dart';

void main() {
  runApp(const CreatorApp());
}

class CreatorApp extends StatelessWidget {
  const CreatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ข้อมูลผู้จัดทำ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CreatorInfoScreen(),
    );
  }
}

class CreatorInfoScreen extends StatelessWidget {
  const CreatorInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // แถบด้านบน (AppBar)
      appBar: AppBar(
        title: const Text('ข้อมูลผู้จัดทำ'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // ปรับขนาด Card ให้พอดีกับเนื้อหา
                children: [
                  // รูปโปรไฟล์จำลอง (Avatar)
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ข้อความ Hello World ตามโจทย์
                  const Text(
                    '👋 Hello World!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Divider(), // เส้นคั่นข้อความ
                  const SizedBox(height: 15),

                  // ส่วนแสดงข้อมูลผู้จัดทำ
                  _buildInfoRow(Icons.badge, 'ชื่อ-นามสกุล:', 'ธีรภัทร มากพงษ์'),
                  _buildInfoRow(Icons.numbers, 'รหัสนักศึกษา:', '6714421015'),
                  _buildInfoRow(Icons.school, 'สาขาวิชา:', 'เทคโนโลยีสารสนเทศ'),
                  _buildInfoRow(Icons.email, 'อีเมล:', '6714421015@rbru.ac.th'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างแถวข้อมูล (Reusable Widget)
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 24),
          const SizedBox(width: 15),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
