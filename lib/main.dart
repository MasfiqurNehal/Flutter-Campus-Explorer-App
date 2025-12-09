import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class CampusExplorerApp extends StatelessWidget {
  const CampusExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Explorer App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => MainScreen(),
        '/details': (context) => FacilityDetailsPage(),
        '/settings': (context) => DummyPage(title: 'Settings'),
        '/logout': (context) => DummyPage(title: 'Logout'),
      },
    );
  }
}

// Backwards-compatible wrapper expected by some tests/examples
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CampusExplorerApp();
  }
}

// Main Screen with Bottom Navigation
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [HomePage(), StudentsPage(), AboutUsPage()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Campus Explorer')),
      drawer: AppDrawer(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Students'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About Us'),
        ],
      ),
    );
  }
}

// Drawer Widget
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Campus Explorer',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Students'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('About Us'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings');
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/logout');
            },
          ),
        ],
      ),
    );
  }
}

// ---------------- Home Page ----------------
class HomePage extends StatelessWidget {
  final List<Map<String, String>> facilities = [
    {'name': 'Library', 'image': 'assets/images/library.jpg'},
    {'name': 'Cafeteria', 'image': 'assets/images/cafeteria.jpg'},
    {'name': 'Playground', 'image': 'assets/images/playground.jpg'},
    {'name': 'Classrooms', 'image': 'assets/images/classrooms.jpg'},
    {'name': 'Labs', 'image': 'assets/images/labs.jpg'},
    {'name': 'Auditorium', 'image': 'assets/images/auditorium.jpg'},
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: facilities.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              '/details',
              arguments: facilities[index],
            );
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    facilities[index]['image']!,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    facilities[index]['name']!,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Facility Details Page
class FacilityDetailsPage extends StatelessWidget {
  const FacilityDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, String> facility =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    return Scaffold(
      appBar: AppBar(title: Text(facility['name']!)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            facility['image']!,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              '${facility['name']} is an important part of our campus facilities. It provides essential services for students and faculty.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Students Page ----------------
class StudentsPage extends StatelessWidget {
  final List<Map<String, String>> students = [
    {
      'name': 'Masfiqur Nehal',
      'department': 'Computer Science',
      'image': 'assets/images/student.jpg',
    },
    ...List.generate(
      10,
      (index) => {
        'name': 'Student ${index + 1}',
        'department': 'CSE',
        'image': 'assets/images/student.jpg',
      },
    ),
  ];

  StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: students.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(students[index]['image']!),
          ),
          title: Text(students[index]['name']!),
          subtitle: Text(students[index]['department']!),
        );
      },
    );
  }
}

// ---------------- About Us Page ----------------
class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),
          SizedBox(height: 20),
          Text(
            'Md. Masfiqur Rahman Nehal',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Dept. of Computer Science & Engineering',
            style: TextStyle(fontSize: 18),
          ),
          Text(
            'Daffodil International University',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}

// ---------------- Dummy Pages ----------------
class DummyPage extends StatelessWidget {
  final String title;
  const DummyPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('$title Page (Dummy)', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
