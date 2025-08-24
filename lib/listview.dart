import 'package:flutter/material.dart';
import 'package:listviewgridview/gridview.dart';


class ListViewPage extends StatelessWidget {
  const ListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
   var categories = [
  {
    "img": "https://images.unsplash.com/photo-1586190848861-99aa4a171e90?w=200&h=200&fit=crop",
    "title": "Breakfast",
  },
  {
    "img": "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?w=200&h=200&fit=crop",
    "title": "Lunch",
  },
  {
    "img": "https://www.recipetineats.com/tachyon/2022/09/Fries-with-rosemary-salt_1.jpg?resize=900%2C1125&zoom=0.72",
    "title": "Snacks",
  },
  {
    "img": "https://pngimg.com/uploads/chocolate_cake/chocolate_cake_PNG9.png",
    "title": "Desserts",
  },
];



    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe Categories"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      GridViewPage(title: categories[index]['title']!),
                ),
              );
            },
            child: Card(
              color: Colors.orange.shade100,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Image.network(
                    categories[index]['img']!,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 20),
                  Text(
                    categories[index]['title']!,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

