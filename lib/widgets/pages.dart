import 'package:flutter/material.dart';

Widget buildOnBoardingPage(Map<String, String> data) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 25),
    child: Column(
      children: [
        Text(
          data['title']!,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF006672),
            fontSize: 36,
            fontWeight: .w700,
          ),
        ),
        SizedBox(height: 22),
        Text(
          data['description']!,
          textAlign: .center,
          style: TextStyle(
            color: Color(0xFF3E494B),
            fontSize: 16,
            fontWeight: .w400,
          ),
        ),
        SizedBox(height: 64),
        Expanded(
          child: Center(
            child: Image.asset(
              data['image']!,
              width: 327,
              height: 263,
              fit: .contain,
            ),
          ),
        ),
      ],
    ),
  );
}