import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SimpleUI()));

class SimpleUI extends StatefulWidget {
  const SimpleUI({super.key});

  @override
  State<SimpleUI> createState() => _SimpleUIState();
}

class _SimpleUIState extends State<SimpleUI> {
  String time = "";
  int timerSec = 5;
  Timer? t1, t2;

  @override
  void initState() {
    super.initState();

    // Digital Clock
    t1 = Timer.periodic(const Duration(seconds: 1), (_) {
      var now = DateTime.now();
      setState(() => time = "${now.hour}:${now.minute}:${now.second}");
    });
  }

  void startTimer() {
    t2 = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSec > 0) {
        setState(() => timerSec--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(time, style: const TextStyle(fontSize: 35)),      // Clock
          const SizedBox(height: 20),
          Text("$timerSec", style: const TextStyle(fontSize: 35)), // Timer
          ElevatedButton(onPressed: startTimer, child: const Text("Start"))
        ]),
      ),
    );
  }
}