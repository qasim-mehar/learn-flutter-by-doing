import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext contex) {
    return MaterialApp(title: "CitiesView", home: CountryList());
  }
}

class CountryList extends StatelessWidget {
  const CountryList({super.key});
  // final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cities list around the world")),
    );
  }
}
