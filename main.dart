import 'dart:io';

void main () {
    // this is for student grade calulator

    const minimumGrade = 60.0;  // for computation
    const maximumGrade = 100.0;
    const assignmentWeight = 0.2;
    const midtermWeight = 0.3;
    const finalExamWeight = 0.5;

    stdout.write("Enter your name: "); 
    String? name = stdin.readLineSync();

try {  

    stdout.write("Enter your Assignment Score: "); 
    double? assignment = double.parse(stdin.readLineSync()!);
   
    stdout.write("Enter your Midterm Score: "); 
    double? midterm = double.parse(stdin.readLineSync()!);
   
    stdout.write("Enter your Final Exam Score: "); 
    double? finals = double.parse(stdin.readLineSync()!);


//for calculate sa final grade using weights
  double finalGrade = (assignment *assignmentWeight) + (midterm * midtermWeight) + (finals * finalExamWeight);
 
  String? message;

  if (finalGrade <= minimumGrade ) { 
  } else if (finalGrade <= maximumGrade){ //para ma determine kung nakapasa ba or hinde
    message = "Passed";
  }

  // dito naman ica call out nya isa isa tapos mag a appear yung ininput mo na grades
  print("== FINAL OUTPUT ==");    
  print("Student Name: ${name}");
  print("Assignment Score: ${assignment}");  
  print("MidtermScore: ${midterm}");
  print("Final Exam Score: ${finals}");
  print("Final Grade: ${finalGrade}");
  print("YOUR REMARKS: ${message}");

  } catch (e) {
    print("Error: Please enter a valid decimal number.");  
 }

}
