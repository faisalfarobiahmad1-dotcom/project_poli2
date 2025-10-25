import 'package:flutter/material.dart';
import 'poli_item.dart';
import 'poli_form.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({Key? key}) : super(key: key);

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  List<String> daftarPoli = [
    'Poli Anak',
    'Poli Gigi',
    'Poli Umum',
    'Poli Mata',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Poli'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push<String>(
                context,
                MaterialPageRoute(builder: (context) => const PoliForm()),
              );
              if (result != null && result.isNotEmpty) {
                setState(() {
                  daftarPoli.add(result);
                });
              }
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: daftarPoli.length,
        itemBuilder: (context, index) {
          return PoliItem(
            namaPoli: daftarPoli[index],
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Klik ${daftarPoli[index]}')),
              );
            },
          );
        },
      ),
    );
  }
}
