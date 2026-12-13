import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;

import '../models/jwels.dart';
import 'settings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Jewel> jwels = [];


  Future<void> getJewels() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );
    final List data = jsonDecode(response.body);

    setState(() {
      jwels = data
          .where((item) => item['category'] == 'jewelery')
          .map((item) => Jewel.fromJson(item))
          .toList();
    });
  }


  @override
  void initState() {
    super.initState();
    getJewels();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('home.title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SettingsPage(onThemeChanged: widget.onThemeChanged),
                ),
              );
            },
          ),
        ],
      ),
      
      body: jwels.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: jwels.length,
              itemBuilder: (context, index) {
                final jewel = jwels[index];
                return Card(
                  child: ListTile(
                    leading: Image.network(jewel.image, width: 60, height: 60),
                    title: Text(jewel.title),
                    subtitle: Text('\$${jewel.price}'),
                  ),
                );
              },
            ),
    );
  }
}