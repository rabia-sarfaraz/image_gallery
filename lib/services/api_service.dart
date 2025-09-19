import 'dart:math';

class ApiService {
  static List<String> generateImageUrls(String prompt, {int count = 6}) {
    List<String> urls = [];
    Random random = Random();

    for (int i = 0; i < count; i++) {
      // Har request me ek random seed add karein
      int seed = random.nextInt(999999);
      String modifiedPrompt = "$prompt | random $seed";
      urls.add(
        "https://image.pollinations.ai/prompt/${Uri.encodeComponent(modifiedPrompt)}",
      );
    }

    return urls;
  }
}
