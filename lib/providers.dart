// import 'package:flutter_riverpod/flutter_riverpod.dart';

// final normalProvider = Provider<String>((ref) {
//   return "I'm just a normal provider";
// });

//

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

final normalProvider = Provider<String>((ref) {
  return "This one State Management is fun"; //Text(ref.read(normalProvider));
});

final messageProvider = FutureProvider<String>((ref) async {
  return Future.delayed(Duration(seconds: 5), () {
    return "I just came from the future";
  });
});

final counterProvider = StateNotifierProvider<CounterNotifier, int>((ref) {
  return CounterNotifier();
});

class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0);

  void add() {
    state = state += 1;
  }
}
