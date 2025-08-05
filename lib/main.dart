import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seed Awareness Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      supportedLocales: const [
        Locale('en', 'US'), // English
        Locale('hi', 'IN'), // Hindi
        Locale('te', 'IN'), // Telugu
      ],
      home: const SplashScreen(),
    );
  }
}

// 🌱 SPLASH SCREEN
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/seed_logo.png',
              height: 150,
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.eco, size: 100, color: Colors.green),
            ),
            const SizedBox(height: 20),
            const Text(
              'Seed Awareness Test for Farmers',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Empowering Farmers with Knowledge',
              style: TextStyle(fontSize: 16, color: Colors.green),
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(color: Colors.green),
          ],
        ),
      ),
    );
  }
}

// 🔐 LOGIN PAGE
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

  void _login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  void _signUp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignUpPage()),
    );
  }

  void _guestLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text('Seed Awareness Test for Farmers'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Image.asset(
              'assets/images/farmer_login.jpg',
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                Container(
                  height: 180,
                  color: Colors.green[100],
                  child: const Icon(Icons.agriculture, size: 100, color: Colors.green),
                ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Login to continue",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value!;
                    });
                  },
                  activeColor: Colors.green,
                ),
                const Text("Remember me"),
                const Spacer(),
                TextButton(
                  onPressed: () {}, 
                  child: const Text("Forgot Password?")
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _login,
              icon: const Icon(Icons.login),
              label: const Text("Login"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _guestLogin,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text("Continue as Guest"),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _signUp,
              child: const Text("Don't have an account? Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}

// 📝 SIGN UP PAGE
class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Up"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text("Create a New Account", 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              decoration: const InputDecoration(
                labelText: "Full Name", 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: "Phone Number", 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone)),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: "Email", 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email)),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password", 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock)),
            ),
            const SizedBox(height: 12),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Confirm Password", 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock_outline)),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Register"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 📊 DASHBOARD PAGE
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _pages = const [
    DashboardHome(),
    SeedTestPage(),
    SeedQualityPage(),
    SeedPricePage(),
    AwarenessMaterialPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seed Awareness Dashboard"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.help),
            onPressed: () {},
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'Seed Test',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.verified),
            label: 'Quality',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_rupee),
            label: 'Prices',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Resources',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// 🏠 DASHBOARD HOME
