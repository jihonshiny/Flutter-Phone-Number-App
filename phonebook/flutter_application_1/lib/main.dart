import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Contact {
  String name;
  String phone;

  Contact({required this.name, required this.phone});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PhoneBookPage(),
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class PhoneBookPage extends StatefulWidget {
  const PhoneBookPage({super.key});

  @override
  State<PhoneBookPage> createState() => _PhoneBookPageState();
}

class _PhoneBookPageState extends State<PhoneBookPage> {
  final List<Contact> _contacts = [
    Contact(name: '홍염기', phone: '010-222-2222'),
    Contact(name: '송잼민', phone: '010-333-3333'),
    Contact(name: '이나흥', phone: '010-2212-3131'),
  ];

  void _addContact(Contact contact) {
    setState(() {
      _contacts.add(contact);
    });
  }

  void _removeContact(int index) {
    setState(() {
      _contacts.removeAt(index);
    });
  }

  void _showAddContactDialog() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("새 연락처 추가"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: '이름',
                  icon: Icon(Icons.person),
                ),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: '전화번호',
                  icon: Icon(Icons.phone_android),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("취소"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    phoneController.text.isNotEmpty) {
                  _addContact(
                    Contact(
                      name: nameController.text,
                      phone: phoneController.text,
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text("추가"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('연락처 앱'), centerTitle: true),
      body: _contacts.isEmpty
          ? const Center(child: Text('저장된 연락처가 없습니다'))
          : ListView.separated(
              itemCount: _contacts.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                var contact = _contacts[index];
                return Dismissible(
                  key: ValueKey(contact),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    String name = contact.name;
                    _removeContact(index);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name 연락처가 삭제되었습니다')),
                    );
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        contact.name[0],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                    title: Text(contact.name),
                    subtitle: Text(contact.phone),
                    trailing: IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${contact.name}에게 전화 걸기')),
                        );
                      },
                      icon: const Icon(Icons.phone, color: Colors.green),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddContactDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
