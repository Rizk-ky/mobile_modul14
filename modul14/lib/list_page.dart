import 'package:flutter/material.dart';
import 'package:modul14/location.dart';
import 'package:modul14/map_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<CustomLocation> savedLocations = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Lokasi')),
      body: savedLocations.isEmpty
          ? const Center(child: Text('Belum ada alamat'))
          : ListView.builder(
              itemCount: savedLocations.length,
              itemBuilder: (context, index) {
                final location = savedLocations[index];
                return ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.red),
                  title: Text(location.alamat),
                  subtitle: Text('Lat: ${location.lat}, Lng: ${location.lng}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final CustomLocation? alamat = await Navigator.push<CustomLocation>(
            context,
            MaterialPageRoute(
              builder: (context) => MapPage(savedLocation: savedLocations),
            ),
          );

          if (alamat != null && mounted) {
            setState(() {
              savedLocations.add(alamat);
            });
          }
        },
        child: const Icon(Icons.add_location_alt),
      ),
    );
  }
}
