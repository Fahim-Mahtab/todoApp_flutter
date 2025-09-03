import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoList extends StatelessWidget {
  const TodoList({
    super.key,
    required this.taskName,
    required this.isDone,
    this.onChanged,
    this.onDelete,
  });
  final String taskName;
  final bool isDone;
  final Function(BuildContext)? onDelete;
  final Function(bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 0),
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: Slidable(
          endActionPane: ActionPane(
            motion: StretchMotion(),
            children: [
              SlidableAction(
                onPressed: onDelete, // Pass context
                icon: (Icons.delete),
                backgroundColor: Colors.blue,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.red,
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Row(
                children: [
                  Checkbox(
                    side: BorderSide(color: Colors.white),
                    checkColor: Colors.white,
                    activeColor: Colors.green,
                    value: isDone,
                    onChanged: onChanged,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Text(
                      taskName,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                        decorationColor: Colors.black,
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
