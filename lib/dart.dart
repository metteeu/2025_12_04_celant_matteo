// TODO: write your pure dart code excercise here

class Exercise {
  Exercise({
    required this.name,
    required this.score,
    required this.submittedAt,
  });

  factory Exercise.register({
    required String name,
    required int score,
    required DateTime submittedAt,
  }) {
    return Exercise(
      name: name,
      score: score,
      submittedAt: submittedAt,
    );
  }

  final String name;
  final int score;
  final DateTime submittedAt;

  bool get isPassed => score >= 60;

  List<Exercise> passedOnly(List<Exercise> exercises) {
    final passed = <Exercise>[];
    for (final exercise in exercises) {
      if (exercise.isPassed) {
        passed.add(exercise);
      }
    }
    return passed;
  }

  int averageScore(List<Exercise> exercises) {
    if (exercises.isEmpty) return 0;

    var total = 0;
    for (final exercise in exercises) {
      total = total + exercise.score;
    }
    return total ~/ exercises.length; // ~/ fa la divisione intera (arrotonda in giù)
  }

  String bestStudent(List<Exercise> exercises) {
    if (exercises.isEmpty) return "";
    var best = exercises[0];
    for (final exercise in exercises) {
      if (exercise.score > best.score) {
        best = exercise;
      }
    }
    return best.name;
  }

  void main(List<String> arguments) {
    final matteo = Exercise.register(
      name: "Matteo",
      score: 85,
      submittedAt: DateTime.parse("2025-11-20 15:18"),
    );
    final giuseppina = Exercise.register(
      name: "Giuseppina",
      score: 75,
      submittedAt: DateTime.parse("2025-11-20 15:13"),
    );
    final fabrizio = Exercise.register(
      name: "Fabrizio",
      score: 55,
      submittedAt: DateTime.parse("2025-11-20 15:02"),
    );

    final exercises = [matteo, giuseppina, fabrizio];

    print("All the exercises: ${exercises.length}");
    print("Promoted Students : ${passedOnly(exercises).length}");
    print("Average Scores: ${averageScore(exercises)}");
    print("Best Student is: ${bestStudent(exercises)}");
  }
}
