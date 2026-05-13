import 'package:flutter/material.dart';

class EmpoweredFooter extends StatelessWidget {
  const EmpoweredFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;
    final isMid = width > 600;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF010029),
            Color(0xFF06003D),
            Color(0xFF0A0050),
            Color(0xFF010029),
          ],
          stops: [0.0, 0.3, 0.65, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Pink glow
          Positioned(
            top: -120,
            left: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF2F70).withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Blue glow
          Positioned(
            bottom: -80,
            right: -40,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF4D6BFF).withOpacity(0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Dot grid
          Positioned.fill(child: CustomPaint(painter: _DotGridPainter())),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide
                      ? 64
                      : isMid
                      ? 36
                      : 20,
                  vertical: isWide ? 56 : 40,
                ),
                child: isWide
                    ? const _WideLayout()
                    : isMid
                    ? const _MidLayout()
                    : const _NarrowLayout(),
              ),

              Divider(
                color: Colors.white.withOpacity(0.08),
                height: 1,
                thickness: 1,
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide
                      ? 64
                      : isMid
                      ? 36
                      : 20,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        '© 2025 EmpowerED Academy · Red Cross Academy, Kottayam',
                        style: TextStyle(
                          color: Color(0xFF7E8CCF),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    if (isWide)
                      const Text(
                        'Performance + Mind + Rank',
                        style: TextStyle(
                          color: Color(0xFF7E8CCF),
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// WIDE LAYOUT
// ─────────────────────────────────────────────────────────────

class _WideLayout extends StatelessWidget {
  const _WideLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(flex: 3, child: _BrandColumn()),

        const SizedBox(width: 40),

        Expanded(
          flex: 7,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(
                child: _LinkColumn(
                  title: 'PLATFORM',
                  links: [
                    'Free Diagnostic Test',
                    'Calm Corner',
                    'Wellness Hub',
                    'AI Programs',
                    'Courses',
                  ],
                ),
              ),
              Expanded(
                child: _LinkColumn(
                  title: 'RESOURCES',
                  links: [
                    'NEET UG Revision Kit',
                    'NEET PG Clinical Cases',
                    'Mock Tests',
                    'Rank Tracker',
                  ],
                ),
              ),
              Expanded(
                child: _LinkColumn(
                  title: 'ACADEMY',
                  links: [
                    'About EmpowerED',
                    'Contact & Support',
                    'Faculty',
                    'Scholarships',
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// MID LAYOUT
// ─────────────────────────────────────────────────────────────

class _MidLayout extends StatelessWidget {
  const _MidLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _BrandColumn(),

        const SizedBox(height: 40),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Expanded(
              child: _LinkColumn(
                title: 'PLATFORM',
                links: [
                  'Free Diagnostic Test',
                  'Calm Corner',
                  'Wellness Hub',
                  'AI Programs',
                  'Courses',
                ],
              ),
            ),
            Expanded(
              child: _LinkColumn(
                title: 'RESOURCES',
                links: [
                  'NEET UG Revision Kit',
                  'NEET PG Clinical Cases',
                  'Mock Tests',
                  'Rank Tracker',
                ],
              ),
            ),
            Expanded(
              child: _LinkColumn(
                title: 'ACADEMY',
                links: [
                  'About EmpowerED',
                  'Contact & Support',
                  'Faculty',
                  'Scholarships',
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// NARROW LAYOUT
// ─────────────────────────────────────────────────────────────

class _NarrowLayout extends StatelessWidget {
  const _NarrowLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BrandColumn(),

        SizedBox(height: 36),

        _LinkColumn(
          title: 'PLATFORM',
          links: [
            'Free Diagnostic Test',
            'Calm Corner',
            'Wellness Hub',
            'AI Programs',
            'Courses',
          ],
        ),

        SizedBox(height: 28),

        _LinkColumn(
          title: 'RESOURCES',
          links: [
            'NEET UG Revision Kit',
            'NEET PG Clinical Cases',
            'Mock Tests',
            'Rank Tracker',
          ],
        ),

        SizedBox(height: 28),

        _LinkColumn(
          title: 'ACADEMY',
          links: [
            'About EmpowerED',
            'Contact & Support',
            'Faculty',
            'Scholarships',
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// BRAND COLUMN
// ─────────────────────────────────────────────────────────────

class _BrandColumn extends StatelessWidget {
  const _BrandColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 56,
          height: 56,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
          ),
        ),

        const SizedBox(height: 16),

        const Text(
          'EMPOWERED ACADEMY',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),

        const SizedBox(height: 14),

        const Text(
          'Performance + Mind + Rank Platform for\nNEET UG & PG aspirants. Powered by Red\nCross Academy, Kottayam, Kerala.',
          style: TextStyle(
            color: Color(0xFFA9B4E0),
            fontSize: 13,
            height: 1.7,
            fontWeight: FontWeight.w400,
          ),
        ),

        const SizedBox(height: 20),

        RichText(
          text: const TextSpan(
            style: TextStyle(
              color: Color(0xFF8EA0DA),
              fontSize: 12.5,
              height: 1.6,
            ),
            children: [
              TextSpan(text: 'iCall India: '),
              TextSpan(
                text: '9152987821',
                style: TextStyle(
                  color: Color(0xFFD6DEFF),
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(text: '  ·  Vandrevala Foundation: '),
              TextSpan(
                text: '1860-2662-345',
                style: TextStyle(
                  color: Color(0xFFD6DEFF),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// LINK COLUMN
// ─────────────────────────────────────────────────────────────

class _LinkColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _LinkColumn({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 18),

        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  link,
                  style: const TextStyle(
                    color: Color(0xFF9EB0E8),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// DOT GRID
// ─────────────────────────────────────────────────────────────

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..style = PaintingStyle.fill;

    const spacing = 28.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter oldDelegate) => false;
}
