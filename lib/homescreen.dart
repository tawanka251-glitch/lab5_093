import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'theme_notifier.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ระบบบันทึกกิจกรรมนิสิต')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              themeMode == ThemeMode.light
                  ? Icons.wb_sunny
                  : Icons.nightlight_round,
              size: 100,
              color: themeMode == ThemeMode.light
                  ? Colors.amber
                  : Colors.pinkAccent,
            ),
            const SizedBox(height: 20),
            Text(
              'ขณะนี้คุณกำลังใช้โหมด: ${themeMode == ThemeMode.light ? "กลางวัน" : "กลางคืน"}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                ref.read(themeProvider.notifier).toggleTheme();
              },
              child: const Text('สลับโหมดหน้าจอ'),
            ),
          ],
        ),
      ),
    );
  }
}
