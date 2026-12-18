import 'package:flutter/material.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff4059ad)),
        useMaterial3: true,
      ),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Demo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.flutter_dash, size: 64, color: colors.primary),
              const SizedBox(height: 16),
              Text('Hello, Flutter!',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              const Text('Tap the button to increase the counter.'),
              const SizedBox(height: 24),
              Text('$count', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => setState(() => count++),
                icon: const Icon(Icons.add),
                label: const Text('Increment'),
              ),
              TextButton(
                onPressed: count == 0 ? null : () => setState(() => count = 0),
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
