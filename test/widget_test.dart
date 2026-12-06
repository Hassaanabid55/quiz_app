import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/data/questions.dart';

void main() {
  test('every question has 4 answers', () {
    for (final q in questions) {
      expect(q.answers.length, 4, reason: q.questions);
    }
  });

  test('shuffling keeps the answers and leaves the correct one first', () {
    final q = questions.first;
    final shuffled = q.getShuffledList();
    expect(shuffled.toSet(), q.answers.toSet());
    expect(q.answers.first, 'Widgets');
  });
}
