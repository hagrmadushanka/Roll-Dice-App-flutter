import 'dart:math';

import 'package:material_ui/material_ui.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const new({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset("lib/assets/dice-$currentDiceRoll.png", width: 200),

        const SizedBox(height: 20),

        // button
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color.fromARGB(255, 50, 15, 106),
            textStyle: const TextStyle(fontSize: 28),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: const Text("Roll Dice"),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Roll a Dice to See Your Luck..",
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ],
    );
  }
}
