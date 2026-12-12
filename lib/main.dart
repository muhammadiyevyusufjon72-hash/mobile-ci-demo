import 'package:flutter/material.dart';

void main() {
  runApp(const SmartWalletApp());
}

class SmartWalletApp extends StatelessWidget {
  const SmartWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Wallet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050B0A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00E69A),
          brightness: Brightness.dark,
          surface: const Color(0xFF101B1A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF050B0A),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF111D1B),
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Color(0xFF1D3932)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF0B1513),
          indicatorColor: const Color(0xFF064C39),
          elevation: 0,
          labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
                color: states.contains(WidgetState.selected)
                    ? const Color(0xFF00E69A)
                    : Colors.white60,
                fontSize: 10,
                fontWeight: states.contains(WidgetState.selected)
                    ? FontWeight.w800
                    : FontWeight.w500,
              )),
          iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
                color: states.contains(WidgetState.selected)
                    ? const Color(0xFF00E69A)
                    : Colors.white54,
              )),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00E69A),
          foregroundColor: Color(0xFF03251B),
          elevation: 10,
          extendedPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF14211F),
          labelStyle: const TextStyle(color: Colors.white60),
          hintStyle: const TextStyle(color: Colors.white38),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF29443D)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF00E69A), width: 1.5),
          ),
        ),
        dividerColor: const Color(0xFF20352F),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF14211F),
          contentTextStyle: TextStyle(color: Colors.white),
        ),
      ),
      home: const MainDashboardScreen(),
    );
  }
}

class TransactionItem {
  final String title;
  final double amount;
  final String category;
  final bool isIncome;
  final bool isOverplanned;
  final DateTime date;

  TransactionItem({
    required this.title,
    required this.amount,
    required this.category,
    required this.isIncome,
    this.isOverplanned = false,
    required this.date,
  });
}

class DebtItem {
  final String title;
  final double amount;
  final DateTime dueDate;
  final String type;
  bool isPaid;

  DebtItem({
    required this.title,
    required this.amount,
    required this.dueDate,
    required this.type,
    this.isPaid = false,
  });

  int get daysLeft {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return due.difference(today).inDays;
  }
}

class TaskItem {
  final String title;
  final String time;
  bool isDone;

  TaskItem({
    required this.title,
    required this.time,
    this.isDone = false,
  });
}

class NewsItem {
  final String title;
  final String summary;
  final String tag;
  final bool isImportant;
  final DateTime createdAt;

  NewsItem({
    required this.title,
    required this.summary,
    required this.tag,
    this.isImportant = false,
    required this.createdAt,
  });
}

class _GlowIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _GlowIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF10231F),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF1D5142)),
          ),
          child: Icon(icon, color: const Color(0xFF00E69A)),
        ),
      ),
    );
  }
}

