import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RockPaperScissorsGame(),
    );
  }
}

class RockPaperScissorsGame extends StatefulWidget {
  @override
  _RockPaperScissorsGameState createState() => _RockPaperScissorsGameState();
}

class _RockPaperScissorsGameState extends State<RockPaperScissorsGame> {
  final List<String> choices = ['🪨', '📄', '✂️'];
  String userChoice = '❓';
  String computerChoice = '❓';
  String result = '';
  int userScore = 0;
  int computerScore = 0;

  void playGame(String choice) {
    final random = Random();
    String compChoice = choices[random.nextInt(3)];
    String outcome;

    if (choice == compChoice) {
      outcome = 'It\'s a tie! 😐';
    } else if ((choice == '🪨' && compChoice == '✂️') ||
        (choice == '📄' && compChoice == '🪨') ||
        (choice == '✂️' && compChoice == '📄')) {
      outcome = 'You win! 🎉';
      userScore++;
    } else {
      outcome = 'You lose! 😢';
      computerScore++;
    }

    setState(() {
      userChoice = choice;
      computerChoice = compChoice;
      result = outcome;
    });
  }

  void resetGame() {
    setState(() {
      userChoice = '❓';
      computerChoice = '❓';
      result = '';
      userScore = 0;
      computerScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Let's Play Rock Paper Scissors",
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            SizedBox(height: 20),
            Text("You: $userChoice",
                style: TextStyle(fontSize: 22, color: Colors.white)),
            Text("Computer: $computerChoice",
                style: TextStyle(fontSize: 22, color: Colors.white)),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: choices.map((choice) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ElevatedButton(
                    onPressed: () => playGame(choice),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[300],
                      padding:
                      EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                    child: Text(
                      choice,
                      style: TextStyle(fontSize: 36),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 30),
            Text(
              result,
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.w500, color: Colors.white),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Your Score: $userScore",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                SizedBox(width: 30),
                Text("Computer Score : $computerScore",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ],
            ),
            SizedBox(height: 40),
            IconButton(
              onPressed: resetGame,
              icon: Icon(Icons.refresh, size: 40, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
