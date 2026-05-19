class CalculatorModel {
  double _firstNumber = 0;
  double _secondNumber = 0;
  String _operation = '';
  bool _hasOperation = false;

  // Getters
  double get firstNumber => _firstNumber;
  double get secondNumber => _secondNumber;
  String get operation => _operation;

  // Set first number
  void setFirstNumber(double number) {
    _firstNumber = number;
  }

  // Set second number
  void setSecondNumber(double number) {
    _secondNumber = number;
  }

  // Set operation
  void setOperation(String op) {
    _operation = op;
    _hasOperation = true;
  }

  // Addition
  double add(double num1, double num2) {
    return num1 + num2;
  }

  // Subtraction
  double subtract(double num1, double num2) {
    return num1 - num2;
  }

  // Multiplication
  double multiply(double num1, double num2) {
    return num1 * num2;
  }

  // Division
  double divide(double num1, double num2) {
    if (num2 == 0) {
      throw Exception('Cannot divide by zero');
    }
    return num1 / num2;
  }

  // Modulo
  double modulo(double num1, double num2) {
    if (num2 == 0) {
      throw Exception('Cannot divide by zero');
    }
    return num1 % num2;
  }

  // Calculate result based on operation
  double calculate() {
    if (!_hasOperation) {
      throw Exception('No operation set');
    }

    switch (_operation) {
      case '+':
        return add(_firstNumber, _secondNumber);
      case '-':
        return subtract(_firstNumber, _secondNumber);
      case '*':
        return multiply(_firstNumber, _secondNumber);
      case '/':
        return divide(_firstNumber, _secondNumber);
      case '%':
        return modulo(_firstNumber, _secondNumber);
      default:
        throw Exception('Unknown operation: $_operation');
    }
  }

  // Reset calculator
  void reset() {
    _firstNumber = 0;
    _secondNumber = 0;
    _operation = '';
    _hasOperation = false;
  }
}
