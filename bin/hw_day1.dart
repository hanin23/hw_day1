import 'dart:developer';

int swapNumber(int number) {
  if (number == 0)
    return 1;
  else if (number == 1)
    return 0;
  else
    return number;
}

bool checkLetters(String str) {
  str = str.toLowerCase().replaceAll(" ", "");
  List<String> letters = [];

  for (int i = 0; i < str.length; i++) {
    if (!letters.contains(str[i])) {
      letters.add(str[i]);
    }
  }
  if (letters.length == 26) {
    return true;
  } else {
    return false;
  }
}

void countLetters(String str) {
  Map<String, int> map = {};

  for (int i = 0; i < str.length; i++) {
    String letter = str[i];

    if (map.containsKey(letter)) {
      map[letter] = map[letter]! + 1;
    } else {
      map[letter] = 1;
    }
  }

  print(map);
}

void main() {
  print(swapNumber(0));
  print(swapNumber(1));

  print(checkLetters("toosmallword"));
  print(checkLetters("abcdefghijklmNOPQRSTUVWXYZ"));
  print(
    checkLetters(
      "The quick brown fox jumps over three meter and better than a lazy dog",
    ),
  );

  countLetters("mississippi");
  countLetters("successful");
  countLetters("irresistibility");
}
