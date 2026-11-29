import 'dart:convert';
import 'package:http/http.dart' as http;

class AppConfig {
  final String theme;
  final String primaryColor;
  final String accentColor;
  final String backgroundColor;
  final bool liquidGlass;
  final bool animationsEnabled;
  final String buttonAnimation;
  final String animationSpeed;
  final Map<String, bool> sections;

  AppConfig({
    required this.theme,
    required this.primaryColor,
    required this.accentColor,
    required this.backgroundColor,
    required this.liquidGlass,
    required this.animationsEnabled,
    required this.buttonAnimation,
    required this.animationSpeed,
    required this.sections,
  });

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      theme: json['theme'] ?? 'light_purple',
      primaryColor: json['primary_color'] ?? '#9674e8',
      accentColor: json['accent_color'] ?? '#f2a8d2',
      backgroundColor: json['background_color'] ?? '#f6f1ff',
      liquidGlass: json['liquid_glass'] == 1,
      animationsEnabled: json['animations_enabled'] == 1,
      buttonAnimation: json['button_animation'] ?? 'bounce',
      animationSpeed: json['animation_speed'] ?? 'normal',
      sections: {
        'Trending': json['show_trending'] == 1,
        'Latest Movies': json['show_latest'] == 1,
        'Movies': json['show_movies'] == 1,
        'TV Series': json['show_tv_series'] == 1,
        'Coming Soon': json['show_coming_soon'] == 1,
        '18+ Collection': json['show_18_plus'] == 1,
      },
    );
  }

  static Future<AppConfig> fetch() async {
    final response = await http.get(
      Uri.parse(
        'https://lalamovie.is-best.net/wp-json/lala-movie/v1/app-config',
      ),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('WordPress API error: ${response.statusCode}');
    }

    return AppConfig.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }
}
