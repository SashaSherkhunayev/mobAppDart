import 'package:flutter_test/flutter_test.dart';

import 'package:birdle/game.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'loads and validates words from the bundled noun list offline',
    () async {
      final game = await Game.createRussian();

      expect(game.hiddenWord.toString(), matches(RegExp(r'^[а-я]{5}$')));
      expect(game.validateRussianGuess('СЛОВО'), RussianWordValidation.noun);
      expect(game.validateRussianGuess('приём'), RussianWordValidation.noun);
      expect(
        game.validateRussianGuess('мамаа'),
        RussianWordValidation.notFound,
      );

      game.guess('слово');
      game.resetGame();

      expect(game.guesses.first.isEmpty, isTrue);
      expect(game.validateRussianGuess('приём'), RussianWordValidation.noun);
    },
  );
}
