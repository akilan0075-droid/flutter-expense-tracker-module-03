class Expense {
  final String title;
  final double amount;
  final String category;
  final String date;

  Expense({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
      'date': date,
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      date: json['date'],
    );
  }
}
