import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class Contact {
  String name;
  String phone;
  String image;

  Contact({required this.name, required this.phone, required this.image});
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PhoneBookPage(),
    );
  }
}

class PhoneBookPage extends StatefulWidget {
  const PhoneBookPage({super.key});

  @override
  State<StatefulWidget> createState() => _PhoneBookPageState();
}

class _PhoneBookPageState extends State<PhoneBookPage> {
  List<Contact> contacts = [
    Contact(
      name: "우리집",
      phone: "02-1234-5678",
      image:
          "https://img.freepik.com/free-vector/graident-ai-robot-vectorart_78370-4114.jpg?semt=ais_hybrid&w=740&q=80",
    ),
    Contact(
      name: "선생님",
      phone: "010-1234-5678",
      image:
          "https://image.utoimage.com/preview/cp872722/2022/12/202212008462_500.jpg",
    ),
    Contact(
      name: "치킨집",
      phone: "010-5678-1234",
      image: "https://static.cdn.kmong.com/gigs/jYcIZ1753511586.jpg",
    ),
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  void _addContact() {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
      return;
    }

    setState(() {
      contacts.add(
        Contact(name: _nameController.text, phone: _phoneController.text, image: "https://imagescdn.gettyimagesbank.com/500/202003/a11994589.jpg"),
      );
    });
    _nameController.clear();
    _phoneController.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("연락처 앱"), centerTitle: true),
      body: contacts.isEmpty
          ? const Center(child: Text("저장된 연락처가 없습니다"))
          : ListView.separated(
              itemCount: contacts.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                var contact = contacts[index];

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
                    setState(() {
                      contacts.removeAt(index);
                    });
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green[100],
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
                      icon: const Icon(Icons.phone, color: Colors.green),
                      onPressed: () {},
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("새 연락처 추가"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "이름",
                        icon: Icon(Icons.person),
                      ),
                    ),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: "전화번호",
                        icon: Icon(Icons.phone_android),
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("취소"),
                  ),
                  ElevatedButton(
                    onPressed: _addContact,
                    child: const Text("등록"),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
