import 'package:flutter/material.dart';

class BookDetailPage extends StatelessWidget {
  final String titre;

  BookDetailPage({required this.titre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Détail du livre")),
      body: Center(
        child: Text(
          "Détails : $titre",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}