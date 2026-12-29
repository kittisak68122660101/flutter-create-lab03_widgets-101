import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ProfilePage()));

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('โปรไฟล์ของฉัน')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.account_circle, size: 96),
          Text('สมชาย ใจดี', style: text.headlineSmall),
          const Text('นักศึกษาวิศวกรรมซอฟต์แวร์'),
          ElevatedButton(onPressed: () {}, child: const Text('ติดต่อ')),
        ]),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      // ใช้ฟอนต์ Sarabun ทั้งแอป (ไม่บังคับ)
      theme: ThemeData(fontFamily: 'Sarabun'),
      home: const AssetPage(),
    ));

class AssetPage extends StatelessWidget {
  const AssetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asset Demo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png',
                width: 160, fit: BoxFit.contain),
            const SizedBox(height: 16),
            const Text('ฟอนต์ Sarabun ตัวหนา',
                style: TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: CounterPage()));

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  void _increment() => setState(() => _count++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แอปนับจำนวน')),
      body: Center(
        child: Text('$_count',
            style: Theme.of(context).textTheme.displayMedium),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: HostPage()));

// ---------- หน้าหลัก: เปิด/ปิด StopwatchView ----------
class HostPage extends StatefulWidget {
  const HostPage({super.key});

  @override
  State<HostPage> createState() => _HostPageState();
}

class _HostPageState extends State<HostPage> {
  bool _show = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Demo')),
      body: Column(children: [
        SwitchListTile(
          title: const Text('แสดงนาฬิกา'),
          value: _show,
          onChanged: (v) => setState(() => _show = v),
        ),
        if (_show) const StopwatchView(),
      ]),
    );
  }
}

// ---------- นาฬิกาจับเวลา ----------
class StopwatchView extends StatefulWidget {
  const StopwatchView({super.key});

  @override
  State<StopwatchView> createState() => _StopwatchViewState();
}

class _StopwatchViewState extends State<StopwatchView> {
  late final Timer _timer;
  int _sec = 0;

  @override
  void initState() {
    super.initState();
    debugPrint('initState');
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _sec++),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    debugPrint('dispose: ยกเลิก Timer แล้ว');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      Text('$_sec วินาที', style: const TextStyle(fontSize: 48));
}

import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: DicePage()));

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  final _rng = Random();
  int _value = 1;
  final List<int> _history = [];

  void _roll() {
    setState(() {
      _value = _rng.nextInt(6) + 1;
      _history.insert(0, _value);
      if (_history.length > 5) _history.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลูกเต๋า')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$_value', style: const TextStyle(fontSize: 96)),
            FilledButton(onPressed: _roll, child: const Text('ทอย')),
            const SizedBox(height: 16),
            Text('ประวัติ: ${_history.join(', ')}'),
          ],
        ),
      ),
    );
  }
}
