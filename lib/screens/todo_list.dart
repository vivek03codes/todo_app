import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/bloc/task_bloc.dart';
import 'package:todo_app/screens/add_todo.dart';

import '../bloc/task_event.dart';
import '../model/Task.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Todo List",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20.0,
          ),
        ),
        elevation: 1.4,
        surfaceTintColor: Colors.white,
      ),
      body: _body(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/add-todo");
        },
        child: Icon(Icons.add, color: Colors.black,),
      ),
    );
  }

  Widget _body() {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (BuildContext context, state) {
        if (state.tasks.isEmpty) {
          return const Center(child: Text('No tasks yet.'));
        }

        return ListView.separated(
          itemBuilder: (context, index) {
            final task = state.tasks[index];
            return _todoWidget(task, context);
          },
          separatorBuilder: (context, index) => const SizedBox(height: 20.0),
          itemCount: state.tasks.length,
        );
      },
    );
  }

  Widget _todoWidget(Task task, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.9))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: Checkbox(
          value: task.isDone,
          shape: const CircleBorder(),
          onChanged: (_) {
            context.read<TaskBloc>().add(ToggleTask(task.id));
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: task.isDone ? TextDecoration.lineThrough : null,
            color: task.isDone ? Colors.grey : Colors.black,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: () {
            context.read<TaskBloc>().add(DeleteTask(task.id));
          },
        ),
      ),
    );
  }
}
