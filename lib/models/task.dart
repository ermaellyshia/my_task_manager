class Task {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime? dueDate; // Includes both date and time
  final String? priority;
  final String? category;
  final bool isCompleted;
  final List<String>? attendees;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.dueDate,
    this.priority,
    this.category,
    this.isCompleted = false,
    this.attendees,
  });

  Task.create({
    required this.title,
    required this.description,
    this.dueDate,
    this.priority,
    this.category,
    this.isCompleted = false,
    this.attendees,
  })  : id = '',
        createdAt = DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': createdAt,
      'dueDate': dueDate,
      'priority': priority,
      'category': category,
      'isCompleted': isCompleted,
      'attendees': attendees,
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      createdAt: (map['createdAt'] as DateTime?) ?? DateTime.now(),
      dueDate: map['dueDate'] as DateTime?,
      priority: map['priority'],
      category: map['category'],
      isCompleted: map['isCompleted'] ?? false,
      attendees: map['attendees']?.cast<String>(),
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? dueDate,
    String? priority,
    String? category,
    bool? isCompleted,
    List<String>? attendees,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      attendees: attendees ?? this.attendees,
    );
  }
}
