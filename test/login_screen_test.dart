import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_test/login_screen.dart'; // Update with your actual import

void main() {
  testWidgets('Login screen has email, password, and login button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    expect(find.byKey(Key('emailField')), findsOneWidget);
    expect(find.byKey(Key('passwordField')), findsOneWidget);
    expect(find.byKey(Key('loginButton')), findsOneWidget);
  });

  testWidgets('Shows error on invalid credentials', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    await tester.enterText(find.byKey(Key('emailField')), 'wrong@example.com');
    await tester.enterText(find.byKey(Key('passwordField')), 'wrongpass');

    await tester.tap(find.byKey(Key('loginButton')));
    await tester.pump(); // Rebuild after button tap

    expect(find.text('Invalid credentials'), findsOneWidget);
  });
  testWidgets('Shows success on valid credentials', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    await tester.enterText(find.byKey(Key('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(Key('passwordField')), 'password');

    await tester.tap(find.byKey(Key('loginButton')));
    await tester.pump(); // Rebuild after button tap

    expect(find.text('Login successful'), findsOneWidget);
  });
}
