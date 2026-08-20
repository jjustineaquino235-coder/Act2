import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.grey,
        fontFamily: 'Roboto',
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final String fullName = "Aquino, Justine Lamberto L.";
  final String nickname = "Tin";
  final String age = "23";
  final String birthday = "June 4, 2003";
  final String address = "Brgy. San Isidro, Cabuyao, Laguna";
  final String hobby = "Playing volleyball and drawing portraits";
  final String motto = "Kung saan nga masarap, babalik-balikan";
  final String course = "BS Information Technology";
  final String yearLevel = "3rd Year";
  final String section = "3IT-A";

  final String favoriteSubject = "web designing and building UI/UX";
  final String programmingLanguage = "HTML, CSS, JavaScript, dart, and flutter";
  final String technicalSkill = "UI Design";

  int tapCount = 0;

  final Color bgColor = Colors.black;
  final Color headerColor = const Color(0xFF2C2C2C);
  final Color cardColor = const Color(0xFF1A1A1A);
  final Color textColor = Colors.white;
  final Color subTextColor = Colors.grey[400]!;

  void _poke() {
    setState(() {
      tapCount = tapCount + 1;
    });
  }

  void _resetTaps() {
    setState(() {
      tapCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text("My Student Profile"),
        centerTitle: true,
        backgroundColor: headerColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildSectionCard(
              title: "Personal Information",
              child: Column(
                children: [
                  _infoRow(Icons.badge, "Full Name", fullName),
                  _buildDivider(),
                  _infoRow(Icons.face, "Nickname", nickname),
                  _buildDivider(),
                  _infoRow(Icons.cake, "Age", age),
                  _buildDivider(),
                  _infoRow(Icons.calendar_today, "Birthday", birthday),
                  _buildDivider(),
                  _infoRow(Icons.home, "Address", address),
                  _buildDivider(),
                  _infoRow(Icons.sports_esports, "Hobby", hobby),
                  _buildDivider(),
                  _infoRow(Icons.format_quote, "Motto", motto),
                  _buildDivider(),
                  _infoRow(Icons.school, "Course/Program", course),
                  _buildDivider(),
                  _infoRow(Icons.grade, "Year Level", yearLevel),
                  _buildDivider(),
                  _infoRow(Icons.groups, "Section", section),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              title: "Academic Information",
              child: Column(
                children: [
                  _infoRow(Icons.star, "Favorite Subject", favoriteSubject),
                  _buildDivider(),
                  _infoRow(Icons.code, "Programming Language", programmingLanguage),
                  _buildDivider(),
                  _infoRow(Icons.build, "Technical Skill", technicalSkill),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildActionButtons(),
            const SizedBox(height: 8),
            if (tapCount > 0)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "You poke Justine $tapCount time(s)!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: subTextColor),
                ),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(color: Colors.grey[700]);
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: headerColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 55,
            backgroundImage: AssetImage('assets/images/pictureee.jpg'),
          ),
          const SizedBox(height: 12),
          Text(
            fullName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            "$course - $yearLevel",
            style: TextStyle(color: subTextColor, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Card(
      elevation: 3,
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: child,
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.white),
      title: Text(
        label,
        style: TextStyle(fontSize: 12, color: subTextColor),
      ),
      subtitle: Text(
        value,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: textColor),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: _poke,
          icon: const Icon(Icons.touch_app),
          label: const Text("Poke"),
          style: ElevatedButton.styleFrom(
            backgroundColor: headerColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
        const SizedBox(width: 12),
        TextButton.icon(
          onPressed: _resetTaps,
          icon: const Icon(Icons.refresh, color: Colors.white),
          label: const Text("Reset", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}