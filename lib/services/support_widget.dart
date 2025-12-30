import 'dart:ui';

import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle headlineText(double size) {
    return TextStyle(
      color: Colors.black,
      fontSize: size,
      fontFamily: 'Poppins',
    );
  }

  static Widget countryClip(
    String txt, {
    required bool isSelect,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: isSelect ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(60),
        ),
        child: Center(
          child: Text(
            txt,
            style: TextStyle(
              color: isSelect ? Colors.white : Color.fromARGB(196, 0, 0, 0),
              fontSize: 16,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}
