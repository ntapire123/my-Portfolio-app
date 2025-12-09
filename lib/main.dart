import 'package:flutter/material.dart';

void main() {
  runApp(const PersonalProfileApp());
}

class PersonalProfileApp extends StatelessWidget {
  const PersonalProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Use LayoutBuilder to get the available width
            bool isTablet = constraints.maxWidth > 600;

            return ListView(
              children: [
                _buildProfileHeader(isTablet),
                const SizedBox(height: 20),
                if (isTablet)
                  // On tablets, show Bio and Skills side-by-side
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildBioCard()),
                        const SizedBox(width: 20),
                        Expanded(child: _buildSkillsCard()),
                      ],
                    ),
                  )
                else
                  // On phones, stack them vertically
                  Column(
                    children: [
                      _buildBioCard(),
                      const SizedBox(height: 20),
                      _buildSkillsCard(),
                    ],
                  ),
                const SizedBox(height: 20),
                _buildContactCard(isTablet),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isTablet) {
    final double avatarRadius = isTablet ? 80 : 60;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.lightBlueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: avatarRadius,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: avatarRadius - 5,
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your Name',
            style: TextStyle(
              fontSize: isTablet ? 32 : 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Flutter Developer & UI/UX Enthusiast',
            style: TextStyle(
              fontSize: isTablet ? 18 : 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBioCard() {
    return Padding(
      // On phones, add horizontal padding. On tablets, it's handled by the parent Row.
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.person_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    'About Me',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'A passionate developer with a love for creating beautiful, intuitive, and high-performance mobile applications. I thrive on solving complex problems and turning ideas into reality. Currently focusing on mastering the Flutter ecosystem.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    'Skills & Interests',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  _buildSkillChip(Icons.phone_android, 'Flutter'),
                  _buildSkillChip(Icons.code, 'Dart'),
                  _buildSkillChip(Icons.draw, 'UI/UX Design'),
                  _buildSkillChip(Icons.storage, 'Firebase'),
                  _buildSkillChip(Icons.http, 'REST APIs'),
                  _buildSkillChip(Icons.data_object, 'Databases'),
                  _buildSkillChip(Icons.bug_report, 'Testing'),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillChip(IconData icon, String label) {
    return Chip(
      avatar: Icon(icon, color: Colors.blue),
      label: Text(label),
      backgroundColor: Colors.blue.shade50,
      side: BorderSide(color: Colors.blue.shade100),
    );
  }

  Widget _buildContactCard(bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.connect_without_contact, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    'Get in Touch',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Use Wrap for contact buttons to handle different screen sizes gracefully
              Wrap(
                alignment: WrapAlignment.spaceEvenly,
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      print('Email button pressed');
                    },
                    icon: const Icon(Icons.email),
                    label: const Text('Email'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      print('Phone button pressed');
                    },
                    icon: const Icon(Icons.phone),
                    label: const Text('Phone'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      print('LinkedIn button pressed');
                    },
                    icon: const Icon(Icons.link),
                    label: const Text('LinkedIn'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}