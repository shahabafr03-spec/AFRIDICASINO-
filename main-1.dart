import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const AfridiCasinoApp());

class AfridiCasinoApp extends StatelessWidget {
  const AfridiCasinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AFRIDI CASINO',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD6AC45),
          secondary: Color(0xFFFFD979),
          surface: Color(0xFF17130B),
        ),
      ),
      home: const CasinoHome(),
    );
  }
}

class CasinoHome extends StatefulWidget {
  const CasinoHome({super.key});

  @override
  State<CasinoHome> createState() => _CasinoHomeState();
}

class _CasinoHomeState extends State<CasinoHome> {
  int coins = 1000;
  int spins = 0;
  String result = 'WELCOME, KING!';
  final Random random = Random();
  final List<String> symbols = ['👑', '💎', '7️⃣', '🍀', '⭐'];

  void spin() {
    if (coins < 10) {
      setState(() => result = 'Not enough virtual coins. Tap FREE COINS!');
      return;
    }
    setState(() {
      coins -= 10;
      spins++;
      final a = symbols[random.nextInt(symbols.length)];
      final b = symbols[random.nextInt(symbols.length)];
      final c = symbols[random.nextInt(symbols.length)];
      if (a == b && b == c) {
        coins += 150;
        result = 'JACKPOT! +150 VIRTUAL COINS';
      } else if (a == b || b == c || a == c) {
        coins += 25;
        result = 'NICE! +25 VIRTUAL COINS';
      } else {
        result = 'TRY AGAIN, KING!';
      }
      _lastSlots = [a, b, c];
    });
  }

  List<String> _lastSlots = ['👑', '💎', '7️⃣'];

  void freeCoins() {
    setState(() {
      coins += 100;
      result = '+100 FREE VIRTUAL COINS ADDED';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF30220B), Color(0xFF090909), Color(0xFF120D05)],
            ),
          ),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 12),
              const Icon(Icons.workspace_premium, color: Color(0xFFFFD979), size: 54),
              const SizedBox(height: 8),
              const Text('AFRIDI CASINO',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900,
                  letterSpacing: 2, color: Color(0xFFFFD979))),
              const Text('ROYAL EDITION • FREE PLAY',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, letterSpacing: 2, fontSize: 11)),
              const SizedBox(height: 26),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF17130B),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFD6AC45), width: 1.5),
                ),
                child: Column(children: [
                  const Text('YOUR VIRTUAL BALANCE',
                    style: TextStyle(color: Colors.white70, letterSpacing: 1.5)),
                  const SizedBox(height: 6),
                  Text('🪙 $coins',
                    style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD979))),
                ]),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF080808),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD6AC45), width: 2),
                  boxShadow: const [BoxShadow(color: Color(0x553D2A08), blurRadius: 18)],
                ),
                child: Column(children: [
                  const Text('ROYAL SLOT MACHINE',
                    style: TextStyle(color: Color(0xFFFFD979), fontWeight: FontWeight.bold,
                      letterSpacing: 1.4)),
                  const SizedBox(height: 18),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children:
                    _lastSlots.map((s) => Container(
                      width: 78, height: 82, alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF241B0B),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFD6AC45)),
                      ),
                      child: Text(s, style: const TextStyle(fontSize: 38)),
                    )).toList()),
                  const SizedBox(height: 18),
                  Text(result, textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFFFD979),
                      fontWeight: FontWeight.bold)),
                ]),
              ),
              const SizedBox(height: 22),
              SizedBox(height: 56, child: ElevatedButton(
                onPressed: spin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD6AC45),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('SPIN  •  10 COINS',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1)),
              )),
              const SizedBox(height: 12),
              SizedBox(height: 50, child: OutlinedButton.icon(
                onPressed: freeCoins,
                icon: const Icon(Icons.card_giftcard),
                label: const Text('FREE COINS  +100'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFFD979),
                  side: const BorderSide(color: Color(0xFFD6AC45)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              )),
              const SizedBox(height: 22),
              Text('TOTAL SPINS: $spins',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54)),
              const SizedBox(height: 16),
              const Text(
                'Demo game only. Coins are virtual, have no cash value, and cannot be bought, sold, or withdrawn. No real-money gambling.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38, fontSize: 11, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
