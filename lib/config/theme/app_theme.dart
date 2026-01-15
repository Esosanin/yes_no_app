import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF49149F);

const List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
  Colors.black
];
// ignore: constant_identifier_names
const int _colorTheme_default = 0;
var _getColorTheme = (selectedColor) { return selectedColor >= 0 && selectedColor <= ( _colorThemes.length - 1 ) ? _colorThemes[selectedColor] : _colorThemes[_colorTheme_default]; };

class AppTheme {
  final int selectedColor;

  AppTheme({ this.selectedColor = 0 })
    : assert( selectedColor >= 0 && ( selectedColor < _colorThemes.length - 1 ), 
      "Colors must be between 0 and ${_colorThemes.length - 1}. Your selected color is number: $selectedColor." );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _getColorTheme(selectedColor),
    );
  }

}