import 'package:flutter/material.dart';

void main() {
  runApp(const CreatorPilotApp());
}

class CreatorPilotApp extends StatelessWidget {
  const CreatorPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CreatorPilot AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
        ),
        useMaterial3: true,
      ),
      home: const CreatorHomePage(),
    );
  }
}

class CreatorHomePage extends StatefulWidget {
  const CreatorHomePage({super.key});

  @override
  State<CreatorHomePage> createState() => _CreatorHomePageState();
}

class _CreatorHomePageState extends State<CreatorHomePage> {
  final _topicController = TextEditingController();
  final _audienceController = TextEditingController();

  String _platform = 'Instagram';
  String _tone = 'Friendly';
  String? _generatedCopy;

  @override
  void dispose() {
    _topicController.dispose();
    _audienceController.dispose();
    super.dispose();
  }

  void _generateDraft() {
    final topic = _topicController.text.trim();

    if (topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a topic to get started.')),
      );
      return;
    }

    setState(() {
      // Placeholder output until an AI provider is connected.
      _generatedCopy =
          'Here’s a $_tone $_platform post about $topic. '
          'Add your own details and give it your personal touch!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CreatorPilot'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Create a post',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Turn your next idea into a platform-ready draft.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _topicController,
              decoration: const InputDecoration(
                labelText: 'What do you want to post about?',
                hintText: 'e.g. launching my new coffee shop',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _audienceController,
              decoration: const InputDecoration(
                labelText: 'Target audience (optional)',
                hintText: 'e.g. local coffee lovers',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _platform,
              decoration: const InputDecoration(
                labelText: 'Platform',
                border: OutlineInputBorder(),
              ),
              items: const ['Instagram', 'TikTok', 'LinkedIn', 'X']
                  .map(
                    (platform) => DropdownMenuItem(
                      value: platform,
                      child: Text(platform),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _platform = value);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _tone,
              decoration: const InputDecoration(
                labelText: 'Tone',
                border: OutlineInputBorder(),
              ),
              items: const ['Friendly', 'Professional', 'Playful', 'Inspiring']
                  .map(
                    (tone) => DropdownMenuItem(
                      value: tone,
                      child: Text(tone),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _tone = value);
              },
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _generateDraft,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Generate draft'),
            ),
            if (_generatedCopy != null) ...[
              const SizedBox(height: 24),
              Text(
                'Your draft',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(_generatedCopy!),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
