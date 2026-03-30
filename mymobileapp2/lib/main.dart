import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyAnimations',
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE91E8C),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.4,
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFFFD6EC),
          iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Color(0xFFE91E8C));
            }
            return const IconThemeData(color: Colors.grey);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                  color: Color(0xFFE91E8C), fontWeight: FontWeight.w600);
            }
            return const TextStyle(color: Colors.grey);
          }),
        ),
        colorSchemeSeed: const Color(0xFFE91E8C),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    FadeScreen(),
    ImplicitScreen(),
    HeroScreen(),
    StaggeredScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F7),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Color(0x15E91E8C),
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.opacity), label: 'Fade'),
              NavigationDestination(icon: Icon(Icons.transform), label: 'Implicit'),
              NavigationDestination(icon: Icon(Icons.star), label: 'Hero'),
              NavigationDestination(icon: Icon(Icons.layers), label: 'Staggered'),
            ],
          ),
        ),
      ),
    );
  }
}

// 1. FADE ANIMATION
class FadeScreen extends StatefulWidget {
  const FadeScreen({super.key});

  @override
  State<FadeScreen> createState() => _FadeScreenState();
}

class _FadeScreenState extends State<FadeScreen> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F7),
      appBar: AppBar(title: const Text('Fade')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE91E8C), Color(0xFFFF6EB4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33E91E8C),
                      blurRadius: 24,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 64),
              ),
            ),
            const SizedBox(height: 36),
            FilledButton.icon(
              onPressed: () => setState(() => _isVisible = !_isVisible),
              icon: Icon(_isVisible ? Icons.visibility_off : Icons.visibility),
              label: Text(_isVisible ? 'Hide' : 'Show'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE91E8C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. IMPLICIT ANIMATION
class ImplicitScreen extends StatefulWidget {
  const ImplicitScreen({super.key});

  @override
  State<ImplicitScreen> createState() => _ImplicitScreenState();
}

class _ImplicitScreenState extends State<ImplicitScreen> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F7),
      appBar: AppBar(title: const Text('Implicit Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              width: _isExpanded ? 220 : 120,
              height: _isExpanded ? 220 : 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isExpanded
                      ? [const Color(0xFFE91E8C), const Color(0xFFFF6EB4)]
                      : [const Color(0xFFFFB6D9), const Color(0xFFFFD6EC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(_isExpanded ? 110 : 24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33E91E8C),
                    blurRadius: 20,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.local_florist,
                color: _isExpanded ? Colors.white : const Color(0xFFE91E8C),
                size: _isExpanded ? 72 : 40,
              ),
            ),
            const SizedBox(height: 36),
            ElevatedButton.icon(
              onPressed: () => setState(() => _isExpanded = !_isExpanded),
              icon: const Icon(Icons.refresh),
              label: Text(_isExpanded ? 'Shrink' : 'Bloom'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE91E8C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 4,
                shadowColor: const Color(0x44E91E8C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. HERO ANIMATION
class HeroScreen extends StatelessWidget {
  const HeroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F7),
      appBar: AppBar(title: const Text('Hero Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tap the card to expand',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HeroDetailScreen()),
                );
              },
              child: const Hero(
                tag: 'blossom-card',
                child: BlossomCard(size: 120),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeroDetailScreen extends StatelessWidget {
  const HeroDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Full View')),
      backgroundColor: const Color(0xFFFFF0F7),
      body: const Center(
        child: Hero(
          tag: 'blossom-card',
          child: BlossomCard(size: 300),
        ),
      ),
    );
  }
}

// 4. STAGGERED ANIMATION
class StaggeredScreen extends StatefulWidget {
  const StaggeredScreen({super.key});

  @override
  State<StaggeredScreen> createState() => _StaggeredScreenState();
}

class _StaggeredScreenState extends State<StaggeredScreen> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered Animation')),
      backgroundColor: const Color(0xFFFFF0F7),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_active) ...[
              const DelayedItem(
                delay: 100,
                color: Color(0xFFE91E8C),
                label: 'Step One',
                icon: Icons.favorite,
              ),
              const DelayedItem(
                delay: 300,
                color: Color(0xFFFF6EB4),
                label: 'Step Two',
                icon: Icons.local_florist,
              ),
              const DelayedItem(
                delay: 500,
                color: Color(0xFFFFB6D9),
                label: 'Step Three',
                icon: Icons.star,
              ),
            ],
            const SizedBox(height: 40),
            FilledButton.tonal(
              onPressed: () => setState(() => _active = !_active),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE91E8C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(_active ? 'Reset' : 'Start Animation'),
            ),
          ],
        ),
      ),
    );
  }
}

// HELPERS
class BlossomCard extends StatelessWidget {
  final double size;

  const BlossomCard({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE91E8C), Color(0xFFFF6EB4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.25),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33E91E8C),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Icon(Icons.local_florist, color: Colors.white, size: size * 0.35),
    );
  }
}

class DelayedItem extends StatefulWidget {
  final int delay;
  final Color color;
  final String label;
  final IconData icon;

  const DelayedItem({
    super.key,
    required this.delay,
    required this.color,
    required this.label,
    required this.icon,
  });

  @override
  State<DelayedItem> createState() => _DelayedItemState();
}

class _DelayedItemState extends State<DelayedItem> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 500),
        padding: EdgeInsets.only(top: _visible ? 0 : 40, bottom: 12),
        child: Container(
          width: 240,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(widget.icon, color: Colors.white, size: 22),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}