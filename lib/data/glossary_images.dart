const String kGlossaryImageDir = 'assets/images';
const String kGlossaryImageExt = 'jpg';
const int kGlossaryImageCount = 18;

const String kGlossaryNote = 'Mobile application IDE: React Native, Flutter, Android, iOS, Blazor';

String glossaryImagePath(int number) {
  final file = number <= 15 ? number : number + 1;
  return '$kGlossaryImageDir/${file.toString().padLeft(2, '0')}.$kGlossaryImageExt';
}

const Map<String, int> kApplicationGlossaryNumbers = {
  'terrain-blueprints': 16,
  'byte-combinatorics': 17,
  'combinatorics-paradoxes': 18,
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
