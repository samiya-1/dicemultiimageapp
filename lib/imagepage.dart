import 'package:dicemultiimageapp/dice_roller.dart';
import 'package:flutter/material.dart';

class DiceApp extends StatelessWidget {

   const DiceApp({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueAccent,
      body: Center(
        child: DiceRoller(),
      ),
    );
  }
}
