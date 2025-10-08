import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wisataku/wisataku.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.light,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wiraku App',
      theme: ThemeData(
        fontFamily: 'Poppy',
      ),
      debugShowCheckedModeBanner: false,
      home: HeroDetailScreen(
        heroData: heroesData[0],
        allHeroesData: heroesData,
      ),
    );
  }
}

final List<Map<String, dynamic>> heroesData = [
  {
    'id': 'optimusprime',
    'name': 'Optimus Prime',
    'imagePath': 'assets/wira-01.png',
    'description1': 'Sang Pemimpin Autobots',
    'description2': 'dengan kebijaksanaan yang menginspirasi',
    'rating': 5,
    'themeColor': Colors.blue,
    'wikiUrl': 'https://en.wikipedia.org/wiki/Optimus_Prime',
  },
  {
    'id': 'ironman',
    'name': 'Iron Man',
    'imagePath': 'assets/wira-02.png',
    'description1': 'Sang Jenius, Triliuner, Filantropis',
    'description2': 'dengan baju zirah bertenaga tinggi',
    'rating': 4,
    'themeColor': Colors.amber,
    'wikiUrl': 'https://en.wikipedia.org/wiki/Iron_Man',
  },
  {
    'id': 'spiderman',
    'name': 'Spider-Man',
    'imagePath': 'assets/wira-03.png',
    'description1': 'Sang Pahlawan Super yang Ramah',
    'description2': 'dengan kekuatan laba-labanya',
    'rating': 4,
    'themeColor': Colors.redAccent,
    'wikiUrl': 'https://en.wikipedia.org/wiki/Spider-Man',
  },
  {
    'id': 'drstrange',
    'name': 'Doctor Strange',
    'imagePath': 'assets/wira-04.png',
    'description1': 'Sang Penguasa Seni Mistis',
    'description2': 'dengan kemampuan untuk memanipulasi ruang dan waktu',
    'rating': 4,
    'themeColor': Colors.orangeAccent,
    'wikiUrl': 'https://en.wikipedia.org/wiki/Doctor_Strange',
  },
  {
    'id': 'batman',
    'name': 'Batman',
    'imagePath': 'assets/wira-05.png',
    'description1': 'Sang Detektif Triliuner',
    'description2': 'dengan kejeniusannya di Gotham City',
    'rating': 4,
    'themeColor': Colors.grey,
    'wikiUrl': 'https://en.wikipedia.org/wiki/Batman',
  },
];

class HeroDetailScreen extends StatelessWidget {
  final Map<String, dynamic> heroData;
  final List<Map<String, dynamic>> allHeroesData;

  const HeroDetailScreen({
    super.key,
    required this.heroData,
    required this.allHeroesData,
  });

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  List<Map<String, dynamic>> _getOtherHeroes() {
    return allHeroesData.where((hero) => hero['id'] != heroData['id']).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isHomeScreen = Navigator.canPop(context) == false;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const WisataScreen(),
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.transparent,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  heroData['imagePath'],
                  height: screenHeight * 0.65,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: screenHeight * 0.65,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.9 * 255),
                        Colors.black.withValues(alpha: 0 * 255),
                        Colors.black.withValues(alpha: 0.915 * 255),
                        Colors.black.withValues(alpha: 0.9 * 255),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.33, 0.66, 1.0],
                    ),
                  ),
                ),
                if (!isHomeScreen)
                  Positioned(
                    top: 50,
                    left: 20,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                SizedBox(
                  height: screenHeight * 0.65,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          child: const Text(
                            'W I R A K U',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3.0,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5 * 255),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              _buildHeroAndRatingRow(),
                              const SizedBox(height: 2),
                              const Divider(
                                  color: Colors.white, thickness: 2.5),
                              const SizedBox(height: 2),
                              _buildDescriptionSection(),
                              const SizedBox(height: 16),
                              _buildMoreInfoButton(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            _buildBottomSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroAndRatingRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          heroData['name'],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          children: List.generate(5, (index) {
            return Padding(
              padding: const EdgeInsets.only(left: 4.0),
              child: Icon(
                index < heroData['rating']
                    ? AntDesign.star_fill
                    : AntDesign.star_outline,
                color: Colors.deepOrangeAccent,
                size: 18,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heroData['description1'],
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          Text(
            heroData['description2'],
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildMoreInfoButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: heroData['themeColor'].withValues(alpha: 0.3 * 255),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _launchURL(heroData['wikiUrl']),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'LEBIH BANYAK >',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    final otherHeroes = _getOtherHeroes();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicWidth(
            child: Column(
              children: [
                const Text(
                  'WIRA LAINNYA',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Divider(
                  color: Colors.deepOrangeAccent,
                  thickness: 2.5,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...otherHeroes.map(
            (hero) => _buildHeroItem(
              imagePath: hero['imagePath'],
              title: hero['name'],
              rating: hero['rating'],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HeroDetailScreen(
                      heroData: hero,
                      allHeroesData: allHeroesData,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroItem({
    required String imagePath,
    required String title,
    required int rating,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          child: InkWell(
            borderRadius: BorderRadius.circular(8.0),
            onTap: onTap,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      imagePath,
                      width: 55,
                      height: 85,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Row(
                        children: List.generate(5, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 2.0),
                            child: Icon(
                              index < rating
                                  ? AntDesign.star_fill
                                  : AntDesign.star_outline,
                              color: Colors.red,
                              size: 14,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Color _getColorFromHex(String hexColor) {
//   // Remove # if present
//   hexColor = hexColor.replaceAll('#', '');

//   // Add opacity if not provided (assuming full opacity)
//   if (hexColor.length == 6) {
//     hexColor = 'FF$hexColor';
//   }

//   return Color(int.parse(hexColor, radix: 16));
// }
