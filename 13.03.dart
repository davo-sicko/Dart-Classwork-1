import 'dart:convert';
import 'dart:io';

// Задача 1
String formatName(
  String name,
  String surname,
  String? lastName) {

  String text;

  if (lastName == null) {
    text = "Привет, $surname $name";
  } else {
    text = "Привет, $surname $name $lastName";
  }
  return text;
}

// Задача 3
void countSigns(List<int> digits) {
  List<int> negatives = [];
  List<int> positives = [];
  List<int> nulls = [];

  for (int digit in digits) {
    if (digit == 0) {
      nulls.add(digit);
    } else if(digit < 0) {
      negatives.add(digit);
    } else {
      positives.add(digit);
    }
  }

  print("1 список нулей: $nulls");
  print("2 список отрицательных чисел: $negatives");
  print("3 список положительный чисел: $positives");
}

// Задача 2
double calculate() {
  print("Введите число a: ");
  var a1 = stdin.readLineSync();
  int a = int.parse(a1!);

  stdout.write("Введите число b: ");
  var b1 = stdin.readLineSync();
  int b = int.parse(b1!);

  print("Калькулятор");
  print("1. Сложение");
  print("2. Вычитание");
  print("3. Умножение");
  print("4. Деление");
  print("");

  print("Что вы хотите выполнить с числами?");
  var choice1 = stdin.readLineSync();
  int choice = int.parse(choice1!);

  switch(choice) {
    case 1:
      return a + b.toDouble();
    case 2:    
      return a - b.toDouble();
    case 3:
      return a * b.toDouble();
    case 4:
      if (b == 0) {
        print("На ноль делить нельзя!");
        return 0;
      } else {
        return a / b.toDouble();
      }
    default:
      print("Неверный выбор!");
      return 0;
  }
}

// Задача 4
List<int> transformList(List<int> numbers, int Function(int) f) {
  List<int> result = [];
  for (int n in numbers) {
    result.add(f(n));
  }
  return result;
}

// Задача 5
int sumDigits(int n) {
  if (n < 10) return n;
  return (n % 10) + sumDigits(n ~/ 10);
}

void main() {
  print("Выбери пожалуйста, что хотите сделать:");
  print("1. Форматирование ФИО");
  print("2. Калькулятор");
  print("3. Анализ списка чисел");
  print("4. Преобразование списка");
  print("5. Сумма цифр числа");
  
  var choice1 = stdin.readLineSync()!;
  int choice = int.parse(choice1);

  switch(choice) {
    case 1:
      stdout.write("Введите ваше имя: ");
      var name = stdin.readLineSync()!;

      stdout.write("Введите вашу фамилию: ");
      var surname = stdin.readLineSync()!;
      
      stdout.write("Введите ваше отечество: ");
      var lastName = stdin.readLineSync();

      String result = formatName(name, surname, lastName);
      print(result);
      break;
      
    case 2:
      double res = calculate();
      print("Результат: $res");
      break;
      
    case 3:
      var digits = [1, 2, 3, 0, -1, -2, -3];
      print("Исходный список: $digits");
      countSigns(digits);
      break;
      
    case 4:
      print("Введите числа через пробел:");
      var input = stdin.readLineSync()!;
      List<int> nums = input.split(' ').map(int.parse).toList();
      
      print("Выберите действие:");
      print("1. Квадрат");
      print("2. Сложение");
      print("3. Умножение");
      var c = stdin.readLineSync()!;
      
      List<int> res;
      if (c == "1") {
        res = transformList(nums, (x) => x * x);
      } else if (c == "2") {
        print("Введите число для сложения:");
        int num = int.parse(stdin.readLineSync()!);
        res = transformList(nums, (x) => x + num);
      } else {
        print("Введите число для умножения:");
        int num = int.parse(stdin.readLineSync()!);
        res = transformList(nums, (x) => x * num);
      }
      
      print("Результат: $res");
      break;
      
    case 5:
      print("Введите число:");
      int n = int.parse(stdin.readLineSync()!);
      print("Сумма цифр: ${sumDigits(n)}");
      break;
  }
}