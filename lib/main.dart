
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Video Studio',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B0B12),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final prompt = TextEditingController();

  final menus = [
    'Beranda', 'Buat Video', 'Karakter',
    'Proyek Saya', 'Pengaturan'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎬 AI VIDEO STUDIO',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF171724),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: index == 0
            ? home()
            : index == 1
                ? createVideo()
                : Center(
                    child: Text(
                      menus[index],
                      style: const TextStyle(fontSize: 25),
                    ),
                  ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) =>
            setState(() => index = v),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(
            icon: Icon(Icons.movie), label: 'Buat'),
          NavigationDestination(
            icon: Icon(Icons.face), label: 'Karakter'),
          NavigationDestination(
            icon: Icon(Icons.folder), label: 'Proyek'),
          NavigationDestination(
            icon: Icon(Icons.settings), label: 'Setelan'),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      children: [
        const Text(
          'Selamat datang!',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text('Buat video AI dengan mudah.'),
        const SizedBox(height: 25),
        FilledButton.icon(
          onPressed: () => setState(() => index = 1),
          icon: const Icon(Icons.auto_awesome),
          label: const Text('MULAI MEMBUAT VIDEO'),
        ),
        const SizedBox(height: 25),
        ...[
          'Text to Video',
          'Image to Video',
          'Kartun 3D',
          'Video Realistis',
          'AI Voice',
          'AI Story',
        ].map((name) => Card(
          color: const Color(0xFF171724),
          child: ListTile(
            leading: const Icon(
              Icons.movie_creation,
              color: Colors.purpleAccent,
            ),
            title: Text(name),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => setState(() => index = 1),
          ),
        )),
      ],
    );
  }

  Widget createVideo() {
    return ListView(
      children: [
        const Text(
          'Buat Video AI',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: prompt,
          maxLines: 6,
          decoration: const InputDecoration(
            hintText: 'Ceritakan video yang ingin dibuat...',
            filled: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Mesin AI akan dihubungkan pada tahap berikutnya.',
                ),
              ),
            );
          },
          child: const Text('GENERATE VIDEO'),
        ),
      ],
    );
  }
}
