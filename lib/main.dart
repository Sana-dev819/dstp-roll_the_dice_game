import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
//yaha
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice Game',
      // theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: MyHomePage(),
    );
  }
}
//yaha krlo sara 
class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int value1 = 1;
  int value2 = 1;

  int score = 0;
  int turns = 5;
  
  int random(){
    Random random = Random();
    return random.nextInt(6)+1;
  }
  void rollDice(){
    if(turns == 0){
      return;
    }
    setState(() {
          value1 = Random().nextInt(6)+1;
          value2 = Random().nextInt(6)+1;
          if((value1 == 1 && value2 == 1)||(value1==6 && value2 == 6)){
            score+=10;
          }
          turns--;
    });

  }
  void resetgame(){
    setState(() {
      score=0;
      turns=5;
      value1=1;
      value2=1;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align
        (
          alignment: Alignment.center,
          child: const Text('Dice Game')),
        backgroundColor: Colors.pink,
        leading: const Padding(padding: EdgeInsets.symmetric(vertical: 2)),
      ),

      body: Center(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Text(
                "Score: $score",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Align(
              alignment: Alignment.topRight,
              child: Text(
                "Turns: $turns",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Center(
              child: Row(
                children: [
                  SizedBox(width: 60),
                  Container(child: Image.asset("assets/dice$value1.png")),
                  SizedBox(width: 30),
                  Container(child: Image.asset("assets/dice$value2.png")),
                ],
              ),
            ),
            SizedBox(
            height: 30,
          ),
            ElevatedButton(
              onPressed: rollDice,
              child: Text(
                "Roll",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
            ),
            SizedBox(
            height: 30,
          ),

            ElevatedButton(
              onPressed: resetgame,
              child: Text(
                "Reset",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
            ),
          ],
        ),
      ),
    );
  }
}
