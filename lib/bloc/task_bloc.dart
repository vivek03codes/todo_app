import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/bloc/task_event.dart';
import 'package:todo_app/model/Task.dart';

class TaskState {
  final List<Task> tasks;

  TaskState({this.tasks = const []});

  TaskState copyWith({List<Task>? tasks}) {
    return TaskState(tasks: tasks ?? this.tasks);
  }
}

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc(): super(TaskState()) {
    on<AddTask>((event, emit) {
      emit(TaskState(tasks: List.from(state.tasks)..add(event.task)));
    });

    on<DeleteTask>((event, emit) {
      emit(TaskState(tasks: state.tasks.where((t) => t.id != event.id).toList()));
    });

    on<ToggleTask>((event, emit) {
      final updated = state.tasks.map((task) {
        if (task.id == event.id) {
          return task.copyWith(isDone: !task.isDone);
        }
        return task;
      }).toList();
      emit(state.copyWith(tasks: updated));
    });
  }
}