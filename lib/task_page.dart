import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TasksProvider extends ChangeNotifier {
  List<String> tasks = ['Сходить за водой'];

  void addTask(String task) {
    tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    tasks.removeAt(index);
    notifyListeners();
  }
}

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TasksProvider>().tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Список задач')),
      body: tasks.isEmpty
          ? const Center(child: Text('Задач пока нет'))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index]),
                  onLongPress: () {
                    context.read<TasksProvider>().removeTask(index);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<TasksProvider>().addTask("Новая задача");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
