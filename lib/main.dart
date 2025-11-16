import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          titleMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          displaySmall: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomeScreen(),
      const QuizzesScreen(),
      const ExploreScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Quizzes'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final int index;
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const _OptionTile({
    required this.index,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  String get _letter => String.fromCharCode(65 + index); // A, B, C, D

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.black26),
                ),
                child: Text(
                  _letter,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 22,
                color: selected ? Colors.green : Colors.black26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<_QuizItem> _trending = const [
    _QuizItem(title: 'Addition', icon: Icons.add, tag: 'add'),
    _QuizItem(title: 'Subtraction', icon: Icons.remove, tag: 'sub'),
    _QuizItem(title: 'Multiplication', icon: Icons.clear, tag: 'mul'),
    _QuizItem(title: 'Division', icon: Icons.horizontal_rule, tag: 'div'),
  ];

  final List<_QuizItem> _allQuizzes = const [
    _QuizItem(title: 'Mixed Math (10)', icon: Icons.calculate, tag: 'mixed'),
    _QuizItem(title: 'Addition Practice', icon: Icons.add, tag: 'add'),
    _QuizItem(title: 'Subtraction Practice', icon: Icons.remove, tag: 'sub'),
    _QuizItem(title: 'Times Tables', icon: Icons.grid_on, tag: 'mul'),
    _QuizItem(title: 'Clean Division', icon: Icons.horizontal_rule, tag: 'div'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openQuiz(_QuizItem item) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const MathQuizPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(92),
        child: AppBar(
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7C4DFF), Color(0xFF40C4FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          elevation: 0,
          titleSpacing: 0,
          title: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 6.0,
            ),
            child: Row(
              children: [
                const Icon(Icons.quiz, size: 34, color: Colors.white),
                const SizedBox(width: 8),
                const Text(
                  'Quize',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: Colors.grey.shade700,
                          size: 26,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: const InputDecoration(
                              hintText: 'Search quizzes',
                              border: InputBorder.none,
                            ),
                            onSubmitted: (_) {},
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          toolbarHeight: 92,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                'Trending Quizzes',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.4,
                ),
                itemCount: _trending.length,
                itemBuilder: (context, index) {
                  final item = _trending[index];
                  final colors = [
                    [const Color(0xFFFF8A65), const Color(0xFFFFD180)],
                    [const Color(0xFF4DB6AC), const Color(0xFFA5D6A7)],
                    [const Color(0xFFBA68C8), const Color(0xFFF48FB1)],
                    [const Color(0xFFFFD54F), const Color(0xFFFFAB40)],
                  ];
                  final gradient = colors[index % colors.length];
                  return InkWell(
                    onTap: () => _openQuiz(item),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              item.icon,
                              size: 32,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item.title,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: Colors.black87,
                                  ),
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Text(
                'All Quizzes',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _allQuizzes.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = _allQuizzes[index];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors
                        .primaries[index % Colors.primaries.length]
                        .shade200,
                    child: Icon(item.icon, color: Colors.black87),
                  ),
                  title: Text(
                    item.title,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  trailing: const Icon(Icons.chevron_right, size: 28),
                  onTap: () => _openQuiz(item),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7C4DFF), Color(0xFF40C4FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Quizzes',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const MathQuizPage()));
          },
          icon: const Icon(Icons.play_arrow),
          label: const Text('Start Mixed Math Quiz'),
        ),
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7C4DFF), Color(0xFF40C4FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Explore',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ),
      body: const Center(child: Text('Explore content coming soon')),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7C4DFF), Color(0xFF40C4FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ),
      body: const Center(child: Text('Profile details coming soon')),
    );
  }
}

class _QuizItem {
  final String title;
  final IconData icon;
  final String tag;
  const _QuizItem({required this.title, required this.icon, required this.tag});
}

class MathQuizPage extends StatefulWidget {
  const MathQuizPage({super.key});

  @override
  State<MathQuizPage> createState() => _MathQuizPageState();
}

class _MathQuizPageState extends State<MathQuizPage> {
  final List<String> _operators = ['+', '-', '×', '÷'];
  int _left = 0;
  int _right = 0;
  String _op = '+';
  int _questionIndex = 0;
  int _score = 0;
  final int _totalQuestions = 10;
  String? _feedback; // Correct! / Try again message
  List<int> _choices = const [];
  int? _selectedIndex;
  bool _isTransition = false;
  int _countdown = 0;
  Timer? _countdownTimer;
  Timer? _questionTimer;

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _generateQuestion() {
    final rand = DateTime.now().microsecondsSinceEpoch;
    final l = 1 + (rand % 12);
    final r = 1 + ((rand ~/ 13) % 12);
    final opIndex = (rand ~/ 29) % _operators.length;
    String op = _operators[opIndex];

    int left = l;
    int right = r;
    if (op == '÷') {
      // Ensure clean division by adjusting operands to have integer result
      final product = l * r;
      left = product;
      right = l;
    }
    setState(() {
      _left = left;
      _right = right;
      _op = op;
      _feedback = null;
      _choices = _buildChoices();
    });
  }

  int _correctAnswer() {
    switch (_op) {
      case '+':
        return _left + _right;
      case '-':
        return _left - _right;
      case '×':
        return _left * _right;
      case '÷':
        return _left ~/ _right;
      default:
        return 0;
    }
  }

  List<int> _buildChoices() {
    final correct = _correctAnswer();
    final set = <int>{correct};
    // Generate distractors near the correct answer
    final seed = DateTime.now().millisecondsSinceEpoch;
    final deltas = [1, 2, 3, 4, 5, 6];
    for (int i = 0; i < 20 && set.length < 4; i++) {
      final delta = deltas[(seed + i) % deltas.length];
      final sign = ((seed >> i) & 1) == 0 ? -1 : 1;
      final candidate = correct + sign * (delta + ((seed >> (i % 8)) & 1));
      if (candidate != correct && candidate >= -144 && candidate <= 144) {
        set.add(candidate);
      }
    }
    final list = set.toList();
    // Fisher–Yates shuffle
    for (int i = list.length - 1; i > 0; i--) {
      final j = (seed + i * 31) % (i + 1);
      final tmp = list[i];
      list[i] = list[j];
      list[j] = tmp;
    }
    return list;
  }

  void _selectAnswer(int selected) {
    if (_questionIndex >= _totalQuestions) return;
    final correct = _correctAnswer();
    final isCorrect = selected == correct;
    _questionTimer?.cancel();
    setState(() {
      if (isCorrect) {
        _score++;
        _feedback = 'Correct!';
      } else {
        _feedback = 'Wrong. Answer: $correct';
      }
      _questionIndex++;
      _selectedIndex = _choices.indexOf(selected);
    });
    if (_questionIndex < _totalQuestions) {
      _startCountdownToNext();
    }
  }

  void _resetQuiz() {
    setState(() {
      _score = 0;
      _questionIndex = 0;
      _feedback = null;
    });
    _generateQuestion();
  }

  void _startCountdownToNext() {
    _countdownTimer?.cancel();
    setState(() {
      _isTransition = true;
      _countdown = 3;
    });
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_countdown <= 1) {
        timer.cancel();
        setState(() {
          _isTransition = false;
          _feedback = null;
        });
        _generateQuestion();
      } else {
        setState(() {
          _countdown -= 1;
        });
      }
    });
  }

  void _showHint() {
    final correct = _correctAnswer();
    setState(() {
      _feedback = 'Answer: $correct';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF8A65), Color(0xFFFFD180)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Math Quiz',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF9C4), Color(0xFFE1F5FE)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Score: $_score/$_totalQuestions',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'Q: ${_questionIndex + 1}/$_totalQuestions',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  if (_questionIndex < _totalQuestions) ...[
                    Text(
                      '$_left $_op $_right = ?',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Align(
                        alignment: Alignment.center,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth:
                                MediaQuery.of(context).size.width * 0.9 > 520
                                ? 520
                                : MediaQuery.of(context).size.width * 0.9,
                          ),
                          child: Column(
                            children: [
                              for (int i = 0; i < _choices.length; i++)
                                _OptionTile(
                                  index: i,
                                  label: _choices[i].toString(),
                                  selected: _selectedIndex == i,
                                  onTap: _isTransition
                                      ? null
                                      : () => _selectAnswer(_choices[i]),
                                ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: _isTransition ? null : _showHint,
                                  icon: const Icon(
                                    Icons.lightbulb,
                                    color: Colors.orange,
                                  ),
                                  label: const Text(
                                    'Hint',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.orange,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (_feedback != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_feedback == 'Correct!')
                            const Text('🎉', style: TextStyle(fontSize: 28))
                          else if (_feedback!.startsWith('Wrong'))
                            const Text('😕', style: TextStyle(fontSize: 28))
                          else
                            const Text('💡', style: TextStyle(fontSize: 28)),
                          const SizedBox(width: 8),
                          Text(
                            _feedback!,
                            style: TextStyle(
                              color: _feedback == 'Correct!'
                                  ? Colors.green.shade700
                                  : (_feedback!.startsWith('Wrong')
                                        ? Theme.of(context).colorScheme.error
                                        : Colors.orange.shade700),
                              fontWeight: FontWeight.w800,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                  ] else ...[
                    const Icon(
                      Icons.emoji_events,
                      color: Colors.amber,
                      size: 84,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Final Score',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      '$_score / $_totalQuestions',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: _resetQuiz,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Play Again'),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (_isTransition)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Next question in',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$_countdown',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 72,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
