/**
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 */

import 'package:breadcrum/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecondPage extends ConsumerWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int counter = ref.watch(counterProvider);
    CounterNotifier counterController = ref.watch(counterProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "welcome to second page",
          style: TextStyle(color: Colors.black),
        ),
      ),
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Number of rooms selected: $counter",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurpleAccent,
              ),
            ),
            TextButton(
              onPressed: () {
                counterController.add();
              },
              child: Text("Add"),
            ),
          ],
        ),
      ),
    );
  }
}
