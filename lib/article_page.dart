import 'package:flutter/material.dart';
import 'package:flutter_testing_tutorial/article_model.dart';

class ArticlePage extends StatelessWidget {
  final ArticleModel articleModel;

  const ArticlePage({
    required this.articleModel,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          top: mq.padding.top,
          bottom: mq.padding.bottom,
          left: 8,
          right: 8,
        ),
        child: Column(
          children: [
            Text(
              articleModel.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(articleModel.content),
          ],
        ),
      ),
    );
  }
}
