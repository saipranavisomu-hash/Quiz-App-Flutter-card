
import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const QuizScreen(),
    );
  }
}

class Question {
  String question;
  List<String> options;
  int correctAnswer;

  Question(this.question, this.options, this.correctAnswer);
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> questions = [
    Question('Which language is used with Flutter?',
        ['Java', 'Dart', 'Python', 'C'], 1),
    Question('Which widget displays text?',
        ['Text', 'Row', 'Column', 'Image'], 0),
    Question('Which widget arranges items vertically?',
        ['Row', 'Stack', 'Column', 'ListView'], 2),
    Question('Which widget is used for user input?',
        ['TextField', 'Container', 'Icon', 'AppBar'], 0),
    Question('Which widget creates a button?',
        ['Text', 'ElevatedButton', 'Row', 'Scaffold'], 1),
    Question('Which method updates the UI?',
        ['build()', 'main()', 'setState()', 'dispose()'], 2),
    Question('Which widget shows a list?',
        ['ListView', 'Text', 'Icon', 'Center'], 0),
    Question('Which widget provides a checkbox?',
        ['Radio', 'Checkbox', 'Slider', 'TextField'], 1),
    Question('Which widget creates a screen structure?',
        ['Scaffold', 'Text', 'Padding', 'Icon'], 0),
    Question('Which function starts a Flutter app?',
        ['runApp()', 'start()', 'mainApp()', 'buildApp()'], 0),
  ];

  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool answered = false;
  bool finished = false;

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (index == questions[currentQuestion].correctAnswer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      } else {
        finished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      answered = false;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Results')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events,
                size: 80,
                color: Colors.orange,
              ),
              const Text(
                'Quiz Completed!',
                style: TextStyle(fontSize: 28),
              ),
              const SizedBox(height: 20),
              Text(
                'Your Score: $score / ${questions.length}',
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: restartQuiz,
                child: const Text('Play Again'),
              ),
            ],
          ),
        ),
      );
    }

    Question question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${currentQuestion + 1} '
              'of ${questions.length}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              question.question,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ...List.generate(question.options.length, (index) {
              Color? optionColor;

              if (answered &&
                  index == question.correctAnswer) {
                optionColor = Colors.green;
              } else if (answered &&
                  index == selectedAnswer) {
                optionColor = Colors.red;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: optionColor,
                    foregroundColor: optionColor == null
                        ? Colors.black
                        : Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  onPressed: () => selectAnswer(index),
                  child: Text(question.options[index]),
                ),
              );
            }),

            const SizedBox(height: 15),

            if (answered)
              Text(
                selectedAnswer == question.correctAnswer
                    ? 'Correct Answer!'
                    : 'Wrong Answer!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const Spacer(),

            ElevatedButton(
              onPressed: answered ? nextQuestion : null,
              child: Text(
                currentQuestion == questions.length - 1
                    ? 'Show Results'
                    : 'Next Question',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
