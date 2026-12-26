import 'package:flutter/material.dart';
import 'package:roll_dice/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Dice Roller App'),
          backgroundColor: const Color.fromARGB(255, 50, 8, 148),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: const GradientContainer(
          color1: Color.fromARGB(255, 50, 8, 148),
          color2: Color.fromARGB(255, 13, 11, 45),
        ),
      ),
    ),
  );
}
