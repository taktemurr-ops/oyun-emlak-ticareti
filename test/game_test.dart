import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_emlak_ticareti/oyun_emlak_ticareti.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(emlakConfig.title.length, 33);
    expect(emlakConfig.tagline.length, 33);
    for (final s in emlakConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler çözülebilir', () {
    final planner = LevelPlanner(gameId: emlakId, optionalMechanics: const []);
    for (final lv in [1, 77, 1500, 33333, 49999]) {
      final gl = emlakRules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
