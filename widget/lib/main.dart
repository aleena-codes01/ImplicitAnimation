import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'All Implicit Animations Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AllAnimationsDemo(),
    );
  }
}

class AllAnimationsDemo extends StatefulWidget {
  @override
  _AllAnimationsDemoState createState() => _AllAnimationsDemoState();
}

class _AllAnimationsDemoState extends State<AllAnimationsDemo> {
  // 1. AnimatedContainer Variables
  bool _containerBig = false;
  bool _containerColor = false;

  // 2. AnimatedOpacity Variable
  bool _showText = true;

  // 3. AnimatedPadding Variable
  bool _addPadding = false;

  // 4. AnimatedAlign Variable
  bool _moveRight = false;

  // 5. AnimatedPositioned Variables
  bool _positionDown = false;
  bool _positionRight = false;

  // 6. AnimatedDefaultTextStyle Variable
  bool _bigStyle = false;

  // 7. AnimatedPhysicalModel Variable
  bool _liftModel = false;

  // 8. AnimatedCrossFade Variable
  bool _showFirst = true;

  // 9. AnimatedSwitcher Variables
  int _counter = 0;
  bool _isLiked = false;

  // 10. AnimatedIcon Example (Bonus)
  bool _playAnimation = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Implicit Animations - Exam Demo')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // ========== 1. ANIMATEDCONTAINER ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '1. AnimatedContainer',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Size Change
                        Column(
                          children: [
                            AnimatedContainer(
                              duration: Duration(seconds: 1),
                              width: _containerBig ? 120 : 80,
                              height: _containerBig ? 120 : 80,
                              color: Colors.blue,
                              child: Center(
                                child: Text(
                                  'Size',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _containerBig = !_containerBig;
                                });
                              },
                              child: Text('Size'),
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                              ),
                            ),
                          ],
                        ),
                        // Color Change
                        Column(
                          children: [
                            AnimatedContainer(
                              duration: Duration(seconds: 1),
                              width: 80,
                              height: 80,
                              color: _containerColor
                                  ? Colors.red
                                  : Colors.green,
                              child: Center(
                                child: Text(
                                  'Color',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _containerColor = !_containerColor;
                                });
                              },
                              child: Text('Color'),
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 2. ANIMATEDOPACITY ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '2. AnimatedOpacity',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedOpacity(
                      duration: Duration(seconds: 1),
                      opacity: _showText ? 1.0 : 0.0,
                      child: Container(
                        padding: EdgeInsets.all(20),
                        color: Colors.orange,
                        child: Text(
                          'FADING TEXT',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _showText = !_showText;
                        });
                      },
                      child: Text(_showText ? 'Hide Text' : 'Show Text'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 3. ANIMATEDPADDING ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '3. AnimatedPadding',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      color: Colors.grey[100],
                      child: AnimatedPadding(
                        duration: Duration(seconds: 1),
                        padding: _addPadding
                            ? EdgeInsets.all(40)
                            : EdgeInsets.all(10),
                        child: Container(
                          height: 80,
                          color: Colors.purple,
                          child: Center(
                            child: Text(
                              'PADDING',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _addPadding = !_addPadding;
                        });
                      },
                      child: Text(
                        _addPadding ? 'Less Padding' : 'More Padding',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 4. ANIMATEDALIGN ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '4. AnimatedAlign',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 100,
                      color: Colors.grey[200],
                      child: AnimatedAlign(
                        duration: Duration(seconds: 1),
                        alignment: _moveRight
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          width: 80,
                          height: 80,
                          color: Colors.red,
                          child: Center(
                            child: Icon(
                              _moveRight ? Icons.arrow_left : Icons.arrow_right,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _moveRight = !_moveRight;
                        });
                      },
                      child: Text(_moveRight ? 'Move Left' : 'Move Right'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 5. ANIMATEDPOSITIONED ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '5. AnimatedPositioned (In Stack)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 150,
                      child: Stack(
                        children: [
                          Container(
                            width: 300,
                            height: 150,
                            color: Colors.grey[200],
                            child: Center(
                              child: Text(
                                'Stack Area',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                          AnimatedPositioned(
                            duration: Duration(seconds: 1),
                            top: _positionDown ? 100 : 20,
                            left: _positionRight ? 200 : 20,
                            child: Container(
                              width: 60,
                              height: 60,
                              color: Colors.green,
                              child: Center(
                                child: Icon(Icons.star, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _positionDown = !_positionDown;
                            });
                          },
                          child: Text(_positionDown ? 'Move Up' : 'Move Down'),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _positionRight = !_positionRight;
                            });
                          },
                          child: Text(
                            _positionRight ? 'Move Left' : 'Move Right',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 6. ANIMATEDDEFAULTTEXTSTYLE ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '6. AnimatedDefaultTextStyle',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedDefaultTextStyle(
                      duration: Duration(seconds: 1),
                      style: TextStyle(
                        fontSize: _bigStyle ? 30 : 18,
                        color: _bigStyle ? Colors.red : Colors.black,
                        fontWeight: _bigStyle
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontStyle: _bigStyle
                            ? FontStyle.italic
                            : FontStyle.normal,
                      ),
                      child: Text('Flutter Animation Demo'),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _bigStyle = !_bigStyle;
                        });
                      },
                      child: Text('Change Text Style'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 7. ANIMATEDPHYSICALMODEL ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '7. AnimatedPhysicalModel',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedPhysicalModel(
                      duration: Duration(seconds: 1),
                      shape: BoxShape.rectangle,
                      elevation: _liftModel ? 20 : 5, // Shadow depth
                      color: _liftModel
                          ? Colors.blue
                          : Color(0xFFE0E0E0), // Grey color code
                      shadowColor: Colors.black,
                      borderRadius: BorderRadius.circular(_liftModel ? 20 : 5),
                      child: Container(
                        width: 150,
                        height: 80,
                        child: Center(
                          child: Text(
                            _liftModel ? 'ELEVATED' : 'FLAT',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _liftModel ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _liftModel = !_liftModel;
                        });
                      },
                      child: Text('Toggle Elevation'),
                    ),
                  ],
                ),
              ),
            ),

            // ========== 8. ANIMATEDCROSSFADE ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '8. AnimatedCrossFade',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedCrossFade(
                      duration: Duration(seconds: 1),
                      crossFadeState: _showFirst
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      firstChild: Container(
                        width: 200,
                        height: 80,
                        color: Colors.deepPurple,
                        child: Center(
                          child: Text(
                            'VIEW 1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      secondChild: Container(
                        width: 200,
                        height: 80,
                        color: Colors.teal,
                        child: Center(
                          child: Text(
                            'VIEW 2',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _showFirst = !_showFirst;
                        });
                      },
                      child: Text('Switch View'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // ========== 9. ANIMATEDSWITCHER ==========
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '9. AnimatedSwitcher',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Counter Example
                        Column(
                          children: [
                            AnimatedSwitcher(
                              duration: Duration(seconds: 1),
                              child: Text(
                                '$_counter',
                                key: ValueKey(_counter),
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _counter++;
                                });
                              },
                              child: Text('Count +'),
                            ),
                          ],
                        ),
                        // Icon Example
                        Column(
                          children: [
                            AnimatedSwitcher(
                              duration: Duration(seconds: 1),
                              child: Icon(
                                _isLiked
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                key: ValueKey(_isLiked),
                                color: Colors.red,
                                size: 50,
                              ),
                            ),
                            SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _isLiked = !_isLiked;
                                });
                              },
                              child: Text(_isLiked ? 'Unlike' : 'Like'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
