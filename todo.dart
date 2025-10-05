import 'dart:io';

void main() {
  ToDoList todoList = ToDoList();
  while (true) {
    print("\nTo-Do List Manager");
    print("1. Add Task");
    print("2. View Tasks");
    print("3. Mark Task as Done");
    print("4. Delete Task");
    print("5. Exit");

    print("Enter your choice:");

    String? userChoice = stdin.readLineSync();

    if (userChoice == "1") {
      print("Add Task:");
      String? taskTitle = stdin.readLineSync();
      if (taskTitle != null && taskTitle.isNotEmpty) {
        todoList.addTask(Task(title: taskTitle));
        print("Task Added...");
      } else {
        print("Task cannot be empty.");
      }
    } else if (userChoice == "2") {
      var tasks = todoList.viewTasks();
      if (tasks.isEmpty) {
        print("No tasks found.");
      } else {
        print("Your Tasks:");
        for (var task in tasks) {
          String status = task.isDone ? "Done" : "Pending";
          print("${task.title} - $status");
        }
      }
    } else if (userChoice == "3") {
      print("Enter task title to mark as done:");
      String? title = stdin.readLineSync();
      todoList.markTaskAsDone(title ?? "");
    } else if (userChoice == "4") {
      print("Enter task title to delete:");
      String? title = stdin.readLineSync();

      todoList.deleteTask(title ?? "");
    } else if (userChoice == "5") {
      print("Goodbye!");
      break;
    } else {
      print("Invalid choice.");
    }
  }
}

class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});

  void markAsDone() {
    if (isDone) {
      print("Task '$title' is already marked as done.");
    } else {
      isDone = true;
      print("Task '$title' marked as done.");
    }
  }
}

class ToDoList {
  List<Task> tasks = [];

  void addTask(Task task) {
    tasks.add(task);
  }

  List<Task> viewTasks() {
    return tasks;
  }

  void markTaskAsDone(String title) {
    for (var task in tasks) {
      if (task.title.toLowerCase() == title.toLowerCase()) {
        task.markAsDone();
        return;
      }
    }
    print("Task not found.");
  }

  void deleteTask(String title) {
    tasks.removeWhere(
      (task) => task.title.toLowerCase() == title.toLowerCase(),
    );
    print("Task deleted (if it existed).");
  }
}
