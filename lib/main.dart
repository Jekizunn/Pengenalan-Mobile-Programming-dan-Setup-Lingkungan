import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Row and Column",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Widget Fleksibel"),
          backgroundColor: Colors.indigo,
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakWarna(
                    teks: "Suka",
                    warna: Colors.lightBlue,
                    ikon: Icons.thumb_up,
                    warnaIkon: Colors.white,
                  ),
                  const SizedBox(width: 20),
                  KotakWarna(
                    teks: "Favorit",
                    warna: Colors.red,
                    ikon: Icons.star,
                    warnaIkon: Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakWarna(
                    teks: "Foto",
                    warna: Colors.grey.shade800,
                    ikon: Icons.camera_alt,
                    warnaIkon: Colors.white,
                  ),
                  const SizedBox(width: 20),
                  KotakWarna(
                    teks: "Musik",
                    warna: Colors.deepPurpleAccent,
                    ikon: Icons.music_note,
                    warnaIkon: Colors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakWarna extends StatelessWidget {
  final String teks;
  final Color warna;
  final IconData ikon;
  final Color warnaIkon;

  const KotakWarna({
    super.key,
    required this.teks,
    required this.warna,
    required this.ikon,
    required this.warnaIkon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
          color: warna,
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            ikon,
            color: warnaIkon,
            size: 50,
          ),
          const SizedBox(height: 8),
          Text(
            teks,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

