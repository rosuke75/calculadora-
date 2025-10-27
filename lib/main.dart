import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() => runApp(CalculadoraApp());

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      home: Calculadora(),
    );
  }
}

class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CalculadoraState createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  String _output = "0";
  String _input = "";

  void _buttonPressed(String value) {
    setState(() {
      if (value == "AC") {
        _input = "";
        _output = "0";
      } else if (value == "=") {
        _output = _evaluate(_input);
      } else {
        _input += value;
        _output = _input;
      }
    });
  }

  String _evaluate(String input) {
    try {
      // ignore: deprecated_member_use
      Parser p = Parser();
      Expression exp = p.parse(input);
      ContextModel cm = ContextModel();
      // ignore: deprecated_member_use
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      return eval.toString();
    } catch (e) {
      return "Error";
    }
  }

  Widget _buildStyledButton(String label, {Color? textColor, IconData? icon}) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: TextButton(
        onPressed: () => _buttonPressed(label),
        style: ButtonStyle(
          fixedSize: WidgetStateProperty.all(Size(75.0, 70.0)),
          backgroundColor: WidgetStateProperty.all(
            Color.fromARGB(255, 53, 57, 67),
          ),
        ),
        child: icon != null
            ? Icon(icon, size: 30.0, color: textColor ?? Colors.white)
            : Text(
                label,
                style: TextStyle(
                  fontSize: 25.0,
                  color: textColor ?? Colors.white,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 117, 125, 123),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 240.0,
              padding: EdgeInsets.only(top: 20.0, right: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _input,
                    style: TextStyle(fontSize: 25.0, color: Colors.white),
                  ),
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Text(
                      _output,
                      key: ValueKey<String>(_output),
                      style: TextStyle(
                        fontSize: 45.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 50, 48, 48),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildStyledButton("AC", textColor: Color(0xff26E8C6)),
                        _buildStyledButton(
                          "+/-",
                          icon: CupertinoIcons.minus_slash_plus,
                          textColor: Color(0xff26E8C6),
                        ),
                        _buildStyledButton("%", textColor: Color(0xff26E8C6)),
                        _buildStyledButton(
                          "/",
                          icon: CupertinoIcons.divide,
                          textColor: Color(0xffE78388),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _buildStyledButton("7"),
                        _buildStyledButton("8"),
                        _buildStyledButton("9"),
                        _buildStyledButton(
                          "*",
                          icon: CupertinoIcons.multiply,
                          textColor: Color(0xffE78388),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _buildStyledButton("4"),
                        _buildStyledButton("5"),
                        _buildStyledButton("6"),
                        _buildStyledButton(
                          "-",
                          icon: CupertinoIcons.minus,
                          textColor: Color(0xffE78388),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _buildStyledButton("1"),
                        _buildStyledButton("2"),
                        _buildStyledButton("3"),
                        _buildStyledButton(
                          "+",
                          icon: CupertinoIcons.plus,
                          textColor: Color(0xffE78388),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _buildStyledButton("AC", icon: CupertinoIcons.restart),
                        _buildStyledButton("0"),
                        _buildStyledButton("."),
                        _buildStyledButton(
                          "=",
                          icon: CupertinoIcons.equal,
                          textColor: Color(0xffE78388),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
