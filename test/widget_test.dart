import 'package:flutter_test/flutter_test.dart';
import 'package:first_flutter_pos/main.dart';

void main() {
  testWidgets('adds item to order and updates total', (WidgetTester tester) async {
    await tester.pumpWidget(PosApp());

    expect(find.text('Coffee - \$3.50'), findsOneWidget);

    await tester.tap(find.text('Add').first);
    await tester.pump();

    expect(find.text('Total: \$3.50'), findsOneWidget);
  });
}
