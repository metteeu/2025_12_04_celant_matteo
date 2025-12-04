import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:talker_riverpod_logger/talker_riverpod_logger.dart";

void main() {
  runApp(
    ProviderScope(
      // a simple logger for riverpod states
      // you can ignore this if you don't want it
      observers: [
        TalkerRiverpodObserver(
          settings: const TalkerRiverpodLoggerSettings(
            printProviderDisposed: true,
          ),
        ),
      ],
      // a configuration that denies retries when a provider fails
      // you can ignore this if you don't want it
      retry: (retryCount, error) {
        return null;
      },
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.yellow,
        ),
      ),
      // TODO: your root goes here
      home: Container(),
    );
  }
}

//Review class

class Review {
  final String title;
  final String? comment;
  final int rating;

  Review({
    required this.title,
    this.comment,
    required this.rating,

  });

}

//Home screen widget and Edit widget

class ReviewsHomeScreen extends StatefulWidget{
  class ReviewHomeScreen({StatefulWidget});

  @override

  State<ReviewsHomeScreen>createState() => _ReviewsHomeScreenState();

}

class _ReviewsHomeScreenState extends State<ReviewsHomeScreen> {
  List<Review> reviews = [];

  void _openForm({Review? editThis}) async {
    final result = await Navigator.of(context).push<Map<String, Object?>>(
      MaterialPageRoute(
        builder: (_) => ReviewFormScreen(reviewToEdit: editThis),
      ),
    );

    if (result != null) {
      final newReview = Review(
        title: result['title'] as String,
        comment: result['comment'] as String?,
        rating: result['rating'] as int,
      );

      setState(() {
        if (editThis == null) {
          reviews.add(newReview);
        } else {
          final i = reviews.indexOf(editThis);
          reviews[i] = newReview;
        }
      });
    }
  }
}