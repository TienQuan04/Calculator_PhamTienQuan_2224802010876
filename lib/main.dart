import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  double _num1 = 0;
  double _num2 = 0;
  String _operation = '';

  void _onPressed(String value) {
    setState(() {
      // CLEAR ALL
      if (value == 'C') {
        _display = '0';
        _num1 = 0;
        _num2 = 0;
        _operation = '';
      }

      // BACKSPACE
      else if (value == 'CE') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      }

      // OPERATIONS
      else if (['+', '-', '×', '÷'].contains(value)) {
        _num1 = double.tryParse(_display) ?? 0;
        _operation = value;
        _display = '0';
      }

      // EQUAL
      else if (value == '=') {
        _num2 = double.tryParse(_display) ?? 0;

        double result = 0;

        if (_operation == '+') result = _num1 + _num2;
        if (_operation == '-') result = _num1 - _num2;
        if (_operation == '×') result = _num1 * _num2;

        if (_operation == '÷') {
          if (_num2 == 0) {
            _display = 'Error';
            return;
          }
          result = _num1 / _num2;
        }

        _display = result.toString();
      }

      // DECIMAL
      else if (value == '.') {
        if (!_display.contains('.')) {
          _display += '.';
        }
      }

      // PLUS MINUS
      else if (value == '±') {
        if (_display != '0') {
          if (_display.startsWith('-')) {
            _display = _display.substring(1);
          } else {
            _display = '-$_display';
          }
        }
      }

      // PERCENT
      else if (value == '%') {
        double num = double.tryParse(_display) ?? 0;
        _display = (num / 100).toString();
      }

      // NUMBER
      else {
        if (_display == '0') {
          _display = value;
        } else {
          _display += value;
        }
      }
    });
  }

  Widget buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () => _onPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF4F5D75),
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget buildRow(List<String> texts) {
    return Row(
      children: texts.map((t) {
        Color color = const Color(0xFF4F5D75);

        if (t == 'C') color = Colors.red;
        if (t == '=') color = Colors.green;
        if (['+', '-', '×', '÷'].contains(t)) color = Colors.orange;

        return buildButton(t, color: color);
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D3142),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  _display,
                  style: const TextStyle(
                    fontSize: 36,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          Column(
            children: [
              buildRow(['C', 'CE', '%', '÷']),
              buildRow(['7', '8', '9', '×']),
              buildRow(['4', '5', '6', '-']),
              buildRow(['1', '2', '3', '+']),
              buildRow(['±', '0', '.', '=']),
            ],
          )
        ],
      ),
    );
  }
}