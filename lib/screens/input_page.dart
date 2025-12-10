import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'results_page.dart';
import 'package:bmi_calculator/bmi_brain.dart';
import 'package:bmi_calculator/constants.dart';
import 'package:bmi_calculator/components/reusable_card.dart';
import 'package:bmi_calculator/components/card_child.dart';
import 'package:bmi_calculator/components/round_button.dart';
import 'package:bmi_calculator/components/bottom_button.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender? _selectedGender;
  double _height = 170; // cm
  double _weight = 60; // kg
  int _age = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BMI CALCULATOR',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // GENDER ROW
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      selected: _selectedGender == Gender.male,
                      onTap: () {
                        setState(() {
                          _selectedGender = Gender.male;
                        });
                      },
                      child: const CardChild(
                        icon: FontAwesomeIcons.mars,
                        label: 'MALE',
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      selected: _selectedGender == Gender.female,
                      onTap: () {
                        setState(() {
                          _selectedGender = Gender.female;
                        });
                      },
                      child: const CardChild(
                        icon: FontAwesomeIcons.venus,
                        label: 'FEMALE',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // HEIGHT
            Expanded(
              child: ReusableCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'HEIGHT',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _height.toStringAsFixed(0),
                          style: kNumberTextStyle,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'cm',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _height,
                      min: 120,
                      max: 220,
                      activeColor: kPrimaryAccentColor,
                      inactiveColor: kSliderInactiveColor,
                      onChanged: (double value) {
                        setState(() {
                          _height = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            // WEIGHT & AGE ROW
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'WEIGHT',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _weight.toStringAsFixed(0),
                            style: kNumberTextStyle,
                          ),
                          const SizedBox(height: 8),
                          Slider(
                            value: _weight,
                            min: 30,
                            max: 150,
                            activeColor: kPrimaryAccentColor,
                            inactiveColor: kSliderInactiveColor,
                            onChanged: (double value) {
                              setState(() {
                                _weight = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'AGE',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$_age',
                            style: kNumberTextStyle,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RoundIconButton(
                                icon: FontAwesomeIcons.minus,
                                onPressed: () {
                                  setState(() {
                                    if (_age > 1) _age--;
                                  });
                                },
                              ),
                              const SizedBox(width: 12),
                              RoundIconButton(
                                icon: FontAwesomeIcons.plus,
                                onPressed: () {
                                  setState(() {
                                    _age++;
                                  });
                                },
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

            // CALCULATE BUTTON
            BottomButton(
              buttonTitle: 'CALCULATE',
              onTap: () {
                BMIBrain calc = BMIBrain(height: _height, weight: _weight);

                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return ResultsPage(
                      bmi: calc.getBMI(),
                      category: calc.getCategory(),
                      interpretation: calc.getInterpretation(),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
