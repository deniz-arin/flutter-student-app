import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Random random = Random();

  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
  ];

  late Color targetColor;
  late List<Color> options;
  int point = 0;
  String message = "";

  @override
  void initState() {
    super.initState();
    newQuestion();
  }

  void newQuestion() {
    targetColor = colors[random.nextInt(colors.length)];

    options = List<Color>.from(colors)
      ..remove(targetColor)
      ..shuffle();

    options = [
      targetColor,
      options[0],
      options[1],
      options[2],
    ]..shuffle();
  }

  void selectColor(Color c) {
    setState(() {
      if (c == targetColor) {
        point++;
        message = "Doğru 👍";
      } else {
        point--;
        message = "Yanlış ❌";
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        message = "";
        newQuestion();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Renk Oyunu"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Puan: $point",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),

            Text(
              message,
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Container(
              width: 200,
              height: 110,
              decoration: BoxDecoration(
                color: targetColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 25),

            for (final c in options)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c,
                    minimumSize: const Size(200, 42),
                  ),
                  onPressed: () => selectColor(c),
                  child: const Text(""),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
