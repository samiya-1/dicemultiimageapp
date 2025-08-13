import 'package:flutter/material.dart';
import 'dart:math';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  //var activeDice = "assets/images/dice-images/dice-1.png";    //method1
var currentdiceroll=3;     //method2
  void rollDice() {

   // var diceroll = Random().nextInt(6) + 1;     //method1
    setState(() {
      currentdiceroll=Random().nextInt(6)+1;      //method2
      //activeDice = "assets/images/dice-images/dice-$diceroll.png";    //method1
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
       // Image.asset(activeDice, width: 200),    //method1
Image.asset("assets/images/dice-images/dice-$currentdiceroll.png",width: 200,),     //method2
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            padding: EdgeInsets.only(top: 20),
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 28),
          ),
          child: Text('Roll Dice'),
        ),
      ],
    );
  }
}
