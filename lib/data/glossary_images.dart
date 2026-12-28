const String kGlossaryImageDir = 'assets/images';
const String kGlossaryImageExt = 'jpg';
const int kGlossaryImageCount = 18;

const String kGlossaryNote = 'Mobile application IDE: React Native, Flutter, Android, iOS, Blazor';

String glossaryImagePath(int number) {
  final file = number <= 15 ? number : number + 1;
  return '$kGlossaryImageDir/${file.toString().padLeft(2, '0')}.$kGlossaryImageExt';
}

/// Applications with their own glossary picture: 16 = 17.jpg, 17 = 18.jpg, 18 = 19.jpg.
const Map<String, int> kApplicationGlossaryNumbers = {
  'terrain-blueprints': 16,
  'vr-byte-combinatorics': 17,
  'vr-parse-trees-combinatorics': 18,
};

String? glossaryTitle(int index) {
  for (final e in kApplicationGlossaryNumbers.entries) {
    if (e.value == index + 1) return '${e.key}\u2122';
  }
  return null;
}

final List<String> kGlossaryImages = [
  for (var n = 1; n <= kGlossaryImageCount; n++) glossaryImagePath(n),
];
