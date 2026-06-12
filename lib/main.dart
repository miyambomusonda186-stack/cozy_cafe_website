// lib/main.dart - FIXED VERSION (no parameter errors)
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

void main() {
  runApp(const CozyCafeWebsite());
}

class CozyCafeWebsite extends StatelessWidget {
  const CozyCafeWebsite({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Cozy Café',
      debugShowCheckedModeBanner: false,
      home: CafeHomePage(),
    );
  }
}

class CafeHomePage extends StatefulWidget {
  const CafeHomePage({super.key});

  @override
  State<CafeHomePage> createState() => _CafeHomePageState();
}

class _CafeHomePageState extends State<CafeHomePage> with TickerProviderStateMixin {
  int _currentIndex = 0;
  bool _isDarkMode = false;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  final List<Widget> _pages = const [
    HomePage(),
    MenuPage(),
    AboutPage(),
    ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDarkMode ? _darkTheme : _lightTheme,
      home: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9B59B6).withOpacity(0.15),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: _isDarkMode ? const Color(0xFF2D1B2E) : const Color(0xFFFFF8F0),
            selectedItemColor: _isDarkMode ? const Color(0xFFD4B8D4) : const Color(0xFF9B59B6),
            unselectedItemColor: _isDarkMode ? Colors.grey[500] : const Color(0xFFC8A2C8),
            selectedFontSize: 13,
            unselectedFontSize: 12,
            elevation: 0,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu_outlined), activeIcon: Icon(Icons.restaurant_menu), label: 'Menu'),
              BottomNavigationBarItem(icon: Icon(Icons.favorite_border), activeIcon: Icon(Icons.favorite), label: 'About'),
              BottomNavigationBarItem(icon: Icon(Icons.contact_mail_outlined), activeIcon: Icon(Icons.contact_mail), label: 'Contact'),
            ],
          ),
        ),
        floatingActionButton: AnimatedBuilder(
          animation: _glowController,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9B59B6).withOpacity(0.5 + _glowController.value * 0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: FloatingActionButton.extended(
                onPressed: () {
                  setState(() {
                    _isDarkMode = !_isDarkMode;
                  });
                },
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    key: ValueKey(_isDarkMode),
                  ),
                ),
                label: Text(_isDarkMode ? '☀️ Light Mode' : '🌙 Dark Mode'),
                backgroundColor: _isDarkMode ? const Color(0xFFD4B8D4) : const Color(0xFF9B59B6),
                foregroundColor: _isDarkMode ? const Color(0xFF2D1B2E) : Colors.white,
              ),
            );
          },
        ),
      ),
    );
  }

  final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.purple,
    scaffoldBackgroundColor: const Color(0xFFFFF8F0),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFF8F0),
      foregroundColor: Color(0xFF6B3E7B),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Georgia',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFF6B3E7B),
      ),
    ),
    fontFamily: 'Georgia',
  );

  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.purple,
    scaffoldBackgroundColor: const Color(0xFF1A0B1E),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2D1B2E),
      foregroundColor: Color(0xFFD4B8D4),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Georgia',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFFD4B8D4),
      ),
    ),
    fontFamily: 'Georgia',
  );
}

