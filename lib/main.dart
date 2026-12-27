import 'package:flutter/material.dart';

void main() {
  runApp(const ABCreativeAgency());
}

class ABCreativeAgency extends StatelessWidget {
  const ABCreativeAgency({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AB Creative Agency',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080D18),
        primaryColor: const Color(0xFF087CFF),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF087CFF),
          secondary: Color(0xFF00A6FF),
          surface: Color(0xFF111B2D),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> services = const [
    'تصميم جرافيك',
    'تصميم لوجوهات',
    'هوية بصرية',
    'إدارة صفحات السوشيال ميديا',
    'إعلانات ممولة',
    'تصوير فوتوغرافي',
    'تصوير فيديو',
    'مونتاج',
    'موشن جرافيك',
    'تصميم وبرمجة مواقع',
    'صناعة محتوى',
    'طباعة ودعاية',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF080D18),
          title: const Text(
            'AB CREATIVE AGENCY',
            style: TextStyle(
              color: Color(0xFF168BFF),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 25),
              const Icon(
                Icons.auto_awesome,
                size: 75,
                color: Color(0xFF168BFF),
              ),
              const SizedBox(height: 18),
              const Text(
                'AB CREATIVE AGENCY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'YOUR VISION. OUR CREATIVITY.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF168BFF),
                  fontSize: 14,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'نحوّل أفكارك لرؤية إبداعية تسيب أثر.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'بنقدم حلول متكاملة في التسويق الرقمي والتصميم وصناعة المحتوى والإنتاج المرئي، وبنساعد علامتك التجارية تبني حضور قوي ومميز.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  height: 1.8,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                'خدماتنا',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF168BFF),
                ),
              ),
              const SizedBox(height: 15),
              ...services.map(
                (service) => Card(
                  color: const Color(0xFF111B2D),
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF168BFF),
                    ),
                    title: Text(service),
                    trailing: const Icon(Icons.arrow_back_ios, size: 15),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat),
                label: const Text('اطلب خدمتك الآن'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF087CFF),
                  padding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 15),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.phone),
                label: const Text('تواصل معنا: 01005386871'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'AB Creative Agency © 2026',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}