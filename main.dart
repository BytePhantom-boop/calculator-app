import 'dart:io';

int factorial(int num) {
  int a = 1;
  for (int i = 1; i <= num; i++) {
    a *= i;
  }
  return a;
}

void tableMaker() {
  stdout.write("Input your number: ");
  int n = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= 10; i++) {
    print(i * n);
  }
}

void primeCheck() {
  stdout.write("Please input the number to be checked: ");
  int n = int.parse(stdin.readLineSync()!);
  if (n > 1) {
    bool isComposite = false;
    for (int i = 2; i < n; i++) {
      if (n % i == 0) {
        isComposite = true;
        break;
      }
    }
    if (isComposite) {
      print("Your number is composite");
    } else {
      print("Your number is prime");
    }
  } else {
    print("Number must be greater than 1");
  }
}

void basicCalculator() {
  stdout.write("Input a number: ");
  int a = int.parse(stdin.readLineSync()!);
  stdout.write("Input second number: ");
  int b = int.parse(stdin.readLineSync()!);
  stdout.write("Input the operation 1=Add, 2=Subtract, 3=Multiply, 4=Modulo: ");
  int x = int.parse(stdin.readLineSync()!);

  switch (x) {
    case 1:
      print(a + b);
      break;
    case 2:
      print(a - b);
      break;
    case 3:
      print(a * b);
      break;
    case 4:
      print(a % b);
      break;
    default:
      print("Invalid operation");
  }
}

void calculateNCR() {
  stdout.write("Enter n: ");
  int n = int.parse(stdin.readLineSync()!);
  stdout.write("Enter r: ");
  int r = int.parse(stdin.readLineSync()!);

  if (n > 0 && r > 0) {
    if (n > r) {
      int nFactorial = factorial(n);
      int rFactorial = factorial(r);
      int nrFactorial = factorial(n - r);
      print("nCr = ${nFactorial ~/ (rFactorial * nrFactorial)}");
    } else {
      print("n should be greater than r");
    }
  } else {
    print("n or r cannot be negative");
  }
}

void sumOfSeries() {
  stdout.write("Enter n: ");
  int n = int.parse(stdin.readLineSync()!);
  int evenSum = 0, oddSum = 0;
  for (int i = 2; i <= n; i += 2) {
    evenSum += i;
  }
  for (int i = 1; i <= n; i += 2) {
    oddSum += i;
  }
  print("Series result = ${oddSum - evenSum}");
}

void calculateFactorial() {
  stdout.write("Enter a number: ");
  int n = int.parse(stdin.readLineSync()!);
  if (n < 0) {
    print("Factorial is not defined for negative numbers.");
  } else {
    print("Factorial of $n = ${factorial(n)}");
  }
}

void main() {
  int choice;
  do {
    print("\n--- MAIN MENU ---");
    print("1. Calculate nCr");
    print("2. Calculator");
    print("3. Multiplication Table");
    print("4. Prime Check");
    print("5. Sum of Series (1-2+3-4+...)");
    print("6. Factorial");
    print("0. Exit");
    stdout.write("Enter choice: ");
    choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        calculateNCR();
        break;
      case 2:
        basicCalculator();
        break;
      case 3:
        tableMaker();
        break;
      case 4:
        primeCheck();
        break;
      case 5:
        sumOfSeries();
        break;
      case 6:
        calculateFactorial();
        break;
      case 0:
        print("Exiting...");
        break;
      default:
        print("Invalid choice!");
    }
  } while (choice != 0);
}