// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gigmework/main.dart';

void main() {
  testWidgets('Landing page shows brand and primary actions', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Brand texts
    expect(find.text('GigMeWork'), findsOneWidget);
    expect(find.text('People Need People'), findsOneWidget);

    // Primary actions present (action cards)
    expect(find.text('I am a Freelancer'), findsOneWidget);
    expect(find.text('I need a freelancer'), findsOneWidget);

    // Icons present for context
    expect(find.byIcon(Icons.person_outline), findsWidgets);
    expect(find.byIcon(Icons.business_center_outlined), findsWidgets);

    // No separate Sign in button on landing
    expect(find.text('Sign in'), findsNothing);
  });
}
