import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ToDo(),
    );
  }
}

class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  List ToDoList = [];
  String Item = '';

  void MyInputChanged(String content) {
    setState(() {
      Item = content;
    });
  }

  void AddItem() {
    if (Item.trim().isEmpty) return;
    setState(() {
      ToDoList.add({"Item": Item});
      Item = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'To Do',
            style: TextStyle(
                color: Colors.blue,
                fontSize: 30,
                fontWeight: FontWeight.bold),
          )),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 80,
                    child: TextFormField(
                      onChanged: MyInputChanged,
                      decoration: InputDecoration(
                        hintText: 'Add To Do',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 20,
                    child: ElevatedButton(
                      onPressed: AddItem,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      child: const Text(
                        'Add',
                        style:
                        TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Expanded(
                child: ListView.builder(
                  itemCount: ToDoList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: SizeBox50(
                        Row(
                          children: [
                            Expanded(
                                flex: 80,
                                child: Text(
                                    ToDoList[index]['Item'].toString())),
                            Expanded(
                              flex: 20,
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    ToDoList.removeAt(index);
                                  });
                                },
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

SizedBox SizeBox50(Widget child) {
  return SizedBox(
    height: 50,
    width: double.infinity,
    child: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(10),
      child: child,
    ),
  );
}