class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  int _selectedIndex = 0;
  String _selectedNewsFilter = 'Barchasi';

  double _dailyLimit = 150000;
  final double _goalTarget = 5000000;
  double _goalSaved = 1850000;
  final String _goalTitle = 'Yangi Noutbuk uchun jamg‘arma';

  final List<TransactionItem> _transactions = [
    TransactionItem(
      title: 'Tushlik va choy',
      amount: 45000,
      category: 'Ovqat',
      isIncome: false,
      isOverplanned: false,
      date: DateTime.now(),
    ),
    TransactionItem(
      title: 'Taksi (shoshilinch)',
      amount: 35000,
      category: 'Yo‘lkira',
      isIncome: false,
      isOverplanned: true,
      date: DateTime.now(),
    ),
    TransactionItem(
      title: 'Freelance avans',
      amount: 600000,
      category: 'Daromad',
      isIncome: true,
      date: DateTime.now(),
    ),
  ];

  final List<DebtItem> _debts = [
    DebtItem(
      title: 'Bank krediti oylik to‘lovi',
      amount: 1250000,
      dueDate: DateTime.now().add(const Duration(days: 2)),
      type: 'Kredit',
    ),
    DebtItem(
      title: 'Akmaldan olingan qarz',
      amount: 300000,
      dueDate: DateTime.now().add(const Duration(days: 1)),
      type: 'Olingan qarz',
    ),
    DebtItem(
      title: 'Internet va mobil aloqa',
      amount: 95000,
      dueDate: DateTime.now().add(const Duration(days: 6)),
      type: 'Kredit',
    ),
  ];

  final List<TaskItem> _tasks = [
    TaskItem(
      title: 'Kredit to‘lovi uchun karta balansini tekshirish',
      time: '14:00',
    ),
    TaskItem(
      title: 'Flutter loyihani GitHub ga push qilish',
      time: '18:30',
      isDone: true,
    ),
    TaskItem(
      title: 'Kunlik xarajatlarni yakuniy hisoblash',
      time: '21:30',
    ),
  ];

  final List<NewsItem> _news = [
    NewsItem(
      title: 'Kredit to‘loviga 2 kun qoldi',
      summary:
          'Bank krediti oylik to‘lovi muddati yaqinlashmoqda. Karta balansida yetarli mablag‘ tayyorlab qo‘ying.',
      tag: 'Kredit/Qarz',
      isImportant: true,
      createdAt: DateTime.now(),
    ),
    NewsItem(
      title: 'Kunlik sarf intizomi',
      summary:
          'Rejadan tashqari xaridlarni kamaytirish orqali noutbuk jamg‘armasiga tezroq yetish mumkin.',
      tag: 'Moliya',
      isImportant: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    NewsItem(
      title: 'CI/CD avtomatik APK yig‘ish yoqildi',
      summary:
          'Har bir git push amaliyotidan so‘ng yangi release APK avtomatik Telegram botga yuboriladi.',
      tag: 'Texnologiya',
      isImportant: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  String _formatMoney(double value) {
    final intVal = value.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < intVal.length; i++) {
      if (i > 0 && (intVal.length - i) % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(intVal[i]);
    }
    return '${buffer.toString()} so‘m';
  }

  double get _todayExpense => _transactions
      .where((t) => !t.isIncome)
      .fold(0, (sum, item) => sum + item.amount);

  double get _todayIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, item) => sum + item.amount);

  double get _overplannedExpense => _transactions
      .where((t) => !t.isIncome && t.isOverplanned)
      .fold(0, (sum, item) => sum + item.amount);

  List<String> _buildAlerts() {
    final List<String> alerts = [];
    if (_todayExpense > _dailyLimit) {
      alerts.add(
        '⚠️ Kunlik limitdan ${_formatMoney(_todayExpense - _dailyLimit)} ko‘p ishlatib qo‘ydingiz!',
      );
    }
    if (_overplannedExpense > 0) {
      alerts.add(
        '💸 Rejadan tashqari ortiqcha sarf: ${_formatMoney(_overplannedExpense)}',
      );
    }
    for (final d in _debts.where((d) => !d.isPaid)) {
      if (d.daysLeft < 0) {
        alerts.add('🚨 MUDDAT O‘TGAN: ${d.title} (${_formatMoney(d.amount)})');
      } else if (d.daysLeft <= 3) {
        alerts.add(
          '⏰ ${d.daysLeft == 0 ? "BUGUN" : "${d.daysLeft} kun qoldi"}: ${d.title} — ${_formatMoney(d.amount)}',
        );
      }
    }
    final pendingTasks = _tasks.where((t) => !t.isDone).length;
    if (pendingTasks > 0) {
      alerts.add(
        '📋 Bugun bajarilishi kerak bo‘lgan $pendingTasks ta vazifa bor.',
      );
    }
    final importantNews = _news.where((n) => n.isImportant).length;
    if (importantNews > 0) {
      alerts.add('📰 Muhim yangiliklar soni: $importantNews ta.');
    }
    return alerts;
  }

  void _showNotificationsSheet() {
    final alerts = _buildAlerts();
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bildirishnomalar va Ogohlantirishlar (${alerts.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (alerts.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'Hozircha muhim ogohlantirishlar yo‘q. Hammasi nazorat ostida!',
                ),
              )
            else
              ...alerts.map(
                (msg) => Card(
                  color: const Color(0xFF302817),
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(msg, style: const TextStyle(fontSize: 14)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showAddTransactionDialog() {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    String category = 'Ovqat';
    bool isIncome = false;
    bool isOverplanned = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Yangi kirim / xarajat'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Xarajat')),
                    ButtonSegment(value: true, label: Text('Kirim')),
                  ],
                  selected: {isIncome},
                  onSelectionChanged: (val) =>
                      setDialogState(() => isIncome = val.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nima uchun? (masalan: Tushlik)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Summa (so‘m)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                if (!isIncome) ...[
                  DropdownButtonFormField<String>(
                    value: category,
                    decoration: const InputDecoration(
                      labelText: 'Kategoriya',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      'Ovqat',
                      'Yo‘lkira',
                      'Aloqa',
                      'Xaridlar',
                      'Kredit/Qarz',
                      'Boshqa',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) =>
                        setDialogState(() => category = v ?? 'Ovqat'),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Rejadan tashqari / ortiqcha sarf'),
                    value: isOverplanned,
                    onChanged: (v) => setDialogState(() => isOverplanned = v),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor qilish'),
            ),
            FilledButton(
              onPressed: () {
                final amount =
                    double.tryParse(amountCtrl.text.replaceAll(' ', '')) ?? 0;
                if (titleCtrl.text.trim().isNotEmpty && amount > 0) {
                  setState(() {
                    _transactions.insert(
                      0,
                      TransactionItem(
                        title: titleCtrl.text.trim(),
                        amount: amount,
                        category: isIncome ? 'Daromad' : category,
                        isIncome: isIncome,
                        isOverplanned: !isIncome && isOverplanned,
                        date: DateTime.now(),
                      ),
                    );
                  });
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Saqlash'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditLimitDialog() {
    final ctrl = TextEditingController(text: _dailyLimit.round().toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kunlik xarajat limitini belgilash'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Kunlik limit (so‘m)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Bekor qilish'),
          ),
          FilledButton(
            onPressed: () {
              final val = double.tryParse(ctrl.text.trim());
              if (val != null && val > 0) {
                setState(() => _dailyLimit = val);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Saqlash'),
          ),
        ],
      ),
    );
  }

  void _showAddDebtDialog() {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final daysCtrl = TextEditingController(text: '3');
    String type = 'Kredit';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Kredit yoki Qarz qo‘shish'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: type,
                  decoration: const InputDecoration(
                    labelText: 'Turi',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Kredit', 'Olingan qarz', 'Berilgan qarz']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => setDialogState(() => type = v ?? 'Kredit'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nomi / Kimdan (masalan: Bank krediti)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Summa (so‘m)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: daysCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Necha kundan keyin to‘lanadi?',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor qilish'),
            ),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;
                final days = int.tryParse(daysCtrl.text.trim()) ?? 1;
                if (titleCtrl.text.trim().isNotEmpty && amount > 0) {
                  setState(() {
                    _debts.add(
                      DebtItem(
                        title: titleCtrl.text.trim(),
                        amount: amount,
                        dueDate: DateTime.now().add(Duration(days: days)),
                        type: type,
                      ),
                    );
                  });
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Qo‘shish'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddTaskDialog() {
    final titleCtrl = TextEditingController();
    final timeCtrl = TextEditingController(text: '18:00');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kunlik vazifa qo‘shish'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Vazifa nomi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: timeCtrl,
              decoration: const InputDecoration(
                labelText: 'Vaqti (masalan: 17:30)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Bekor qilish'),
          ),
          FilledButton(
            onPressed: () {
              if (titleCtrl.text.trim().isNotEmpty) {
                setState(() {
                  _tasks.add(
                    TaskItem(
                      title: titleCtrl.text.trim(),
                      time: timeCtrl.text.trim(),
                    ),
                  );
                });
                Navigator.pop(ctx);
              }
            },
            child: const Text('Qo‘shish'),
          ),
        ],
      ),
    );
  }

  void _showAddNewsDialog() {
    final titleCtrl = TextEditingController();
    final summaryCtrl = TextEditingController();
    String tag = 'Moliya';
    bool isImportant = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Yangi yangilik / eslatma'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Sarlavha',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: summaryCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Qisqa mazmuni',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: tag,
                  decoration: const InputDecoration(
                    labelText: 'Yo‘nalish',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Moliya', 'Kredit/Qarz', 'Reja', 'Texnologiya']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => setDialogState(() => tag = v ?? 'Moliya'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Muhim yangilik'),
                  value: isImportant,
                  onChanged: (v) => setDialogState(() => isImportant = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor qilish'),
            ),
            FilledButton(
              onPressed: () {
                if (titleCtrl.text.trim().isNotEmpty &&
                    summaryCtrl.text.trim().isNotEmpty) {
                  setState(() {
                    _news.insert(
                      0,
                      NewsItem(
                        title: titleCtrl.text.trim(),
                        summary: summaryCtrl.text.trim(),
                        tag: tag,
                        isImportant: isImportant,
                        createdAt: DateTime.now(),
                      ),
                    );
                  });
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Joylashtirish'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final alerts = _buildAlerts();
    final pages = [
      _buildFinanceTab(),
      _buildDebtsTab(),
      _buildTasksTab(),
      _buildNewsTab(),
      _buildAnalyticsTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.account_balance_wallet_rounded,
              color: Color(0xFF00E69A),
              size: 27,
            ),
            SizedBox(width: 9),
            Text('SmartWallet'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _showNotificationsSheet,
            icon: Badge(
              label: Text('${alerts.length}'),
              isLabelVisible: alerts.isNotEmpty,
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 420),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.035, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: KeyedSubtree(
          key: ValueKey(_selectedIndex),
          child: pages[_selectedIndex],
        ),
      ),
      floatingActionButton: _selectedIndex == 4
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                if (_selectedIndex == 0) _showAddTransactionDialog();
                if (_selectedIndex == 1) _showAddDebtDialog();
                if (_selectedIndex == 2) _showAddTaskDialog();
                if (_selectedIndex == 3) _showAddNewsDialog();
              },
              icon: const Icon(Icons.add),
              label: Text(
                _selectedIndex == 0
                    ? 'Xarajat / Kirim'
                    : _selectedIndex == 1
                        ? 'Kredit / Qarz'
                        : _selectedIndex == 2
                            ? 'Yangi ish'
                            : 'Yangilik',
              ),
            ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_rounded),
            label: 'Asosiy',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            label: 'Qarzlar',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_alt_rounded),
            label: 'Reja',
          ),
          NavigationDestination(
            icon: Icon(Icons.newspaper_rounded),
            label: 'Yangilik',
          ),
          NavigationDestination(
            icon: Icon(Icons.query_stats_rounded),
            label: 'Tahlil',
          ),
        ],
      ),
    );
  }

  Widget _buildNewsTab() {
    final filters = ['Barchasi', 'Muhim', 'Moliya', 'Kredit/Qarz', 'Texnologiya'];
    final filteredNews = _news.where((item) {
      if (_selectedNewsFilter == 'Barchasi') return true;
      if (_selectedNewsFilter == 'Muhim') return item.isImportant;
      return item.tag == _selectedNewsFilter;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
      children: [
        const Text(
          'Yangiliklar va Eslatmalar',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        const Text(
          'Muhim xabarlar, ogohlantirishlar va shaxsiy yangiliklar lentasi',
          style: TextStyle(color: Colors.white60, fontSize: 12),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final filter = filters[index];
              final selected = _selectedNewsFilter == filter;
              return ChoiceChip(
                label: Text(filter),
                selected: selected,
                selectedColor: const Color(0xFF064C39),
                labelStyle: TextStyle(
                  color: selected ? const Color(0xFF00E69A) : Colors.white70,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                side: BorderSide(
                  color: selected
                      ? const Color(0xFF00E69A)
                      : const Color(0xFF29443D),
                ),
                onSelected: (_) =>
                    setState(() => _selectedNewsFilter = filter),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        if (filteredNews.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Tanlangan "${_selectedNewsFilter}" bo‘limida hozircha yangilik yo‘q.',
                style: const TextStyle(color: Colors.white60),
              ),
            ),
          )
        else
          ...filteredNews.map((item) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Wrap(
                          spacing: 6,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00E69A).withOpacity(.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                item.tag,
                                style: const TextStyle(
                                  color: Color(0xFF00E69A),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (item.isImportant)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF667D).withOpacity(.16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'MUHIM',
                                  style: TextStyle(
                                    color: Color(0xFFFF7185),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.white54,
                            size: 20,
                          ),
                          onPressed: () => setState(() => _news.remove(item)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.summary,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildFinanceTab() {
    final isOverLimit = _todayExpense > _dailyLimit;
    final progress = (_todayExpense / _dailyLimit).clamp(0.0, 1.0);
    final netToday = _todayIncome - _todayExpense;

    return ListView(
      key: const PageStorageKey('home-finance'),
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 110),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ASSALOMU ALAYKUM 👋',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.55),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Moliyangiz nazoratda',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -.6,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Bugungi kuningiz omadli bo‘lsin',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.55),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            _GlowIconButton(
              icon: Icons.notifications_none_rounded,
              onTap: _showNotificationsSheet,
            ),
          ],
        ),
        const SizedBox(height: 22),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: .88, end: 1),
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeOutBack,
          builder: (context, scale, child) => Transform.scale(
            scale: scale,
            alignment: Alignment.center,
            child: child,
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isOverLimit
                    ? const [
                        Color(0xFF4B1725),
                        Color(0xFF8D263C),
                        Color(0xFF32131D),
                      ]
                    : const [
                        Color(0xFF063E32),
                        Color(0xFF087B5B),
                        Color(0xFF032A24),
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color(0xFF00E69A).withOpacity(.45),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00E69A).withOpacity(.18),
                  blurRadius: 35,
                  spreadRadius: -8,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -28,
                  top: -42,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(.055),
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 18,
                  child: Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 92,
                    color: Colors.white.withOpacity(.08),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'BUGUNGI XARAJAT',
                            style: TextStyle(
                              color: Colors.white.withOpacity(.7),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _showEditLimitDialog,
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.tune_rounded, size: 16),
                            label: const Text('Limit'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: _todayExpense),
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) => Text(
                          _formatMoney(value),
                          style: const TextStyle(
                            fontSize: 29,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: -.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 9,
                          backgroundColor: Colors.black.withOpacity(.2),
                          color: const Color(0xFF55FFC2),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isOverLimit
                            ? 'Limitdan oshib ketdingiz'
                            : 'Kunlik limit: ${_formatMoney(_dailyLimit)}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(.85),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _heroMiniStat(
                            'Kirim',
                            _formatMoney(_todayIncome),
                            Icons.south_west_rounded,
                          ),
                          const SizedBox(width: 22),
                          _heroMiniStat(
                            'Sof farq',
                            _formatMoney(netToday),
                            Icons.trending_up_rounded,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _darkStatCard(
                'Daromad',
                _formatMoney(_todayIncome),
                Icons.arrow_downward_rounded,
                const Color(0xFF00E69A),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _darkStatCard(
                'Ortiqcha sarf',
                _formatMoney(_overplannedExpense),
                Icons.arrow_upward_rounded,
                const Color(0xFFFF667D),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'So‘nggi amallar',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            Text(
              '${_transactions.length} ta',
              style: const TextStyle(
                color: Color(0xFF00E69A),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ..._transactions.asMap().entries.map((entry) {
          final t = entry.value;
          return TweenAnimationBuilder<double>(
            key: ValueKey('${t.title}-${t.date.microsecondsSinceEpoch}'),
            tween: Tween(begin: 0, end: 1),
            duration: Duration(milliseconds: 350 + entry.key * 90),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 14 * (1 - value)),
                child: child,
              ),
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF101B1A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF1D3932)),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 5,
                ),
                leading: Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: (t.isIncome
                            ? const Color(0xFF00E69A)
                            : const Color(0xFFFF667D))
                        .withOpacity(.13),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    t.isIncome
                        ? Icons.south_west_rounded
                        : Icons.north_east_rounded,
                    color: t.isIncome
                        ? const Color(0xFF00E69A)
                        : const Color(0xFFFF667D),
                  ),
                ),
                title: Text(
                  t.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                subtitle: Text(
                  '${t.category}${t.isOverplanned ? ' • Rejadan tashqari' : ''}',
                  style: const TextStyle(color: Colors.white54, fontSize: 11),
                ),
                trailing: Text(
                  '${t.isIncome ? '+' : '-'}${_formatMoney(t.amount)}',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                    color: t.isIncome
                        ? const Color(0xFF00E69A)
                        : const Color(0xFFFF7185),
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _heroMiniStat(String label, String value, IconData icon) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF69FFC9), size: 17),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(.55),
                    fontSize: 10,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _darkStatCard(
    String title,
    String value,
    IconData icon,
    Color accent,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF111D1B),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF1D3932)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: accent.withOpacity(.13),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accent, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(color: Colors.white54, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.w900,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDebtsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Kreditlar va Qarzlar nazorati',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'To‘lov kuniga 3 kun qolganda avtomatik ogohlantirish chiqadi.',
          style: TextStyle(color: Colors.white60, fontSize: 13),
        ),
        const SizedBox(height: 12),
        ..._debts.map((d) {
          final isUrgent = !d.isPaid && d.daysLeft <= 3;
          return Card(
            color: d.isPaid
                ? const Color(0xFF17221F)
                : isUrgent
                    ? const Color(0xFF351C24)
                    : null,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Checkbox(
                value: d.isPaid,
                onChanged: (v) => setState(() => d.isPaid = v ?? false),
              ),
              title: Text(
                d.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  decoration: d.isPaid ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                d.isPaid
                    ? '${d.type} • To‘langan ✅'
                    : '${d.type} • ${d.daysLeft < 0 ? "Muddati o‘tgan!" : d.daysLeft == 0 ? "BUGUN to‘lash kerak!" : "${d.daysLeft} kun qoldi"}',
                style: TextStyle(
                  color: isUrgent ? const Color(0xFFFF7185) : Colors.white54,
                  fontWeight: isUrgent ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              trailing: Text(
                _formatMoney(d.amount),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: d.isPaid ? Colors.white54 : const Color(0xFF00E69A),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTasksTab() {
    final doneCount = _tasks.where((t) => t.isDone).length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF0A2E26),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Bugungi rejalar bajarilishi',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  '$doneCount / ${_tasks.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00E69A),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._tasks.map(
          (task) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: task.isDone,
              onChanged: (v) => setState(() => task.isDone = v ?? false),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isDone ? TextDecoration.lineThrough : null,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text('Vaqt: ${task.time}'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyticsTab() {
    final Map<String, double> byCategory = {};
    for (final t in _transactions.where((t) => !t.isIncome)) {
      byCategory[t.category] = (byCategory[t.category] ?? 0) + t.amount;
    }
    final goalProgress = (_goalSaved / _goalTarget).clamp(0.0, 1.0);
    final remainingGoal = (_goalTarget - _goalSaved).clamp(0.0, _goalTarget);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🎯 Moliyaviy maqsad',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(_goalTitle),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: goalProgress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFF00E69A),
                ),
                const SizedBox(height: 8),
                Text(
                  'Yig‘ildi: ${_formatMoney(_goalSaved)} / ${_formatMoney(_goalTarget)} (Yana ${_formatMoney(remainingGoal)} kerak)',
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => setState(() => _goalSaved += 100000),
                  icon: const Icon(Icons.savings_outlined),
                  label: const Text('+100 000 so‘m jamg‘armaga qo‘shish'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          '📊 Xarajatlar tahlili (nimaga ko‘p ketmoqda)',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        if (byCategory.isEmpty)
          const Text('Hozircha xarajatlar kiritilmagan.')
        else
          ...byCategory.entries.map((entry) {
            final share = _todayExpense > 0 ? entry.value / _todayExpense : 0.0;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${_formatMoney(entry.value)} (${(share * 100).round()}%)',
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: share,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(6),
                      color: const Color(0xFF00E69A),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
