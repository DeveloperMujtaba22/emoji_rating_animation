import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

Color _getColor(double rating) {
  if (rating < 33) {
    return Colors.red;
  } else if (rating > 66) {
    return Colors.green;
  }
  return const Color(0xFFFEA900);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  double _rating = 70;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _rateText() {
    if (_rating < 20) {
      return 'Terrible';
    } else if (_rating < 33) {
      return 'Poor';
    } else if (_rating < 50) {
      return 'Fair';
    } else if (_rating < 66) {
      return 'Good';
    } else if (_rating < 80) {
      return 'Very Good';
    }
    return 'Excellent';
  }

  String _emojiText() {
    if (_rating < 20) {
      return '😭';
    } else if (_rating < 33) {
      return '😔';
    } else if (_rating < 50) {
      return '😐';
    } else if (_rating < 66) {
      return '🙂';
    } else if (_rating < 80) {
      return '😊';
    }
    return '😍';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'How was your experience?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Slide to rate your experience',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 40),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Row(
                key: ValueKey(_rateText()),
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _emojiText(),
                    style: const TextStyle(fontSize: 36),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _rateText(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: _getColor(_rating),
                      shadows: [
                        Shadow(
                          blurRadius: 4.0,
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 300,
              width: 300,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Face background with glow effect
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _getColor(_rating).withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  
                  // Eyes
                  Positioned(
                    top: 80,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedEye(rating: _rating, isLeft: true),
                        const SizedBox(width: 60),
                        AnimatedEye(rating: _rating, isLeft: false),
                      ],
                    ),
                  ),
                  
                  // Eyebrows
                  Positioned(
                    top: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Eyebrow(rating: _rating, isLeft: true),
                        const SizedBox(width: 60),
                        Eyebrow(rating: _rating, isLeft: false),
                      ],
                    ),
                  ),
                  
                  // Mouth
                  Positioned(
                    bottom: 70,
                    child: AnimatedMouth(rating: _rating),
                  ),
                  
                  // Cheeks (only visible for high ratings)
                  if (_rating > 75)
                    Positioned(
                      left: 40,
                      top: 110,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: _rating > 75 ? 1 : 0,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.pink[100]?.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  if (_rating > 75)
                    Positioned(
                      right: 40,
                      top: 110,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: _rating > 75 ? 1 : 0,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.pink[100]?.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Slider(
              min: 0,
              max: 100,
              value: _rating,
              activeColor: _getColor(_rating),
              inactiveColor: Colors.grey[300],
              thumbColor: Colors.white,
              onChanged: (value) {
                setState(() {
                  _rating = value;
                });
              },
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    '50',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    '100',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _getColor(_rating),
                padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
                shadowColor: _getColor(_rating).withOpacity(0.5),
              ),
              onPressed: () {
                // Show a confirmation dialog
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Thank You!'),
                      content: Text('You rated your experience as "${_rateText()}"'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text(
                'Submit Rating',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedEye extends StatelessWidget {
  final double rating;
  final bool isLeft;

  const AnimatedEye({super.key, required this.rating, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    // Calculate eye openness based on rating
    double eyeOpenness = 1.0;
    if (rating < 20) {
      eyeOpenness = 0.3; // Almost closed when sad
    } else if (rating < 50) {
      eyeOpenness = 0.7; // Partially open
    }
    
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Eye white
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 50,
            height: 50 * eyeOpenness,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          
          // Eye color based on rating
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 30,
            height: 30 * eyeOpenness,
            decoration: BoxDecoration(
              color: _getColor(rating),
              shape: BoxShape.circle,
            ),
          ),
          
          // Pupil - position changes based on rating
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            left: isLeft 
              ? 15 + 10 * (rating / 100) 
              : 15 + 10 * ((100 - rating) / 100),
            top: 15 + 5 * (sin(rating / 100 * pi)),
            child: Container(
              width: 15,
              height: 15,
              decoration: const BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
            ),
          ),
          
          // Highlight
          const Positioned(
            left: 20,
            top: 15,
            child: CircleAvatar(
              radius: 4,
              backgroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class Eyebrow extends StatelessWidget {
  final double rating;
  final bool isLeft;

  const Eyebrow({super.key, required this.rating, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    // Calculate eyebrow angle based on rating
    double eyebrowAngle = 0;
    if (rating < 33) {
      eyebrowAngle = -0.2; // Sad eyebrows
    } else if (rating > 66) {
      eyebrowAngle = 0.2; // Happy eyebrows
    }
    
    return Transform.rotate(
      angle: eyebrowAngle,
      child: Container(
        width: 40,
        height: 8,
        decoration: BoxDecoration(
          color: Colors.brown[700],
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class AnimatedMouth extends StatelessWidget {
  final double rating;

  const AnimatedMouth({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    // Calculate mouth shape based on rating
    double mouthHeight = 20;
    BorderRadius mouthRadius = BorderRadius.circular(10);
    
    if (rating < 20) {
      mouthHeight = 30;
      mouthRadius = const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
        bottomLeft: Radius.circular(100),
        bottomRight: Radius.circular(100),
      );
    } else if (rating < 33) {
      mouthHeight = 5;
      mouthRadius = BorderRadius.circular(10);
    } else if (rating > 66) {
      mouthHeight = 30;
      mouthRadius = const BorderRadius.only(
        topLeft: Radius.circular(100),
        topRight: Radius.circular(100),
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      );
    }
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 80,
      height: mouthHeight,
      decoration: BoxDecoration(
        color: _getColor(rating),
        borderRadius: mouthRadius,
      ),
    );
  }
}