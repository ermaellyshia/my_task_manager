import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onEdit,
    required this.onDelete,
  });

  Color _getPriorityColor(String? priority) {
    switch (priority?.toLowerCase()) {
      case 'high':
        return const Color(0xFFE74C5E);
      case 'medium':
        return const Color(0xFFFFB800);
      case 'low':
        return const Color(0xFF27AE60);
      default:
        return const Color(0xFF2D2D5E);
    }
  }

  String _getPriorityLabel(String? priority) {
    return priority?.toUpperCase() ?? 'NORMAL';
  }

  Color _getCategoryColor(String? category) {
    final colors = {
      'Design': const Color(0xFF2D2D5E),
      'Development': const Color(0xFF27AE60),
      'Client': const Color(0xFFE74C5E),
      'Team': const Color(0xFFFFB800),
      'General': const Color(0xFF4A4A6A),
    };
    return colors[category] ?? const Color(0xFF2D2D5E);
  }

  String _getDueStatus() {
    if (task.dueDate == null) return '';

    final now = DateTime.now();
    final difference = task.dueDate!.difference(now);

    if (difference.inDays < 0) {
      return '⚠️ Overdue';
    } else if (difference.inDays == 0) {
      return '🔑 Due Today';
    } else if (difference.inDays == 1) {
      return '📅 Due in 1 day';
    } else if (difference.inDays <= 7) {
      return '📅 Due in ${difference.inDays} days';
    } else {
      return '📅 Due on ${DateFormat('MMM d').format(task.dueDate!)}';
    }
  }

  Color _getDueStatusColor() {
    if (task.dueDate == null) return Colors.grey;

    final now = DateTime.now();
    final difference = task.dueDate!.difference(now);

    if (difference.inDays < 0) {
      return const Color(0xFFE74C5E);
    } else if (difference.inDays == 0) {
      return const Color(0xFFFFB800);
    } else if (difference.inDays <= 3) {
      return const Color(0xFFFF8C00);
    } else {
      return const Color(0xFF27AE60);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dueStatus = _getDueStatus();
    final dueStatusColor = _getDueStatusColor();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A0A1A).withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onEdit,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header - Category & Priority
                Row(
                  children: [
                    // Category Badge
                    if (task.category != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(task.category)
                              .withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _getCategoryColor(task.category)
                                .withOpacity(0.15),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          task.category!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _getCategoryColor(task.category),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    const Spacer(),
                    // Priority Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color:
                            _getPriorityColor(task.priority).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _getPriorityColor(task.priority),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _getPriorityLabel(task.priority),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _getPriorityColor(task.priority),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  task.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A0A1A),
                    fontSize: 17,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                // Description
                if (task.description.isNotEmpty)
                  Text(
                    task.description,
                    style: const TextStyle(
                      color: Color(0xFF4A4A6A),
                      fontSize: 14,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 14),

                // Due Status
                if (dueStatus.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: dueStatusColor.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: dueStatusColor.withOpacity(0.15),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.alarm,
                          size: 16,
                          color: dueStatusColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          dueStatus,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: dueStatusColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 14),

                // Footer - Created Time & Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: const Color(0xFF8A8AAE),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatTime(task.createdAt),
                          style: const TextStyle(
                            color: Color(0xFF8A8AAE),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F1F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            onPressed: onEdit,
                            color: const Color(0xFF2D2D5E),
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            padding: const EdgeInsets.all(8),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF0F0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.delete_outline, size: 18),
                            onPressed: onDelete,
                            color: const Color(0xFFE74C5E),
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            padding: const EdgeInsets.all(8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime date) {
    return DateFormat('MMM d, yyyy • hh:mm a').format(date);
  }
}
