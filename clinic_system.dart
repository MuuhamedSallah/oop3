// Enum للتخصصات
enum Specialization {General,Pediatric,Surgery,}

abstract class Person {
  String name;
  int age;

  static int personsCount = 0;

  Person(this.name, this.age) {
    personsCount++;
  }

  void displayInfo();
}


abstract class Insurable {
  void applyInsurance();
}

class Doctor extends Person {
  Specialization specialization;

  Doctor(
    String name,
    int age,
    this.specialization,
  ) : super(name, age);

  @override
  void displayInfo() {
    print(
      "Doctor Name: $name | Age: $age | Specialization: $specialization",
    );
  }
}


class Patient extends Person implements Insurable {
  
  String? insuranceCompany;

  Patient(
    String name,
    int age,
    this.insuranceCompany,
  ) : super(name, age);

  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print("$name has insurance with $insuranceCompany");
    } else {
      print("$name does not have insurance");
    }
  }

  @override
  void displayInfo() {
    print(
      "Patient Name: $name | Age: $age | Insurance: ${insuranceCompany ?? "No Insurance"}",
    );
  }
}

void main() {
  
  Doctor d1 = Doctor(
    "Ahmed",
    45,
    Specialization.Surgery,
  );

  Doctor d2 = Doctor(
    "Mona",
    38,
    Specialization.Pediatric,
  );

  
  Patient p1 = Patient(
    "Ali",
    22,
    "Egypt for insurance",
  );

  Patient p2 = Patient(
    "Sara",
    30,
    null,
  );

  
  List<Person> clinicPeople = [
    d1,
    d2,
    p1,
    p2,
  ];

  
  for (var person in clinicPeople) {
    person.displayInfo();
  }

  print("\nInsurance Info:");
  p1.applyInsurance();
  p2.applyInsurance();

  
  print("\nTotal Persons: ${Person.personsCount}");
}