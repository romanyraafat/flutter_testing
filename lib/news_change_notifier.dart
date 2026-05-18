import 'package:flutter/material.dart';
import 'package:flutter_testing_tutorial/article_model.dart';
import 'package:flutter_testing_tutorial/news_service.dart';

class NewsChangeNotifier extends ChangeNotifier {
  final NewsService _newsService;

  NewsChangeNotifier(this._newsService);

  List<ArticleModel> _articles = [];

  List<ArticleModel> get articles => _articles;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> getArticles() async {
    _isLoading = true;
    notifyListeners();
    _articles = await _newsService.getArticles();
    _isLoading = false;
    notifyListeners();
  }
}
