import 'package:creatorpilot_ai/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the post creation form', (tester) async {
    await tester.pumpWidget(const CreatorPilotApp());

    expect(find.text('CreatorPilot'), findsOneWidget);
    expect(find.text('Create a post'), findsOneWidget);
    expect(find.text('Generate draft'), findsOneWidget);
  });
}
