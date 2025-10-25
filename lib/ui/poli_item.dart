import 'package:flutter/material.dart';

class PoliItem extends StatelessWidget {
  final String namaPoli;
  final VoidCallback onTap;

  const PoliItem({Key? key, required this.namaPoli, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.all(8),
        child: ListTile(
          title: Text(namaPoli),
          trailing: const Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }
}