// ==================== HOME PAGE ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Cozy Café'),
            SizedBox(width: 8),
            Text('✨', style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Image Section
            Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF9B59B6).withOpacity(0.3),
                    const Color(0xFFFFF8F0),
                  ],
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Replace with your image URL or local asset
                  Image.network(
                    'https://images.pexels.com/photos/312418/pexels-photo-312418.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 400,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 400,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [const Color(0xFFD4B8E2), const Color(0xFFFFF8F0)],
                            radius: 0.8,
                          ),
                        ),
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.coffee, size: 80, color: Color(0xFF9B59B6)),
                              SizedBox(height: 16),
                              Text('☕ Warmth in Every Cup 🧸', style: TextStyle(fontSize: 24, color: Color(0xFF6B3E7B))),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    height: 400,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFFFFF8F0).withOpacity(0.9),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 200),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('🌸 Your Cozy Escape Awaits 🌸', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
                            SizedBox(height: 12),
                            Text('Where every sip feels like a warm hug', style: TextStyle(fontSize: 18, color: Color(0xFF8B5D9E), fontStyle: FontStyle.italic)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // FIXED: Using AnimationLimiter with staggered children
            AnimationLimiter(
              child: Column(
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 800),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    horizontalOffset: 0,
                    verticalOffset: 50,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        '💜 A little corner of warmth, sweetness, and coffee magic 🎀',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Color(0xFF7B4B8E)),
                      ),
                    ),
                    SizedBox(height: 48),
                    FeaturedDrinksSection(),
                    SizedBox(height: 48),
                    TestimonialsSection(),
                    SizedBox(height: 48),
                    ReservationFormUI(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ==================== FEATURED DRINKS SECTION ====================
class FeaturedDrinksSection extends StatelessWidget {
  const FeaturedDrinksSection({super.key});

  final List<Map<String, dynamic>> drinks = const [
    {'name': 'Lavender Latte 💜', 'price': '\K40.50', 'desc': 'Calming lavender + smooth espresso', 'emoji': '🌸', 'color': 0xFFD4B8E2},
    {'name': 'Honey Cinnamon ☕', 'price': '\K40.75', 'desc': 'Warm honey + sweet cinnamon', 'emoji': '🍯', 'color': 0xFFE8D5B7},
    {'name': 'Rose Mocha 🌹', 'price': '\K50.25', 'desc': 'Rose-infused dark chocolate', 'emoji': '🌹', 'color': 0xFFF0C0C8},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('✨ Featured Drinks', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
              SizedBox(width: 8),
              Text('☕', style: TextStyle(fontSize: 28)),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Row(
                  children: drinks.asMap().entries.map((entry) => Expanded(
                    child: _buildAnimatedDrinkCard(entry.value, entry.key),
                  )).toList(),
                );
              }
              return Column(
                children: drinks.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildAnimatedDrinkCard(entry.value, entry.key),
                )).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedDrinkCard(Map<String, dynamic> drink, int index) {
    return AnimationConfiguration.synchronized(
      duration: const Duration(milliseconds: 500),
      child: DelayAnimation(
        delay: Duration(milliseconds: index * 150),
        child: ScaleAnimation(
          scale: 0.9,
          curve: Curves.elasticOut,
          child: FadeInAnimation(
            child: _buildDrinkCard(drink),
          ),
        ),
      ),
    );
  }

  Widget _buildDrinkCard(Map<String, dynamic> drink) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: StatefulBuilder(
        builder: (context, setState) {
          bool isHovered = false;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
            child: Card(
              elevation: isHovered ? 15 : 6,
              shadowColor: const Color(0xFF9B59B6).withOpacity(0.3),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(drink['color']).withOpacity(0.3),
                      Colors.white.withOpacity(0.95),
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      TweenAnimationBuilder(
                        tween: Tween<double>(begin: 1, end: 1.1),
                        duration: const Duration(milliseconds: 1500),
                        curve: Curves.easeInOut,
                        builder: (context, double scale, child) {
                          return Transform.scale(
                            scale: scale,
                            child: child,
                          );
                        },
                        child: Text(drink['emoji'], style: const TextStyle(fontSize: 60)),
                      ),
                      const SizedBox(height: 16),
                      Text(drink['name'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
                      const SizedBox(height: 10),
                      Text(drink['desc'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Color(0xFF8B5D9E))),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF9B59B6).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(drink['price'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF9B59B6))),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== TESTIMONIALS SECTION ====================
class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  final List<Map<String, dynamic>> testimonials = const [
    {'name': 'Sophia 💕', 'text': 'The lavender latte changed my life! Such a cozy vibe 🌸', 'rating': 5, 'emoji': '✨'},
    {'name': 'Oliver 🧸', 'text': 'Perfect spot for studying. Warm lighting, great music, amazing coffee.', 'rating': 5, 'emoji': '📚'},
    {'name': 'Chloe 🎀', 'text': 'My go-to café for cute dates! The aesthetic is everything 💜', 'rating': 5, 'emoji': '💕'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('💕 Loved by Our Community', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
              SizedBox(width: 8),
              Text('🌟', style: TextStyle(fontSize: 28)),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  children: testimonials.asMap().entries.map((entry) => Expanded(
                    child: _buildAnimatedTestimonial(entry.value, entry.key),
                  )).toList(),
                );
              }
              return Column(
                children: testimonials.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildAnimatedTestimonial(entry.value, entry.key),
                )).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedTestimonial(Map<String, dynamic> testimonial, int index) {
    return AnimationConfiguration.synchronized(
      duration: const Duration(milliseconds: 600),
      child: DelayAnimation(
        delay: Duration(milliseconds: index * 150),
        child: SlideAnimation(
          horizontalOffset: 0,
          verticalOffset: 30,
          child: FadeInAnimation(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color(0xFFFFF8F0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(testimonial['emoji'], style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) => Icon(
                          Icons.star_rounded,
                          size: 24,
                          color: index < testimonial['rating'] ? const Color(0xFFF4B942) : const Color(0xFFE0C8E8),
                        )),
                      ),
                      const SizedBox(height: 12),
                      Text('"${testimonial['text']}"', textAlign: TextAlign.center, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 14, color: Color(0xFF5C3D6B))),
                      const SizedBox(height: 12),
                      Text('- ${testimonial['name']}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF9B59B6), fontSize: 15)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== RESERVATION FORM ====================
class ReservationFormUI extends StatefulWidget {
  const ReservationFormUI({super.key});

  @override
  State<ReservationFormUI> createState() => _ReservationFormUIState();
}

class _ReservationFormUIState extends State<ReservationFormUI> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedTime;
  final List<String> _timeSlots = ['10:00 AM 🕙', '12:00 PM 🕛', '2:00 PM 🕑', '4:00 PM 🕓', '6:00 PM 🕕'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AnimationConfiguration.synchronized(
        duration: const Duration(milliseconds: 800),
        child: SlideAnimation(
          horizontalOffset: 0,
          verticalOffset: 50,
          child: FadeInAnimation(
            child: Card(
              elevation: 10,
              shadowColor: const Color(0xFF9B59B6).withOpacity(0.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFFAF5), Color(0xFFFFF0F5)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text('📅 Reserve Your Cozy Spot', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
                          SizedBox(width: 8),
                          Text('🧸', style: TextStyle(fontSize: 28)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text('Save your table for a sweet café date 💕', style: TextStyle(fontSize: 14, color: Color(0xFF8B5D9E))),
                      const SizedBox(height: 24),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Your name 🎀',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              validator: (value) => value!.isEmpty ? 'Please enter your name 💕' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Email address 📧',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              validator: (value) => value!.isEmpty || !value.contains('@') ? 'Please enter a valid email 🌸' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Number of guests 👥',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              keyboardType: TextInputType.number,
                              validator: (value) => value!.isEmpty ? 'How many friends? 🧸' : null,
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                labelText: 'Choose time slot ⏰',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              initialValue: _selectedTime,
                              items: _timeSlots.map((slot) => DropdownMenuItem(value: slot, child: Text(slot))).toList(),
                              onChanged: (value) => setState(() => _selectedTime = value),
                              validator: (value) => value == null ? 'Pick a time that works for you 💫' : null,
                            ),
                            const SizedBox(height: 28),
                            ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate() && _selectedTime != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('✨ Reservation confirmed! We can\'t wait to see you! ✨'),
                                      backgroundColor: Color(0xFF9B59B6),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  _formKey.currentState!.reset();
                                  setState(() => _selectedTime = null);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 55),
                                backgroundColor: const Color(0xFF9B59B6),
                                foregroundColor: Colors.white,
                                elevation: 5,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              child: const Text('Request Reservation 🎀', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== MENU PAGE ====================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🍰 Our Sweet Menu')),
      body: AnimationLimiter(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 600),
            childAnimationBuilder: (widget) => SlideAnimation(
              horizontalOffset: 0,
              verticalOffset: 40,
              child: FadeInAnimation(child: widget),
            ),
            children: const [
              Text('Handcrafted with Love 💜', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
              SizedBox(height: 20),
              _MenuCategory(category: '☕ Coffee Dreams', emoji: '☕', items: ['Espresso - \K30', 'Lavender Latte - \K40.75', 'Honey Cinnamon - \K40.75']),
              _MenuCategory(category: '🍵 Tea Time', emoji: '🍵', items: ['Matcha Latte - \K40.75', 'Rose Tea - \K30.50', 'Chai Latte - \K40.50']),
              _MenuCategory(category: '🍰 Sweet Treats', emoji: '🍰', items: ['Lavender Cake - \K50', 'Croissant - \K30.50', 'Brownie - \K30.50']),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuCategory extends StatelessWidget {
  final String category;
  final String emoji;
  final List<String> items;
  const _MenuCategory({required this.category, required this.emoji, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Text(emoji, style: const TextStyle(fontSize: 32)), const SizedBox(width: 12), Text(category, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF9B59B6)))]),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Text('🌸 $item', style: const TextStyle(fontSize: 16, color: Color(0xFF5C3D6B))))),
        ],
      ),
    );
  }
}

// ==================== ABOUT PAGE ====================
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💜 Our Story')),
      body: AnimationLimiter(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 600),
              childAnimationBuilder: (widget) => SlideAnimation(
                horizontalOffset: 0,
                verticalOffset: 40,
                child: FadeInAnimation(child: widget),
              ),
              children: const [
                SizedBox(height: 20),
                Text('🧸', style: TextStyle(fontSize: 70)),
                SizedBox(height: 20),
                Text('Since 2020', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF6B3E7B))),
                SizedBox(height: 24),
                Text('🌸 A warm corner where coffee meets comfort and every visit feels like a hug. We believe in slow moments, sweet sips, and cute vibes. 🎀', style: TextStyle(fontSize: 18, height: 1.6, color: Color(0xFF5C3D6B)), textAlign: TextAlign.center),
                SizedBox(height: 40),
                Card(child: Padding(padding: EdgeInsets.all(24), child: Column(children: [
                  Text('📍 Lavender Lane', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('123 Cozy Street, Downtown'),
                  SizedBox(height: 16),
                  Text('🕒 Open Daily', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Mon-Sun: 7am - 8pm'),
                ]))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== CONTACT PAGE ====================
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💌 Say Hello')),
      body: AnimationLimiter(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 600),
              childAnimationBuilder: (widget) => SlideAnimation(
                horizontalOffset: 0,
                verticalOffset: 40,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                Card(
                  child: Padding(padding: const EdgeInsets.all(24), child: Column(children: const [
                    ListTile(leading: Icon(Icons.phone, color: Color(0xFF9B59B6)), title: Text('(555) 123-COZY'), subtitle: Text('We love calls 💕')),
                    Divider(),
                    ListTile(leading: Icon(Icons.email, color: Color(0xFF9B59B6)), title: Text('hello@cozycafe.com'), subtitle: Text('We reply within hours 🌸')),
                    Divider(),
                    ListTile(leading: Icon(Icons.location_on, color: Color(0xFF9B59B6)), title: Text('123 Lavender Lane'), subtitle: Text('Come visit your cozy spot 🧸')),
                  ])),
                ),
                const SizedBox(height: 24),
                Card(
                  child: Padding(padding: const EdgeInsets.all(24), child: Column(children: [
                    const Text('Send us a love note 💌', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    TextField(decoration: InputDecoration(labelText: 'Your name', border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
                    const SizedBox(height: 12),
                    TextField(decoration: InputDecoration(labelText: 'Your message', border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('💌 Message sent! We\'ll reply soon 💕'), backgroundColor: Color(0xFF9B59B6)),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: const Color(0xFF9B59B6),
                      ),
                      child: const Text('Send 💕', style: TextStyle(color: Colors.white)),
                    ),
                  ])),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== CUSTOM ANIMATION HELPERS ====================
class DelayAnimation extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const DelayAnimation({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(delay),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return child;
        }
        return const Opacity(opacity: 0, child: SizedBox.shrink());
      },
    );
  }
}