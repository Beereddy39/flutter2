import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Grade Book',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Student Grade Book',
            style: TextStyle(fontSize: 20, letterSpacing: 2),
          ),
          backgroundColor: const Color.fromARGB(255, 173, 216, 230),
        ),
        body: ListView(
          children: const [
            MyListItem(
              subjectName: 'Mathematics',
              imageUrl: 'assets/images/math.jpg',
              grade: 'A+',
              marks: 95,
            ),
            MyListItem(
              subjectName: 'Science',
              imageUrl: 'assets/images/pythics.jpg',
              grade: 'A',
              marks: 90,
            ),
            MyListItem(
              subjectName: 'English',
              imageUrl: 'assets/images/english.jpg',
              grade: 'B+',
              marks: 85,
            ),
            MyListItem(
              subjectName: 'Computer Science',
              imageUrl: 'assets/images/computer.jpg',
              grade: 'A+',
              marks: 98,
            ),
            MyListItem(
              subjectName: 'History',
              imageUrl: 'assets/images/history.jpg',
              grade: 'B',
              marks: 80,
            ),
          ],
        ),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String subjectName, imageUrl, grade;
  final double marks;

  const MyListItem({
    super.key,
    required this.subjectName,
    required this.imageUrl,
    required this.grade,
    required this.marks,
  });

  @override
  Widget build(BuildContext context) {
    final percentFormat = NumberFormat("#0.0", "en_IN");
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 130,
            height: 130,
            child: Image.asset(imageUrl, width: 110, height: 100, fit: BoxFit.cover),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subjectName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Marks: ${percentFormat.format(marks)}%",
                style: const TextStyle(fontSize: 16),
              ),
              Text(
                "Grade: $grade",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                child: const Text('View Details'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
