import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginSignupAuthPage(),
  ),
);

class LoginSignupAuthPage extends StatefulWidget {
  const LoginSignupAuthPage({super.key});

  @override
  State<LoginSignupAuthPage> createState() => _LoginSignupAuthPageState();
}

class _LoginSignupAuthPageState extends State<LoginSignupAuthPage>
    with TickerProviderStateMixin {
  bool _isLogin = true;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    )..forward();
  }

  void _toggleAuth() {
    setState(() {
      _isLogin = !_isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Deep Aesthetic Background
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 1.5,
                colors: [Color(0xFF222222), Color(0xFF000000)],
              ),
            ),
          ),

          // 2. Background Glows
          Positioned(
            top: -100,
            right: -50,
            child: _buildGlow(250, const Color(0xFF333333).withOpacity(0.3)),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // Animated Logo
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        _controller.reset();
                        _controller.forward();
                      },
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(100, 220),
                            painter: PremiumLogoPainter(animation: _controller),
                          );
                        },
                      ),
                    ),
                  ),

                  // 2. Animated Switcher for the Auth Card
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          // Dramatic Fade and Scale transition
                          return FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(
                              scale: Tween<double>(
                                begin: 0.95,
                                end: 1.0,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                    child: _isLogin ? _buildLoginCard() : _buildSignupCard(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlow(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [BoxShadow(color: color, blurRadius: 100, spreadRadius: 50)],
      ),
    );
  }

  Widget _buildLoginCard() {
    return _AuthCard(
      key: const ValueKey("LoginCard"),
      title: "Welcome Back",
      subtitle: "Sign in to your account",
      buttonText: "SIGN IN",
      fields: [
        _buildTextField("Email Address", Icons.email_outlined),
        const SizedBox(height: 15),
        _buildTextField("Password", Icons.lock_outline, isPassword: true),
      ],
      switchText: "Don't have an account? Sign Up",
      onSwitch: _toggleAuth,
    );
  }

  Widget _buildSignupCard() {
    return _AuthCard(
      key: const ValueKey("SignupCard"),
      title: "Create Account",
      subtitle: "Join the Flutter experience",
      buttonText: "CREATE",
      fields: [
        _buildTextField("Full Name", Icons.person_outline),
        const SizedBox(height: 15),
        _buildTextField("Email Address", Icons.email_outlined),
        const SizedBox(height: 15),
        _buildTextField("Password", Icons.lock_outline, isPassword: true),
      ],
      switchText: "Already have an account? Login",
      onSwitch: _toggleAuth,
    );
  }

  static Widget _buildTextField(
    String hint,
    IconData icon, {
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white24, size: 18),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// --- Reusable Glassmorphic Auth Card ---
class _AuthCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final List<Widget> fields;
  final String switchText;
  final VoidCallback onSwitch;

  const _AuthCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.fields,
    required this.switchText,
    required this.onSwitch,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w200,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 30),
              ...fields,
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: onSwitch,
                  child: Text(
                    switchText,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PremiumLogoPainter extends CustomPainter {
  final Animation<double> animation;
  PremiumLogoPainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final glowPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    final centerX = size.width / 2;
    final centerY = size.height / 2 + 30;

    // Stem Growth
    double stemStep = Curves.fastOutSlowIn.transform(
      (animation.value / 0.4).clamp(0, 1),
    );
    Path stem = Path()
      ..moveTo(centerX - 40, centerY + 60)
      ..lineTo(centerX + 40, centerY + 60) // Ground
      ..moveTo(centerX, centerY + 60)
      ..lineTo(centerX, centerY - 10); // Stem

    // Tiny Leaf
    stem.moveTo(centerX, centerY + 30);
    stem.quadraticBezierTo(
      centerX + 15,
      centerY + 25,
      centerX + 18,
      centerY + 15,
    );
    stem.quadraticBezierTo(centerX + 8, centerY + 22, centerX, centerY + 30);

    for (var m in stem.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * stemStep), glowPaint);
      canvas.drawPath(m.extractPath(0, m.length * stemStep), paint);
    }

    // Flower Pop
    double petalStep = Curves.elasticOut.transform(
      ((animation.value - 0.3) / 0.5).clamp(0, 1),
    );
    if (petalStep > 0) {
      canvas.save();
      canvas.translate(centerX, centerY - 1);
      canvas.scale(petalStep);

      _drawPetal(canvas, Offset.zero, 0, paint, glowPaint);
      _drawPetal(canvas, const Offset(-2, 2), -25, paint, glowPaint);
      _drawPetal(canvas, const Offset(2, 2), 25, paint, glowPaint);
      canvas.restore();
    }

    // Text Arch
    double textStep = Curves.easeOut.transform(
      ((animation.value - 0.6) / 0.4).clamp(0, 1),
    );
    if (textStep > 0) {
      _drawArchText(canvas, "DIVYACODES", centerX, centerY - 40, textStep);
    }
  }

  void _drawPetal(Canvas canvas, Offset off, double angle, Paint p, Paint g) {
    canvas.save();
    canvas.translate(off.dx, off.dy);
    canvas.rotate(angle * pi / 180);
    Path path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(-18, -35, 0, -55)
      ..quadraticBezierTo(18, -35, 0, 0);
    canvas.drawPath(path, g);
    canvas.drawPath(path, p);
    canvas.restore();
  }

  void _drawArchText(
    Canvas canvas,
    String text,
    double x,
    double y,
    double prog,
  ) {
    const radius = 80.0;
    for (int i = 0; i < text.length; i++) {
      double charProg = (prog * 1.4 - (i / text.length)).clamp(0.0, 1.0);
      double angle = -pi * 1.04 + (i / (text.length - 4)) * pi * 0.7;

      canvas.save();
      canvas.translate(x + radius * cos(angle), y + radius * sin(angle));
      canvas.rotate(angle + pi / 2);
      TextPainter(
          text: TextSpan(
            text: text[i],
            style: TextStyle(
              color: Colors.white.withOpacity(charProg),
              fontSize: 18,
              fontWeight: FontWeight.w200,
              letterSpacing: 5,
            ),
          ),
          textDirection: TextDirection.ltr,
        )
        ..layout()
        ..paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
