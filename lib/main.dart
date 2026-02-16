import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Developer Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color.fromARGB(255, 233, 234, 235),
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color.fromARGB(255, 193, 193, 193),
          secondary: Color.fromARGB(255, 243, 250, 250),
          surface: Color.fromARGB(255, 215, 228, 249),
          background: Colors.black,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Fallback to standard
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    return Scaffold(
      appBar: isDesktop
          ? null // Custom nav bar for desktop
          : AppBar(
              backgroundColor: Colors.black,
              elevation: 0,
              title: Text(
                'VIPIN',
                style: GoogleFonts.aBeeZee(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              iconTheme: const IconThemeData(
                color: Color.fromARGB(255, 246, 247, 246),
              ),
            ),
      drawer: !isDesktop
          ? Drawer(
              backgroundColor: const Color.fromARGB(255, 3, 3, 3),
              child: ListView(
                children: [
                  const DrawerHeader(
                    child: Center(
                      child: Text(
                        'VIPIN',
                        style: TextStyle(
                          color: Color.fromARGB(255, 244, 246, 245),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  _buildDrawerItem('Home', _homeKey),
                  _buildDrawerItem('About', _aboutKey),
                  _buildDrawerItem('Services', _servicesKey),
                  _buildDrawerItem('Projects', _projectsKey),
                  _buildDrawerItem('Contact', _contactKey),
                ],
              ),
            )
          : null,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                if (isDesktop)
                  const SizedBox(height: 80), // Space for fixed nav
                _buildSectionContainer(
                  key: _homeKey,
                  child: _buildHeroSection(size, isDesktop),
                  isDesktop: isDesktop,
                  noPadding: true,
                ),
                _buildSectionContainer(
                  key: _aboutKey,
                  child: _buildAboutSection(isDesktop),
                  isDesktop: isDesktop,
                ),
                _buildSectionContainer(
                  key: _servicesKey,
                  child: _buildServicesSection(isDesktop),
                  isDesktop: isDesktop,
                ),
                _buildSectionContainer(
                  key: _projectsKey,
                  child: _buildProjectsSection(isDesktop),
                  isDesktop: isDesktop,
                ),
                _buildSectionContainer(
                  key: _contactKey,
                  child: _buildContactSection(isDesktop),
                  isDesktop: isDesktop,
                ),
                const SizedBox(height: 100),
                _buildFooter(),
              ],
            ),
          ),
          if (isDesktop)
            Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 50),
              color: Colors.black.withOpacity(0.95),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'VIPIN',
                    style: GoogleFonts.mooli(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      _buildNavBarItem('Home', _homeKey),
                      _buildNavBarItem('About', _aboutKey),
                      _buildNavBarItem('Services', _servicesKey),
                      _buildNavBarItem('Projects', _projectsKey),
                      _buildNavBarItem('Contact', _contactKey),
                      const SizedBox(width: 20),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color.fromARGB(
                            255,
                            241,
                            242,
                            242,
                          ),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 248, 249, 249),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                        ),
                        child: const Text('Resume'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(String title, GlobalKey key) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white70)),
      onTap: () {
        Navigator.pop(context);
        _scrollToSection(key);
      },
    );
  }

  Widget _buildNavBarItem(String title, GlobalKey key) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: () => _scrollToSection(key),
        child: Text(
          title, // Removed numbering for cleaner look
          style: const TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildSectionContainer({
    required GlobalKey key,
    required Widget child,
    required bool isDesktop,
    bool noPadding = false,
  }) {
    return Container(
      key: key,
      padding: noPadding
          ? EdgeInsets.zero
          : EdgeInsets.symmetric(
              horizontal: isDesktop ? 100 : 24,
              vertical: 60,
            ),
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: child,
        ),
      ),
    );
  }

  Widget _buildHeroSection(Size size, bool isDesktop) {
    return Container(
      constraints: BoxConstraints(
        minHeight: size.height - (isDesktop ? 80 : 56),
      ),
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 100 : 24),
      child: isDesktop
          ? Row(
              children: [
                Expanded(flex: 3, child: _buildHeroText(isDesktop)),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: _buildHeroImage(),
                  ),
                ),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: _buildHeroImage(),
                ),
                const SizedBox(height: 40),
                _buildHeroText(isDesktop),
                const SizedBox(height: 40),
              ],
            ),
    );
  }

  Widget _buildHeroText(bool isDesktop) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            Text(
              'WELCOME TO MY PORTFOLIO! ',
              style: GoogleFonts.montserrat(
                color: const Color.fromARGB(179, 255, 255, 255),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: 1.2,
              ),
            ),
            // const Text('👋', style: TextStyle(fontSize: 20)),
          ],
        ),
        const SizedBox(height: 30),
        RichText(
          textAlign: isDesktop ? TextAlign.start : TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: 'VIPIN ',
                style: GoogleFonts.aclonica(
                  color: Colors.white,
                  fontSize: isDesktop ? 80 : 45,
                  fontWeight: FontWeight.w200,
                ),
              ),
              // TextSpan(
              //   text: 'D',
              //   style: GoogleFonts.montserrat(
              //     color: Colors.white,
              //     fontSize: isDesktop ? 80 : 45,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            const Icon(Icons.arrow_right, color: Colors.orange, size: 30),
            Text(
              'Flutter Developer',
              style: GoogleFonts.montserrat(
                color: Colors.white70,
                fontSize: isDesktop ? 24 : 18,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Wrap(
          alignment: isDesktop ? WrapAlignment.start : WrapAlignment.center,
          spacing: 20,
          runSpacing: 10,
          children: [
            _buildSocialIcon(
              FontAwesomeIcons.github,
              onPressed: () async {
                final Uri url = Uri.parse('https://github.com/VIPIN99-AI');
                if (!await launchUrl(url)) {
                  throw Exception('Could not launch $url');
                }
              },
            ),
            _buildSocialIcon(FontAwesomeIcons.instagram),
            _buildSocialIcon(
              FontAwesomeIcons.linkedinIn,
              onPressed: () async {
                final Uri url = Uri.parse(
                  'https://www.linkedin.com/in/vipin-c-p-05933b28b/',
                );
                if (!await launchUrl(url)) {
                  throw Exception('Could not launch $url');
                }
              },
            ),
            _buildSocialIcon(FontAwesomeIcons.xTwitter),
            _buildSocialIcon(FontAwesomeIcons.medium),
            _buildSocialIcon(
              FontAwesomeIcons.gift, // Gift Hub add-on
              onPressed: () async {
                final Uri url = Uri.parse('https://github.com/VIPIN99-AI');
                if (!await launchUrl(url)) {
                  throw Exception('Could not launch $url');
                }
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroImage() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxWidth = constraints.maxWidth;
        final double imageSize = maxWidth < 400 ? maxWidth * 0.8 : 300;
        final double containerSize = maxWidth < 420 ? maxWidth : 420;

        return GestureDetector(
          onTap: () async {
            final Uri url = Uri.parse('https://github.com/VIPIN99-AI');
            if (!await launchUrl(url)) {
              throw Exception('Could not launch $url');
            }
          },
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Surrounding area in black with a soft glow
                  Container(
                    width: containerSize,
                    height: containerSize,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 2, 2, 2),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(
                            255,
                            2,
                            2,
                            2,
                          ).withOpacity(0.05),
                          blurRadius: 5,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                  // Backdrop filter for a smooth transition
                  ClipOval(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 10.1),
                      child: Container(
                        width: containerSize,
                        height: containerSize,
                        color: const Color.fromARGB(
                          255,
                          7,
                          7,
                          7,
                        ).withOpacity(0.2),
                      ),
                    ),
                  ),
                  // The Profile Image with a fade-to-black bottom
                  ClipOval(
                    child: ShaderMask(
                      shaderCallback: (rect) {
                        return const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black,
                            Colors.black,
                            Colors.transparent,
                          ],
                          stops: [0.0, 0.7, 1.0],
                        ).createShader(rect);
                      },
                      blendMode: BlendMode.dstIn,
                      child: Image.asset(
                        'assets/images/profile_image.png',
                        width: imageSize,
                        height: imageSize,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialIcon(IconData icon, {VoidCallback? onPressed}) {
    return IconButton(
      icon: FaIcon(icon, color: Colors.white70, size: 24),
      onPressed: onPressed ?? () {},
      hoverColor: Colors.white10,
    );
  }

  Widget _buildAboutSection(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('01.', 'About Me'),
        const SizedBox(height: 40),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hello! My name is VIPIN and I enjoy creating things that live on the internet. My interest in mobile development started back in 2018 when I decided to try editing custom Tumblr themes — turns out hacking together a custom reblog button taught me a lot about HTML & CSS!',
                    style: TextStyle(
                      color: Color.fromARGB(255, 249, 249, 249),
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Fast-forward to today, and I’ve had the privilege of working at an advertising agency, a start-up, a huge corporation, and a student-led design studio.',
                    style: TextStyle(
                      color: Color(0xFF8892B0),
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Here are a few technologies I’ve been working with recently:',
                    style: TextStyle(
                      color: Color(0xFF8892B0),
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 40,
                    runSpacing: 10,
                    children: [
                      _buildTechItem('Flutter'),
                      _buildTechItem('Dart'),
                      _buildTechItem('Firebase'),
                      _buildTechItem('Node.js'),
                    ],
                  ),
                ],
              ),
            ),
            // if (isDesktop)
            // Expanded(
            //   flex: 2,
            //   child: Center(
            //     child: Container(
            //       width: 300,
            //       height: 300,
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(10),
            //         border: Border.all(
            //           color: const Color(0xFF64FFDA),
            //           width: 2,
            //         ),
            //         boxShadow: [
            //           BoxShadow(
            //             color: const Color(0xFF64FFDA).withOpacity(0.1),
            //             blurRadius: 20,
            //             offset: const Offset(10, 10),
            //           ),
            //         ],
            //       ),
            //       // child: ClipRRect(
            //       //   borderRadius: BorderRadius.circular(8),
            //       //   child: Image.asset(
            //       //     'assets/images/profile_image.png',
            //       //     fit: BoxFit.cover,
            //       //   ),
            //       // ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ],
    );
  }

  Widget _buildTechItem(String name) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.arrow_right,
          color: Color.fromARGB(255, 255, 172, 100),
          size: 20,
        ),
        Text(
          name,
          style: const TextStyle(
            color: Color(0xFF8892B0),
            fontSize: 16,
            fontFamily: 'monospace',
          ),
        ),
      ],
    );
  }

  Widget _buildServicesSection(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('02.', 'Services'),
        const SizedBox(height: 40),
        GridView.count(
          crossAxisCount: isDesktop ? 3 : 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: isDesktop ? 1.0 : 1.5,
          mainAxisSpacing: 24,
          crossAxisSpacing: 24,
          children: [
            _buildSkillCard(
              Icons.phone_android,
              'Mobile Development',
              'Building cross-platform mobile applications with Flutter that run smoothly on iOS and Android.',
            ),
            _buildSkillCard(
              Icons.web,
              'Web Development',
              'Creating responsive and performant web applications using Flutter Web and modern web technologies.',
            ),
            _buildSkillCard(
              Icons.cloud,
              'Backend Integration',
              'Integrating secure and scalable backends using Firebase, REST APIs, and GraphQL.',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkillCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 39, 38, 38),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: const Color.fromARGB(255, 247, 248, 248)),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFCCD6F6),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF8892B0),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectsSection(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('03.', 'Some Things I’ve Built'),
        const SizedBox(height: 40),
        _buildProjectItem(
          isDesktop: isDesktop,
          title: 'E-Commerce App',
          description:
              'A feature-rich e-commerce mobile application built with Flutter. It includes user authentication, product catalog, shopping cart, and payment gateway integration.',
          techStack: ['Flutter', 'Firebase', 'Stripe'],
          alignment: Alignment.centerLeft,
        ),
        const SizedBox(height: 60),
        _buildProjectItem(
          isDesktop: isDesktop,
          title: 'Task Management Tool',
          description:
              'A productivity tool for managing daily tasks and projects. Features include real-time sync, collaborative lists, and progress tracking.',
          techStack: ['Flutter', 'Hive', 'Provider'],
          alignment: Alignment.centerRight,
        ),
        const SizedBox(height: 60),
        _buildProjectItem(
          isDesktop: isDesktop,
          title: 'Social Media Dashboard',
          description:
              'A web-based dashboard for analytics and social media management. visualize data with charts and manage multiple accounts.',
          techStack: ['Flutter Web', 'Chart.js', 'REST API'],
          alignment: Alignment.centerLeft,
        ),
      ],
    );
  }

  Widget _buildProjectItem({
    required bool isDesktop,
    required String title,
    required String description,
    required List<String> techStack,
    required Alignment alignment,
  }) {
    // Simplifying layout for demo
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 38, 38, 38),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Featured Project',
            style: TextStyle(
              color: const Color.fromARGB(255, 245, 248, 247),
              fontSize: 14,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFCCD6F6),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF8892B0),
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            children: techStack
                .map(
                  (tech) => Text(
                    tech,
                    style: TextStyle(
                      color: const Color(0xFF8892B0), // Or monospace color
                      fontSize: 14,
                      fontFamily: 'monospace',
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          const Icon(Icons.open_in_new, color: Color(0xFFCCD6F6)),
        ],
      ),
    );
  }

  Widget _buildContactSection(bool isDesktop) {
    return Column(
      children: [
        const Text(
          '04. What’s Next?',
          style: TextStyle(
            color: Color.fromARGB(255, 250, 251, 251),
            fontSize: 16,
            fontFamily: 'monospace',
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Get In Touch',
          style: TextStyle(
            color: Color(0xFFCCD6F6),
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: const Text(
            'Although I’m currently looking for any new opportunities, my inbox is always open. Whether you have a question or just want to say hi, I’ll try my best to get back to you!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8892B0),
              fontSize: 18,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 50),
        OutlinedButton(
          onPressed: () {
            // mailto launch
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 248, 249, 249),
            side: const BorderSide(
              color: Color.fromARGB(255, 252, 252, 252),
              width: 2,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
          ),
          child: const Text('Say Hello'),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Center(
        child: Text(
          'Built with Flutter by VIPIN',
          style: TextStyle(
            color: Color(0xFF8892B0),
            fontFamily: 'monospace',
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String number, String title) {
    return Row(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Color.fromARGB(255, 248, 249, 249),
            fontSize: 24,
            fontFamily: 'monospace',
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFFCCD6F6),
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(child: Container(height: 1, color: const Color(0xFF233554))),
      ],
    );
  }
}
