class Students {
  Map<String, List<double>> students = {
    "Ahmad": [90, 50, 88],
    "Sara": [40, 50, 38],
    "Ali": [90, 50, 88],
  };

  // حساب متوسط جميع الطلاب
  double getAvg(String name) {
    List<double>? grades = students[name];
    double sum = 0;
    for (double grade in grades!) {
      sum += grade;
    }
    return sum / grades.length;
  } //end get

  // دالة غير متزامنة لجلب البيانات
  Future<Map<String, List<double>>> fetchStudents() async {
    await Future.delayed(Duration(milliseconds: 500));
    return students;
  }

  //تحديد حالة الطالب
  bool isPassing(double avg) {
    if (avg >= 60) {
      return true;
    } else {
      return false;
    }
  }
}

void main() async {
  Students s = Students();

  double anyStudents = s.getAvg("Sara");
  if (s.isPassing(anyStudents)) print("Sara ناجحة");
  print("Sara راسبة");

  Map<String, List<double>> data = await s.fetchStudents();
  print("All Students \n${data.keys}");

  print("passing Syudents");
  data.forEach((name, grades) {
    double resStudent = s.getAvg(name);
    if (s.isPassing(resStudent)) {
      print("الطالب: $name");
    }
  });
}
