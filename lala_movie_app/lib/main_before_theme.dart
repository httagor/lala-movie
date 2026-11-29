import 'package:flutter/material.dart';
import 'app_config.dart';

void main() {
  runApp(const LalaMovieApp());
}


class LalaMovieApp extends StatefulWidget {
  const LalaMovieApp({super.key});

  @override
  State<LalaMovieApp> createState() => _LalaMovieAppState();
}

class _LalaMovieAppState extends State<LalaMovieApp> {
  AppConfig? config;

  @override
  void initState() {
    super.initState();
    AppConfig.fetch().then((value) {
      if (mounted) setState(() => config = value);
    }).catchError((error) {
      debugPrint('App settings error: $error');
    });
  }

  Color readColor(String? value, Color fallback) {
    try {
      return Color(int.parse('FF${value!.replaceAll("#", "")}', radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = readColor(config?.primaryColor, const Color(0xFF9674E8));
    final accent = readColor(config?.accentColor, const Color(0xFFF2A8D2));
    final background = readColor(config?.backgroundColor, const Color(0xFFF6F1FF));
    final dark = config?.theme == 'dark';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LALA MOVIE',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          secondary: accent,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          secondary: accent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> movies = const [
    'Trending Movies',
    'Latest Movies',
    'Popular TV Series',
    'Recommended For You',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF100D1C),
        title: const Text(
          'LALA MOVIE',
          style: TextStyle(
            color: Color(0xFFD49AFF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 20),
          Icon(Icons.notifications_none),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF54227D),
                  Color(0xFF19132F),
                  Color(0xFFBD5D9F),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('WELCOME TO'),
                  const SizedBox(height: 8),
                  const Text(
                    'LALA MOVIE',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Discover Movies & TV Shows'),
                  const SizedBox(height: 15),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Explore Now'),
                  ),
                ],
              ),
            ),
          ),
          ...movies.map(
            (section) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                  child: Text(
                    section,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 165,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 112,
                        margin: const EdgeInsets.only(
                          left: 12,
                          right: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(
                            colors: [
                              Colors.purple.shade900,
                              const Color(0xFF29213E),
                              Colors.pink.shade900,
                            ],
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.movie_creation_outlined,
                            size: 38,
                            color: Colors.white70,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1B162A),
        indicatorColor: const Color(0xFF603B83),
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            label: 'Movies',
          ),
          NavigationDestination(
            icon: Icon(Icons.live_tv_outlined),
            label: 'TV Series',
          ),
          NavigationDestination(
            icon: Icon(Icons.download_outlined),
            label: 'Downloads',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
