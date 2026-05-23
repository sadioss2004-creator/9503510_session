import 'package:flutter/material.dart';
import 'book_detail_page.dart';
import 'login_page.dart';

class BookListPage extends StatelessWidget {
  final List<String> livres = [
    "Harry Potter",
    "Le Petit Prince",
    "L'Alchimiste",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des livres"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: livres.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(livres[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      BookDetailPage(titre: livres[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
