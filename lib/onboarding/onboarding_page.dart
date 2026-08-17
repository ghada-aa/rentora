import 'package:flutter/material.dart';
import 'package:untitled/widgets/pages.dart';
import 'package:untitled/home/home.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  int _currentPage = 0;
  final PageController _pageController = PageController();
  final List<Map<String, String>> onbourdingScreen = [
    {
      'title': 'Need it?\nRent it.',
      'description':
      'Get high quality items for the time\nyou need, without buying.',
      'image': 'assets/pic1.png',
    },
    {
      'title': 'Have something?\nShare it.',
      'description':
      'List your items, set your price and\nearn when others rent.',
      'image': 'assets/pic2.png',
    },
    {
      'title': 'Find it\nnear you.',
      'description': 'Discover items around you from\npeople you trust.',
      'image': 'assets/pic3.png',
    },
    {
      'title': 'just tell us\nwhat you need.',
      'description':
      'Our AI assistant finds the right\nmatch for you in seconds.',
      'image': 'assets/pic4.png',
    },
  ];

  void _nextPage() {
    if (_currentPage < onbourdingScreen.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboaring();
    }
  }

  void _finishOnboaring() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Home()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(25, 20, 25, 84),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Image.asset("assets/logo.png", fit: .contain, width: 130),
                  InkWell(
                    onTap: _finishOnboaring,
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontWeight: .bold,
                        fontSize: 16,
                        color: Color(0xFF006672),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onbourdingScreen.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) =>
                    buildOnBoardingPage(onbourdingScreen[index]),
              ),
            ),
            Row(
              mainAxisAlignment: .center,
              children: List.generate(onbourdingScreen.length, (index) {
                final bool isActive = index == _currentPage;
                return AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? Color(0xFF006672) : Color(0xFF3E494B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
            SizedBox(height: 46),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(25, 0, 25, 60),
              child: MaterialButton(
                onPressed: _nextPage,
                minWidth: double.infinity,
                color: Color(0xFF006672),
                height: 52,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      _currentPage == 3 ? "Get Started" : "Next",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: .bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      fontWeight: .w600,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
