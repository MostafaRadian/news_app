import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  final String category;
  const HomeScreen({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily News")),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.dataModel?.articles;
          if (data == null) {
            value.getNews(category: category);
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
              itemCount: data.length,
              itemBuilder: (context, index) => NewsItem(article: data[index]),
            );
          }
        },
      ),
    );
  }
}
