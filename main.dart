import 'dart:io';

List<Map<String, dynamic>> students = [];

void main() {
  int choice = 0;

  do {
    print("--- STUDENT SYSTEM ---");
    print("0. Search");
    print("1. Add Student");
    print("2. View");
    print("3. Update");
    print("4. Delete");
    print("5. Compute Class Average");
    print("6. Student with Highest and Lowest grade");
    print("8. Exit");
    stdout.write("Enter choice: ");
    
    String? input = stdin.readLineSync();
    choice = int.parse(input!);

    if (choice == 0) {


      stdout.write("Enter name to search: ");
      String name = stdin.readLineSync()!;
      bool found = false;

      for (var s in students) {
        if (s['name'] == name) {
          print("Found: ${s['name']} | ${s['course']} | ${s['grade']}");
          found = true;
        }
      }
      if (!found) {
        print("Student not found.");
      }

    } else if (choice == 1) {


      stdout.write("Enter Name: ");
      String name = stdin.readLineSync()!;
      
      stdout.write("Enter Course: ");
      String course = stdin.readLineSync()!;
      
      stdout.write("Enter Grade: ");
      double grade = double.parse(stdin.readLineSync()!);


      Map<String, dynamic> newStudent = {
        'name': name,
        'course': course,
        'grade': grade,
      };

      students.add(newStudent);
      print("Student added!");

    } else if (choice == 2) {


      if (students.isEmpty) {
        print("Student Not Found");
      } else {
        print("\n--- Student List ---");
        for (int i = 0; i < students.length; i++) {
          print("$i) Name: ${students[i]['name']}, Course: ${students[i]['course']}, Grade: ${students[i]['grade']}");
        }
      }

    } else if (choice == 3) {


      stdout.write("Enter index number to update: ");
      int index = int.parse(stdin.readLineSync()!);

      if (index >= 0 && index < students.length) {
        stdout.write("Enter new Name: ");
        students[index]['name'] = stdin.readLineSync()!;

        stdout.write("Enter new Course: ");
        students[index]['course'] = stdin.readLineSync()!;

        stdout.write("Enter new Grade: ");
        students[index]['grade'] = double.parse(stdin.readLineSync()!);

        print("Update Done");
      } else {
        print("Invalid");
      }

    } else if (choice == 4) {


      stdout.write("Enter index number to delete: ");
      int index = int.parse(stdin.readLineSync()!);

      if (index >= 0 && index < students.length) {
        students.removeAt(index);
        print("Student Deleted");
      } else {
        print("Invalid");
      }

    } else if (choice == 5) {


      if (students.isEmpty) {
        print("No students to calculate");
      } else {
        double total = 0;
        for (var s in students) {
          total += s['grade'];
        }
        double average = total / students.length;
        print("Class Average: $average");
      }

    } else if (choice == 6) {


      if (students.isEmpty) {
        print("No students.");
      } else {
        var highest = students[0];
        var lowest = students[0];

        for (var s in students) {
          if (s['grade'] > highest['grade']) {
            highest = s;
          }
          if (s['grade'] < lowest['grade']) {
            lowest = s;
          }
        }

        print("Highest Grade: ${highest['name']} (${highest['grade']})");
        print("Lowest Grade: ${lowest['name']} (${lowest['grade']})");
      }

    } else if (choice == 8) {
      print("Exiting...");
    } else {
      print("Invalid");
    }

  } while (choice != 8);
}
