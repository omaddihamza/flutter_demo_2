import 'package:flutter/material.dart';
import 'package:flutter_demo_2/widgets/mydrawer.widget.dart';

class ContactsPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {
      'name': 'Layla Benali',
      'email': 'layla.benali@example.com',
      'phone': '+212 612345678'
    },
    {
      'name': 'Omar El Amrani',
      'email': 'omar.elamrani@example.com',
      'phone': '+212 622334455'
    },
    {
      'name': 'Sofia Hernandez',
      'email': 'sofia.hernandez@example.com',
      'phone': '+34 632458912'
    },
    {
      'name': 'Lucas Moreau',
      'email': 'lucas.moreau@example.com',
      'phone': '+33 674589123'
    },
    {
      'name': 'Fatima Zahra Idrissi',
      'email': 'fatima.idrissi@example.com',
      'phone': '+212 655478932'
    },
    {
      'name': 'Ethan Johnson',
      'email': 'ethan.johnson@example.com',
      'phone': '+1 6467895432'
    },
    {
      'name': 'Amina N\'Diaye',
      'email': 'amina.ndiaye@example.com',
      'phone': '+221 773456789'
    },
    {
      'name': 'Hiroshi Tanaka',
      'email': 'hiroshi.tanaka@example.com',
      'phone': '+81 8034567890'
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: const Text("Contacts")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final initials = contact['name']!.split(' ').map((e) => e[0]).join();

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepOrange,
                child: Text(
                  initials,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(contact['name']!),
              subtitle: Text("${contact['email']}\n${contact['phone']}"),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
              },
            ),
          );
        },
      ),
    );
  }
}