import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyResumeApp());
}

class MyResumeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Resume',
      home: ResumePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF0F5), // พื้นหลังชมพูอ่อน
      appBar: AppBar(
        title: Text(
          'Resume',
          style: GoogleFonts.mitr(
            fontSize: 22.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFF48FB1), // ชมพูหวาน
        elevation: 4.0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              children: [
                SizedBox(height: 10.0),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFF8BBD0), // ชมพู
                        Color(0xFFCE93D8), // ม่วงอ่อน
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pinkAccent.withOpacity(0.3),
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 65.0,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 60.0,
                      backgroundImage: AssetImage('assets/bibi.jpg'),
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                Container(
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE4EC),
                    borderRadius: BorderRadius.circular(24.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.1),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionText("ชื่อ: แพรวา มากเรืองศรี"),
                      sectionText("ภูมิลำเนา: จังหวัดพิจิตร"),
                      SizedBox(height: 12),
                      sectionTitle("งานอดิเรก:"),
                      sectionBody("อ่านนิยาย, ดูการ์ตูน, เล่นเกม"),
                      SizedBox(height: 12),
                      sectionTitle("ประวัติการศึกษา:"),
                      sectionBodyA("- ประถม: ร.ร.วังก้านเหลือง (2559)"),
                      sectionBodyA("- มัธยมต้น: ร.ร.วังก้านเหลือง (2562)"),
                      sectionBodyA("- มัธยมปลาย: ร.ร.ดงขุยวิทยาคม (2565)"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Container(
      margin: EdgeInsets.only(bottom: 4),
      child: Text(
        title,
        style: GoogleFonts.mitr(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 255, 66, 129),
        ),
      ),
    );
  }

  Widget sectionText(String content) {
    return Container(
      margin: EdgeInsets.only(bottom: 6),
      child: Text(
        content,
        style: GoogleFonts.mitr(
          fontSize: 15.5,
          color: const Color.fromARGB(255, 255, 66, 129),
        ),
      ),
    );
  }

  Widget sectionBody(String content) {
    return Container(
      child: Text(
        content,
        style: GoogleFonts.mitr(
          fontSize: 15.0,
          color: const Color.fromARGB(255, 251, 125, 177),
        ),
      ),
    );
  }

  Widget sectionBodyA(String content) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(top: 2),
      child: Text(
        content,
        style: GoogleFonts.mitr(
          fontSize: 14.5,
          color: const Color.fromARGB(255, 251, 125, 177),
        ),
      ),
    );
  }
}
