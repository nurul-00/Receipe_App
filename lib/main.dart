import 'dart:convert';
import 'package:flutter/material.dart';
import 'recipe.dart';
import 'data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipeScreen(),
    );
  }
}

class RecipeScreen extends StatelessWidget {
  RecipeScreen({super.key});

  final RecipeList recipeList =
      RecipeList.fromJson(jsonDecode(recipeJson));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Recipes"),
      ),
      body: ListView.builder(
        itemCount: recipeList.recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipeList.recipes[index];
          return ListTile(
            title: Text(recipe.title,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(recipe.description),
            leading: const Icon(Icons.restaurant_menu),
          );
        },
      ),
    );
  }
}
