import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // визначаємо кастомний колір
    const customFocusColor = Color(0xFF087A58); // новий колір
    const customFocusColorTwo = Color(0xFF697ACD); // новий колір

    // стиль для textfield (оновлено)
    const inputDecorationTheme = InputDecorationTheme(
      border: OutlineInputBorder(), // рамка для всіх textfield
      contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),

      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: customFocusColor, width: 2.0),
      ),

      // (оновлено) колір тексту 'labeltext' (підказки) при фокусі
      floatingLabelStyle: TextStyle(color: customFocusColorTwo),
    );

    // стиль для elevatedbutton
    final elevatedButtonTheme = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        // задаємо форму, щоб вона була однакова всюди
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );

    // стиль для outlinedbutton
    final outlinedButtonTheme = OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );

    // стиль для textbutton
    final textButtonTheme = TextButtonThemeData(
      style: TextButton.styleFrom(),
    );
    // кінець визначення стилів

    return MaterialApp(
      title: 'Lab 8',

      // світла тема
      // вона потрібна як 'fallback'
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        inputDecorationTheme: inputDecorationTheme,
        elevatedButtonTheme: elevatedButtonTheme,
        outlinedButtonTheme: outlinedButtonTheme,
        textButtonTheme: textButtonTheme,
      ),

      // --- темна тема ---
      // (виправлено) повернули 'darktheme'
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark, // вказуємо, що це темна схема
        ),
        useMaterial3: true,
        inputDecorationTheme: inputDecorationTheme, // тут теж застосовано
        elevatedButtonTheme: elevatedButtonTheme,
        outlinedButtonTheme: outlinedButtonTheme,
        textButtonTheme: textButtonTheme,
      ),

      // тепер тема залежить від налаштувань девайсу
      themeMode: ThemeMode.system,

      home: const LoginScreen(),
      debugShowCheckedModeBanner: false, // банер debug
    );
  }
}