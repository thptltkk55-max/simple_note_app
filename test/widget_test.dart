import 'package:flutter_test/flutter_test.dart';

import 'package:tuan5/main.dart';

void main() {
  testWidgets('Simple Note App shows the home page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Simple Note App'), findsOneWidget);
    expect(find.text('No notes yet'), findsOneWidget);
  });
}
