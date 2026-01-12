import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5/main.dart';

void main() {
  testWidgets('Product list smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    await tester
        .pumpAndSettle(); // Wait for network images (simulated) or just settle

    // Verify that our title is present.
    expect(find.text('Product List'), findsOneWidget);

    // Verify grid toggle button is present
    expect(find.byIcon(Icons.grid_view), findsOneWidget);

    // Verify at least one product is shown
    expect(find.text('Laptop'), findsOneWidget);

    // Tap a product (e.g. Laptop)
    await tester.tap(find.text('Laptop'));
    await tester.pump();

    // Verify SnackBar appears (might need to pump for animation)
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Laptop: \$1200.0'), findsOneWidget);
  });
}
