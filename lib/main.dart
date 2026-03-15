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
  final List<Map<String, String>> cities = [
    {
      "name": "Faisal Mosque",
      "country": "Pakistan",
      "population": "Population: 262 mill",
      "image":
          "https://res.cloudinary.com/www-travelpakistani-com/image/upload/v1661243930/Faisal_Mosque_travelpakistani.jpg",
    },
    {
      "name": "London",
      "country": "Britain",
      "population": "Population: 8 mill",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/c/cd/London_Montage_L.jpg",
    },
    {
      "name": "Golestan Palace",
      "country": "Iran",
      "population": "Population: 93.1 mill",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Golestan_Palace-001.jpg/1024px-Golestan_Palace-001.jpg",
    },
    {
      "name": "New York",
      "country": "USA",
      "population": "Population: 8.1 mill",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/a/a1/Statue_of_Liberty_7.jpg",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cities list around the world")),
      body: ListView.builder(
        itemBuilder: (context, index) {
          var city = cities[index];
          return Card(
            margin: EdgeInsets.all(8),
            child: Row(
              children: [
                Image.network(city['image']!, height: 100, width: 120),
                SizedBox(width: 10),
                Column(
                  children: [
                    Text(
                      city["name"]!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      city["country"]!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Text(city["population"]!),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
