import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  final String title;
  const GridViewPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    Map<String, List<Map<String, String>>> recipes = {
      "Breakfast": [
        {
          "name": "Pancakes",
          "img":
              "https://www.foodandwine.com/thmb/2W9l6z2y4c3k5z5z5z5z5z5z5z5=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/whole-grain-pancakes-FT-BLOG0519-3-2e8d7c1b8a8b4d8f8b8b8b8b8b8b8b8b.jpg"
        },
        {
          "name": "Omelette",
          "img":
              "https://www.loveandlemons.com/wp-content/uploads/2024/03/avocado-toast.jpg"
        },
        {
          "name": "Smoothie",
          "img":
              "https://images.unsplash.com/photo-1584270354949-1f6e88e2e123?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=MnwxNjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-4.0.3&q=80&w=400"
        },
      ],
      "Lunch": [
        {
          "name": "Chicken Curry",
          "img":
              "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Burger",
          "img":
              "https://images.unsplash.com/photo-1550547660-d9450f859349?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Salad",
          "img":
              "https://images.unsplash.com/photo-1568605114967-8130f3a36994?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
      ],
      "Snacks": [
        {
          "name": "French Fries",
          "img":
              "https://images.unsplash.com/photo-1586190848861-99aa4a171e90?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Sandwich",
          "img":
              "https://images.unsplash.com/photo-1605475121984-5fd0f5f6e6c1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Nachos",
          "img":
              "https://images.unsplash.com/photo-1604908177521-7e682f5d128c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
      ],
      "Desserts": [
        {
          "name": "Ice Cream",
          "img":
              "https://images.unsplash.com/photo-1599785209707-6a4b2f47e67f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Brownie",
          "img":
              "https://images.unsplash.com/photo-1617196030271-fbf0d4f70d8a?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
        {
          "name": "Cheesecake",
          "img":
              "https://images.unsplash.com/photo-1599785209707-6a4b2f47e67f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400"
        },
      ],
    };

    List<Map<String, String>> items = recipes[title] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      items[index]['img']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    items[index]['name']!,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
