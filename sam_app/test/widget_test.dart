import 'package:flutter_test/flutter_test.dart';
import 'package:sam_app/main.dart';

void main() {
  testWidgets('Sam App UI loads correctly', (WidgetTester tester) async {
    // Build the Sam App
    await tester.pumpWidget(SamApp());

    // Check that the welcome message is shown
    expect(find.text('Welcome to Sam App!'), findsOneWidget);

    // Check that the Click Me button exists
    expect(find.text('Click Me'), findsOneWidget);

    // Check that the Login and Register buttons exist
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);

    // Tap the Click Me button
    await tester.tap(find.text('Click Me'));
    await tester.pump(); // Rebuild the widget tree

    // Optional: You could check Login tap works
    await tester.tap(find.text('Login'));
    await tester.pump();
  });
}
