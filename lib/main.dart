import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(CatApp());
}

class CatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CatHomePage(),
    );
  }
}

class CatHomePage extends StatefulWidget {
  @override
  _CatHomePageState createState() => _CatHomePageState();
}

class _CatHomePageState extends State<CatHomePage> {
  String catImageUrl =
      "https://cdn2.thecatapi.com/images/MTY3ODIyMQ.jpg"; // default image

  Future<void> fetchCatImage() async {
    final url = Uri.parse("https://api.thecatapi.com/v1/images/search");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final newCatUrl = data[0]['url'];

      setState(() {
        catImageUrl = newCatUrl;
      });
    } else {
      print("Failed to load cat image");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCatImage(); // Load a cat at startup
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Text("Random Cat Generator 🐱"),
        backgroundColor: Colors.pink,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Here’s a cute cat!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.pink.shade700,
              ),
            ),

            SizedBox(height: 20),

            // Cat Image
            Container(
              height: 300,
              width: 300,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  catImageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Center(
                        child: CircularProgressIndicator(
                      color: Colors.pink,
                    ));
                  },
                ),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: fetchCatImage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              icon: Icon(Icons.pets),
              label: Text(
                "Get Random Cat",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
