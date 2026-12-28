class Student {
  final String name;
  final List<int> marks;
  Student(this.name, this.marks);

  double get average =>
      marks.isEmpty ? 0 : marks.reduce((a, b) => a + b) / marks.length;
}

String grade(double avg) {
  if (avg >= 80) return 'A';
  if (avg >= 60) return 'B';
  return 'C';
}

void main() {
  // Variables and null safety
  const course = 'Dart basics';
  String? nickname;
  print('Course: $course');
  print('Nickname: ${nickname ?? "not set"}');

  // List, class and loop
  final students = [
    Student('Asha', [85, 90, 78]),
    Student('Ravi', [60, 72, 65]),
  ];
  for (final s in students) {
    print('${s.name}: ${s.average.toStringAsFixed(1)} -> ${grade(s.average)}');
  }
}
