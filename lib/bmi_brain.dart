import 'dart:math';

class BMIBrain {
  final double height;
  final double weight;
  late double _bmi;

  BMIBrain({required this.height, required this.weight}) {
    _bmi = weight / pow(height / 100, 2);
  }

  String getBMI() {
    return _bmi.toStringAsFixed(1);
  }

  String getCategory() {
    if (_bmi < 18.5) {
      return 'Underweight';
    } else if (_bmi < 25) {
      return 'Normal';
    } else if (_bmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  String getInterpretation() {
    if (_bmi < 18.5) {
      return 'You are below the normal weight range. Consider a healthy diet plan.';
    } else if (_bmi < 25) {
      return 'Great! You are within the normal weight range. Keep it up!';
    } else if (_bmi < 30) {
      return 'You are above the normal range. Regular exercise and diet may help.';
    } else {
      return 'Your BMI is in the obese range. It is advisable to consult a health professional.';
    }
  }
}
