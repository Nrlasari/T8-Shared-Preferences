import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get thememode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  static const String _themeKey = 'theme_key';

  String _userName = '';

  String get userName => _userName;

  static const String _nameKey = 'name_key';

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool(_themeKey) ?? false;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, isOn);
  }

  Future<void> saveName(String name) async {
    if (name.trim().isEmpty) return;

    final prefs = await SharedPreferences.getInstance();

    _userName = name.trim();
    await prefs.setString(_nameKey, _userName);

    notifyListeners();
  }

  Future<void> loadName() async {
    final prefs = await SharedPreferences.getInstance();

    _userName = prefs.getString(_nameKey) ?? '';

    notifyListeners();
  }
}