class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Welcome, Farmer!",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Today's farming tips and updates",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          
          // Weather and advisory card
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.wb_sunny, size: 50, color: Colors.orange),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Weather Advisory",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Sunny with 10% chance of rain. Good for sowing wheat.",
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[50],
                            foregroundColor: Colors.orange,
                          ),
                          child: const Text("View Full Forecast"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          
          // Quick access grid
          const Text(
            "Quick Access",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              _buildDashboardCard(
                context, 
                Icons.quiz, 
                "Seed Test", 
                Colors.purple, 
                () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SeedTestPage()))
              ),
              _buildDashboardCard(
                context, 
                Icons.verified, 
                "Seed Quality", 
                Colors.blue, 
                () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SeedQualityPage()))
              ),
              _buildDashboardCard(
                context, 
                Icons.currency_rupee, 
                "Seed Prices", 
                Colors.green, 
                () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SeedPricePage()))
              ),
              _buildDashboardCard(
                context, 
                Icons.menu_book, 
                "Resources", 
                Colors.orange, 
                () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AwarenessMaterialPage()))
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Recent test results
          const Text(
            "Recent Test Results",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DataTable(
            columns: const [
              DataColumn(label: Text("Crop")),
              DataColumn(label: Text("Date")),
              DataColumn(label: Text("Score")),
            ],
            rows: const [
              DataRow(cells: [
                DataCell(Text("Wheat")),
                DataCell(Text("12 Oct 2023")),
                DataCell(Text("85%", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
              ]),
              DataRow(cells: [
                DataCell(Text("Rice")),
                DataCell(Text("5 Oct 2023")),
                DataCell(Text("72%", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))),
              ]),
              DataRow(cells: [
                DataCell(Text("Cotton")),
                DataCell(Text("28 Sep 2023")),
                DataCell(Text("90%", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
              ]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, IconData icon, String title, Color color, VoidCallback onTap) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🧪 SEED TEST PAGE
class SeedTestPage extends StatefulWidget {
  const SeedTestPage({super.key});

  @override
  State<SeedTestPage> createState() => _SeedTestPageState();
}

class _SeedTestPageState extends State<SeedTestPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is the ideal germination rate for certified seeds?',
      'options': ['60-70%', '75-85%', '85-95%', '95-100%'],
      'correctIndex': 2,
      'image': 'assets/images/germination.jpg'
    },
    {
      'question': 'Which of these is a characteristic of quality seeds?',
      'options': [
        'Discolored seeds',
        'Uniform size and shape',
        'Musty odor',
        'Damaged seed coat'
      ],
      'correctIndex': 1,
      'image': 'assets/images/seed_quality.jpg'
    },
    {
      'question': 'How should seeds be stored for long-term preservation?',
      'options': [
        'In open containers',
        'In humid conditions',
        'In airtight containers in cool place',
        'In direct sunlight'
      ],
      'correctIndex': 2,
      'image': 'assets/images/seed_storage.jpg'
    },
    {
      'question': 'What does the blue color indicate in certified seeds?',
      'options': [
        'Fungicide treatment',
        'Genetic modification',
        'Organic certification',
        'Quality certification'
      ],
      'correctIndex': 3,
      'image': 'assets/images/blue_seeds.jpg'
    },
  ];
  List<int?> _selectedAnswers = [];

  @override
  void initState() {
    super.initState();
    _selectedAnswers = List.filled(_questions.length, null);
  }

  void _answerQuestion(int answerIndex) {
    setState(() {
      _selectedAnswers[_currentQuestionIndex] = answerIndex;
      if (answerIndex == _questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      // Show results
      _showResults();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  void _showResults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Test Results"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Your Score: $_score/${_questions.length}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              _score == _questions.length
                  ? "Excellent! You have perfect knowledge of seed quality!"
                  : _score >= _questions.length / 2
                      ? "Good job! You have decent knowledge of seed quality."
                      : "You need to improve your knowledge of seed quality.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: _score / _questions.length,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
              minHeight: 10,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0;
                _score = 0;
                _selectedAnswers = List.filled(_questions.length, null);
              });
            },
            child: const Text("Retake Test"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seed Awareness Test"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
              minHeight: 10,
            ),
            const SizedBox(height: 20),
            Text(
              "Question ${_currentQuestionIndex + 1}/${_questions.length}",
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              currentQuestion['question'],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // Question image
            Center(
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[200],
                ),
                child: Image.asset(
                  currentQuestion['image'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Center(child: Icon(Icons.image, size: 60, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Options
            Expanded(
              child: ListView.separated(
                itemCount: currentQuestion['options'].length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final isSelected = _selectedAnswers[_currentQuestionIndex] == index;
                  final isCorrect = index == currentQuestion['correctIndex'];
                  
                  return Card(
                    color: isSelected
                        ? (isCorrect ? Colors.green[50] : Colors.red[50])
                        : null,
                    child: ListTile(
                      leading: Radio(
                        value: index,
                        groupValue: _selectedAnswers[_currentQuestionIndex],
                        onChanged: (value) => _answerQuestion(value!),
                        activeColor: Colors.green,
                      ),
                      title: Text(currentQuestion['options'][index]),
                      trailing: isSelected
                          ? Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect ? Colors.green : Colors.red,
                            )
                          : null,
                      onTap: () => _answerQuestion(index),
                    ),
                  );
                },
              ),
            ),
            
            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: _previousQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Previous"),
                ),
                ElevatedButton(
                  onPressed: _selectedAnswers[_currentQuestionIndex] == null ? null : _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    _currentQuestionIndex == _questions.length - 1
                        ? "Finish Test"
                        : "Next Question",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 📈 SEED QUALITY PAGE
class SeedQualityPage extends StatelessWidget {
  const SeedQualityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seed Quality Information"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Seed Quality Parameters",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // Germination Rate
            _buildQualityCard(
              title: "Germination Rate",
              value: 92,
              idealRange: "85-95%",
              description: "Percentage of seeds that sprout under ideal conditions",
              color: Colors.green,
            ),
            
            // Purity Percentage
            _buildQualityCard(
              title: "Purity Percentage",
              value: 98,
              idealRange: "97-99%",
              description: "Percentage of pure seeds in the sample",
              color: Colors.blue,
            ),
            
            // Moisture Content
            _buildQualityCard(
              title: "Moisture Content",
              value: 9,
              idealRange: "8-12%",
              description: "Optimal moisture level for seed storage",
              color: Colors.orange,
            ),
            
            // Vigor Index
            _buildQualityCard(
              title: "Vigor Index",
              value: 85,
              idealRange: "80-90%",
              description: "Measure of seed strength and growth potential",
              color: Colors.purple,
            ),
            
            const SizedBox(height: 20),
            const Text(
              "Certified vs Non-certified Seeds",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DataTable(
              columns: const [
                DataColumn(label: Text("Parameter")),
                DataColumn(label: Text("Certified")),
                DataColumn(label: Text("Non-certified")),
              ],
              rows: const [
                DataRow(cells: [
                  DataCell(Text("Purity")),
                  DataCell(Text("98-99%")),
                  DataCell(Text("85-95%")),
                ]),
                DataRow(cells: [
                  DataCell(Text("Germination")),
                  DataCell(Text("90-95%")),
                  DataCell(Text("70-85%")),
                ]),
                DataRow(cells: [
                  DataCell(Text("Disease Free")),
                  DataCell(Text("Yes")),
                  DataCell(Text("No")),
                ]),
                DataRow(cells: [
                  DataCell(Text("Yield Potential")),
                  DataCell(Text("High")),
                  DataCell(Text("Variable")),
                ]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQualityCard({
    required String title,
    required int value,
    required String idealRange,
    required String description,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Chip(
                  label: Text("Ideal: $idealRange"),
                  backgroundColor: color.withOpacity(0.1),
                  labelStyle: TextStyle(color: color),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(description),
            const SizedBox(height: 15),
            Stack(
              children: [
                LinearProgressIndicator(
                  value: value / 100,
                  backgroundColor: Colors.grey[200],
                  color: color,
                  minHeight: 20,
                  borderRadius: BorderRadius.circular(10),
                ),
                Positioned(
                  left: 10,
                  top: 2,
                  child: Text(
                    "$value%",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 🛒 SEED PRICE PAGE
class SeedPricePage extends StatefulWidget {
  const SeedPricePage({super.key});

  @override
  State<SeedPricePage> createState() => _SeedPricePageState();
}

class _SeedPricePageState extends State<SeedPricePage> {
  String _selectedCrop = "Wheat";
  String _selectedState = "Punjab";
  final List<String> _crops = ["Wheat", "Rice", "Cotton", "Maize", "Soybean"];
  final List<String> _states = ["Punjab", "Haryana", "Uttar Pradesh", "Madhya Pradesh", "Maharashtra"];
  
  final List<Map<String, dynamic>> _seedPrices = [
    {
      "crop": "Wheat",
      "variety": "HD 3086",
      "price": 2400,
      "unit": "50kg",
      "state": "Punjab",
      "trend": "up"
    },
    {
      "crop": "Wheat",
      "variety": "PBW 725",
      "price": 2200,
      "unit": "50kg",
      "state": "Punjab",
      "trend": "stable"
    },
    {
      "crop": "Rice",
      "variety": "Pusa Basmati 1509",
      "price": 3500,
      "unit": "50kg",
      "state": "Haryana",
      "trend": "down"
    },
    {
      "crop": "Rice",
      "variety": "PR 126",
      "price": 1800,
      "unit": "50kg",
      "state": "Uttar Pradesh",
      "trend": "stable"
    },
    {
      "crop": "Cotton",
      "variety": "F 1861",
      "price": 850,
      "unit": "450g",
      "state": "Maharashtra",
      "trend": "up"
    },
    {
      "crop": "Maize",
      "variety": "Pioneer 3396",
      "price": 1700,
      "unit": "5kg",
      "state": "Madhya Pradesh",
      "trend": "stable"
    },
  ];

  List<Map<String, dynamic>> get _filteredPrices {
    return _seedPrices.where((price) {
      return price["crop"] == _selectedCrop && price["state"] == _selectedState;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seed Price Information"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.filter_alt, color: Colors.green),
                      const SizedBox(width: 10),
                      const Text(
                        "Filters:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCrop,
                          items: _crops.map((crop) {
                            return DropdownMenuItem(
                              value: crop,
                              child: Text(crop),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCrop = value!;
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Select Crop",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedState,
                          items: _states.map((state) {
                            return DropdownMenuItem(
                              value: state,
                              child: Text(state),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedState = value!;
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Select State",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredPrices.length,
              itemBuilder: (context, index) {
                final price = _filteredPrices[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          price["crop"][0],
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                      ),
                    ),
                    title: Text(price["variety"]),
                    subtitle: Text("${price["price"]} ₹ per ${price["unit"]}"),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          price["trend"] == "up" 
                            ? Icons.arrow_upward 
                            : price["trend"] == "down"
                              ? Icons.arrow_downward
                              : Icons.arrow_forward,
                          color: price["trend"] == "up" 
                            ? Colors.green 
                            : price["trend"] == "down"
                              ? Colors.red
                              : Colors.grey,
                        ),
                        Text(
                          price["trend"] == "up" ? "Increasing" : price["trend"] == "down" ? "Decreasing" : "Stable",
                          style: TextStyle(
                            color: price["trend"] == "up" 
                              ? Colors.green 
                              : price["trend"] == "down"
                                ? Colors.red
                                : Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Price Alert"),
              content: const Text("Get notified when seed prices change for your selected crops"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Set Alert"),
                ),
              ],
            ),
          );
        },
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: const Icon(Icons.notifications_active),
      ),
    );
  }
}

// 📚 AWARENESS MATERIAL PAGE
class AwarenessMaterialPage extends StatefulWidget {
  const AwarenessMaterialPage({super.key});

  @override
  State<AwarenessMaterialPage> createState() => _AwarenessMaterialPageState();
}

class _AwarenessMaterialPageState extends State<AwarenessMaterialPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedLanguage = "English";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Awareness Material"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.article), text: "Articles"),
            Tab(icon: Icon(Icons.image), text: "Images"),
            Tab(icon: Icon(Icons.video_library), text: "Videos"),
          ],
        ),
        actions: [
          DropdownButton<String>(
            value: _selectedLanguage,
            items: const [
              DropdownMenuItem(value: "English", child: Text("English")),
              DropdownMenuItem(value: "Hindi", child: Text("हिंदी")),
              DropdownMenuItem(value: "Telugu", child: Text("తెలుగు")),
            ],
            onChanged: (value) {
              setState(() {
                _selectedLanguage = value!;
              });
            },
            dropdownColor: Colors.white,
            underline: const SizedBox(),
            icon: const Icon(Icons.language, color: Colors.white),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Articles Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              AwarenessCard(
                title: "How to Identify Quality Seeds",
                content: "Quality seeds are essential for a good harvest. Look for uniform size, shape, and color. Certified seeds have official tags and are treated with fungicides.",
              ),
              AwarenessCard(
                title: "Seed Storage Best Practices",
                content: "Store seeds in cool, dry places in airtight containers. Maintain moisture levels below 12% to prevent fungal growth and preserve germination capacity.",
              ),
              AwarenessCard(
                title: "Understanding Seed Certification",
                content: "Certified seeds undergo rigorous testing for germination, purity, and disease resistance. Always look for the certification tag when purchasing seeds.",
              ),
            ],
          ),
          
          // Images Tab
          GridView.count(
            padding: const EdgeInsets.all(16),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              AwarenessImage(title: "Seed Germination", image: "assets/images/germination_stages.jpg"),
              AwarenessImage(title: "Seed Types", image: "assets/images/seed_varieties.jpg"),
              AwarenessImage(title: "Certified Seeds", image: "assets/images/certified_seeds.jpg"),
              AwarenessImage(title: "Storage Methods", image: "assets/images/seed_storage.jpg"),
            ],
          ),
          
          // Videos Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              VideoCard(
                title: "Seed Quality Testing",
                duration: "8:24",
              ),
              VideoCard(
                title: "How to Select Seeds for Your Farm",
                duration: "12:45",
              ),
              VideoCard(
                title: "Understanding Seed Labels",
                duration: "6:17",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AwarenessCard extends StatelessWidget {
  final String title;
  final String content;
  
  const AwarenessCard({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(content),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AwarenessImage extends StatelessWidget {
  final String title;
  final String image;
  
  const AwarenessImage({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class VideoCard extends StatelessWidget {
  final String title;
  final String duration;
  
  const VideoCard({
    super.key,
    required this.title,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
                child: const Icon(Icons.play_circle_fill, size: 60, color: Colors.white),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  color: Colors.black54,
                  child: Text(
                    duration,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ⚙️ SETTINGS PAGE
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedLanguage = "English";
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Account Settings",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile Information"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Test History"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(),
          
          const Text(
            "App Settings",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("Language"),
            subtitle: Text(_selectedLanguage),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Select Language"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildLanguageOption("English"),
                      _buildLanguageOption("Hindi"),
                      _buildLanguageOption("Telugu"),
                    ],
                  ),
                ),
              );
            },
          ),
          SwitchListTile(
            title: const Text("Enable Notifications"),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            secondary: const Icon(Icons.notifications),
          ),
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: _darkModeEnabled,
            onChanged: (value) {
              setState(() {
                _darkModeEnabled = value;
              });
            },
            secondary: const Icon(Icons.dark_mode),
          ),
          const Divider(),
          
          const Text(
            "Support",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text("Help & FAQ"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.feedback),
            title: const Text("Send Feedback"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.contact_support),
            title: const Text("Contact Us"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(),
          
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text("App Version 1.0.0"),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Logout"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String language) {
    return ListTile(
      title: Text(language),
      trailing: _selectedLanguage == language
          ? const Icon(Icons.check, color: Colors.green)
          : null,
      onTap: () {
        setState(() {
          _selectedLanguage = language;
        });
        Navigator.pop(context);
      },
    );
  }
}