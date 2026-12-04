import 'dart:io';

int readInt(String label) {
  stdout.write('$label: ');
  return int.parse(stdin.readLineSync()!);
}

void main() {
  int q = readInt('Question number (1-10)');

  if (q == 1) {
    int n = readInt('Enter n');
    int sum = 0;
    for (int i = 1; i <= n; i++) {
      print(i);
      sum += i;
    }
    print('Sum = $sum');
  } else if (q == 2) {
    int n = readInt('Enter n');
    for (int i = 1; i <= 10; i++) {
      print('$n x $i = ${n * i}');
    }
  } else if (q == 3) {
    int n = readInt('Number of odd terms');
    int sum = 0;
    for (int i = 0; i < n; i++) {
      int odd = 2 * i + 1;
      print(odd);
      sum += odd;
    }
    print('Sum = $sum');
  } else if (q == 4) {
    int count = readInt('How many numbers');
    int positive = 0;
    int negative = 0;
    int zeros = 0;
    for (int i = 1; i <= count; i++) {
      int x = readInt('Number $i');
      if (x > 0) {
        positive++;
      } else if (x < 0) {
        negative++;
      } else {
        zeros++;
      }
    }
    print('Positive: $positive');
    print('Negative: $negative');
    print('Zeros: $zeros');
  } else if (q == 5) {
    int n = readInt('Enter n');
    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    print(result);
  } else if (q == 6) {
    int n = readInt('Enter an integer');
    bool negative = n < 0;
    if (negative) {
      n = -n;
    }
    int reversed = 0;
    while (n > 0) {
      reversed = reversed * 10 + n % 10;
      n = n ~/ 10;
    }
    if (negative) {
      reversed = -reversed;
    }
    print(reversed);
  } else if (q == 7) {
    for (int i = 100; i <= 1000; i++) {
      if (i % 5 == 0 && i % 6 == 0) {
        stdout.write('$i ');
      }
    }
    print('');
  } else if (q == 8) {
    int n = readInt('Enter an integer');
    bool prime = n >= 2;
    for (int d = 2; d * d <= n; d++) {
      if (n % d == 0) {
        prime = false;
        break;
      }
    }
    if (prime) {
      print('yes');
    } else {
      print('no');
    }
  } else if (q == 9) {
    int base = readInt('Enter base');
    int exponent = readInt('Enter exponent');
    int result = 1;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    print(result);
  } else if (q == 10) {
    int count = readInt('How many numbers');
    int largest = 0;
    int smallest = 0;
    for (int i = 1; i <= count; i++) {
      int x = readInt('Number $i');
      if (i == 1) {
        largest = x;
        smallest = x;
      }
      if (x > largest) {
        largest = x;
      }
      if (x < smallest) {
        smallest = x;
      }
    }
    print('Maximum: $largest');
    print('Minimum: $smallest');
  } else {
    print('Choose a question from 1 to 10.');
  }
}
