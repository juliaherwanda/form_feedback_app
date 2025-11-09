import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF0E7C86);
    return MaterialApp(
      title: 'form_feedback_app (v3)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
      home: const FeedbackFormV3Page(),
    );
  }
}

/// Model data sederhana untuk antar halaman
class FeedbackData {
  final String name;
  final String comment;
  final int rating;

  FeedbackData({required this.name, required this.comment, required this.rating});
}

/// ===================== HALAMAN 1: FORM =====================
class FeedbackFormV3Page extends StatefulWidget {
  const FeedbackFormV3Page({super.key});

  @override
  State<FeedbackFormV3Page> createState() => _FeedbackFormV3PageState();
}

class _FeedbackFormV3PageState extends State<FeedbackFormV3Page> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _commentC = TextEditingController();
  int _rating = 3;

  @override
  void dispose() {
    _nameC.dispose();
    _commentC.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final data = FeedbackData(
        name: _nameC.text.trim(),
        comment: _commentC.text.trim(),
        rating: _rating,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FeedbackResultV3Page(data: data)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback'),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: const [BoxShadow(blurRadius: 12, color: Colors.black12, offset: Offset(0, -2))],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // reset form cepat
                    setState(() {
                      _nameC.clear();
                      _commentC.clear();
                      _rating = 3;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim'),
                ),
              ),
            ],
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // HERO HEADER
          SliverToBoxAdapter(
            child: _HeaderHero(rating: _rating),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameC,
                              decoration: const InputDecoration(
                                labelText: 'Nama',
                                hintText: 'Isi nama lengkap',
                                prefixIcon: Icon(Icons.person),
                              ),
                              onChanged: (_) => setState(() {}),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
                                if (v.trim().length < 2) return 'Nama terlalu pendek';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _commentC,
                              maxLines: 4,
                              decoration: InputDecoration(
                                labelText: 'Komentar',
                                hintText: 'Tulis pendapatmu…',
                                prefixIcon: const Icon(Icons.comment),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Center(
                                    widthFactor: 1,
                                    child: Text(
                                      '${_commentC.text.length}/200',
                                      style: Theme.of(context).textTheme.labelSmall,
                                    ),
                                  ),
                                ),
                              ),
                              onChanged: (_) => setState(() {}),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) return 'Komentar wajib diisi';
                                if (v.trim().length > 200) return 'Maksimal 200 karakter';
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    // RATING SEGMENTED
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Rating', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 12),
                            SegmentedButton<int>(
                              segments: const [
                                ButtonSegment(value: 1, label: Text('1')),
                                ButtonSegment(value: 2, label: Text('2')),
                                ButtonSegment(value: 3, label: Text('3')),
                                ButtonSegment(value: 4, label: Text('4')),
                                ButtonSegment(value: 5, label: Text('5')),
                              ],
                              selected: {_rating},
                              onSelectionChanged: (s) => setState(() => _rating = s.first),
                              showSelectedIcon: false,
                              style: ButtonStyle(
                                visualDensity: VisualDensity.compact,
                                minimumSize: WidgetStateProperty.all(const Size(44, 44)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.info_outline, size: 18),
                                const SizedBox(width: 6),
                                Text('Geser/ketuk untuk memilih skor 1–5',
                                    style: Theme.of(context).textTheme.labelMedium),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // PREVIEW REAL-TIME
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _LivePreview(
                          name: _nameC.text.isEmpty ? '—' : _nameC.text,
                          comment: _commentC.text.isEmpty ? '—' : _commentC.text,
                          rating: _rating,
                        ),
                      ),
                    ),
                    const SizedBox(height: 80), // ruang untuk bottom bar
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderHero extends StatelessWidget {
  final int rating;
  const _HeaderHero({required this.rating});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cs.primaryContainer, cs.primary.withOpacity(0.85)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: cs.surface.withOpacity(0.9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.reviews, size: 40),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: DefaultTextStyle(
              style: Theme.of(context).textTheme.titleMedium!.copyWith(color: cs.onPrimaryContainer),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Berikan feedback terbaikmu'),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Wrap(
                        spacing: 2,
                        children: List.generate(
                          5,
                              (i) => Icon(
                            i < rating ? Icons.star_rounded : Icons.star_border_rounded,
                            size: 20,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('$rating/5'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LivePreview extends StatelessWidget {
  final String name;
  final String comment;
  final int rating;

  const _LivePreview({required this.name, required this.comment, required this.rating});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Preview (real-time)', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.person, size: 18),
            const SizedBox(width: 6),
            Expanded(child: Text(name, style: theme.textTheme.bodyLarge)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, size: 18),
            const SizedBox(width: 6),
            Expanded(child: Text(comment)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star_rounded, size: 18),
            const SizedBox(width: 6),
            Text('$rating / 5'),
          ],
        ),
      ],
    );
  }
}

/// ===================== HALAMAN 2: HASIL =====================
class FeedbackResultV3Page extends StatelessWidget {
  final FeedbackData data;
  const FeedbackResultV3Page({super.key, required this.data});

  String _initials(String s) {
    final parts = s.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || (parts.length == 1 && parts.first.isEmpty)) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Feedback')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Kartu identitas + rating
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: cs.secondaryContainer,
                      child: Text(
                        _initials(data.name),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(data.name, style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 6),
                          Row(
                            children: List.generate(
                              5,
                                  (i) => Icon(
                                i < data.rating ? Icons.star_rounded : Icons.star_border_rounded,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.edit),
                      label: const Text('Ubah'),
                    ),
                  ],
                ),
              ),
            ),
            // Komentar
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  data.comment,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Ringkasan skor
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.analytics_outlined),
                    const SizedBox(width: 10),
                    Text('Skor keseluruhan: ${data.rating}/5'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Feedback Baru'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}