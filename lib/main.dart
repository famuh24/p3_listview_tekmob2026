import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'praktimum Teknologi Mobile',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> tugas = [
    {"pertemuan": "1", "tugas": "Pengumpulan Tugas 1"},
    {"pertemuan": "2", "tugas": "Quiz Bab 2"},
    {"pertemuan": "3", "tugas": "Project UI"},
    {"pertemuan": "4", "tugas": "Presentasi"},
    {"pertemuan": "5", "tugas": "Laporan"},
    {"pertemuan": "6", "tugas": "Praktikum"},
    {"pertemuan": "7", "tugas": "Ujian"},
    {"pertemuan": "8", "tugas": "Diskusi"},
    {"pertemuan": "9", "tugas": "Review"},
    {"pertemuan": "10", "tugas": "Deadline"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("praktikum Teknologi Mobile"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(8),
              children: tugas.map((item) {
                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: item['pertemuan'] == '1'
                                ? Colors.blue.shade400
                                : item['pertemuan'] == '2'
                                    ? Colors.green.shade400
                                    : item['pertemuan'] == '3'
                                        ? Colors.orange.shade400
                                        : item['pertemuan'] == '4'
                                            ? Colors.purple.shade400
                                            : item['pertemuan'] == '5'
                                                ? Colors.red.shade400
                                                : item['pertemuan'] == '6'
                                                    ? const Color.fromARGB(
                                                        255, 16, 236, 85)
                                                    : item['pertemuan'] == '7'
                                                        ? Colors.pink.shade400
                                                        : item['pertemuan'] == '8'
                                                            ? Colors.teal.shade400
                                                            : item['pertemuan'] == '9'
                                                                ? Colors.brown.shade400
                                                                : Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "pertemuan ${item['pertemuan']}",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        SizedBox(width: 16),
                        Text(
                          item['tugas']!,
                          style: TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}