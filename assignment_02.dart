import 'dart:io';

String readText(String label) {
  stdout.write('$label: ');
  final s = stdin.readLineSync();
  if (s == null) throw const FormatException('Input ended early');
  return s.trim();
}

int integer(String label) => int.parse(readText(label));
num number(String label) => num.parse(readText(label));
void nonnegative(int n) {
  if (n < 0) throw ArgumentError('Count must be nonnegative');
}

List<int> naturalNumbers(int n) {
  nonnegative(n);
  return [for (var i = 1; i <= n; i++) i];
}

int sum(List<int> values) {
  var total = 0;
  for (final n in values) {
    total += n;
  }
  return total;
}

List<int> multiplicationTable(int n) => [for (var i = 1; i <= 10; i++) n * i];
List<int> oddNumbers(int n) {
  nonnegative(n);
  final values = <int>[];
  for (var i = 0; i < n; i++) {
    values.add(2 * i + 1);
  }
  return values;
}

List<int> countSigns(List<num> values) {
  var positive = 0, negative = 0, zero = 0;
  for (final n in values) {
    if (n > 0) {
      positive++;
    } else if (n < 0) {
      negative++;
    } else {
      zero++;
    }
  }
  return [positive, negative, zero];
}

BigInt factorial(int n) {
  nonnegative(n);
  var result = BigInt.one;
  for (var i = 2; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

BigInt reverseDigits(BigInt value) {
  final negative = value.isNegative;
  var remaining = value.abs(), reversed = BigInt.zero;
  final ten = BigInt.from(10);
  while (remaining > BigInt.zero) {
    reversed = reversed * ten + remaining % ten;
    remaining = remaining ~/ ten;
  }
  return negative ? -reversed : reversed;
}

List<int> divisibleByFiveAndSix() {
  final values = <int>[];
  for (var n = 100; n <= 1000; n++) {
    if (n % 5 == 0 && n % 6 == 0) values.add(n);
  }
  return values;
}

bool isPrime(int n) {
  if (n < 2) return false;

  for (var d = 2; d <= n ~/ d; d++) {
    if (n % d == 0) return false;
  }
  return true;
}

BigInt integerPower(int base, int exponent) {

  nonnegative(exponent);
  var result = BigInt.one;
  for (var i = 0; i < exponent; i++) {
    result *= BigInt.from(base);
  }
  return result;
}

List<num> minMax(List<num> values) {
  if (values.isEmpty) throw ArgumentError('Enter at least one number');
  var smallest = values.first, largest = values.first;
  for (var i = 1; i < values.length; i++) {
    if (values[i] < smallest) smallest = values[i];
    if (values[i] > largest) largest = values[i];
  }
  return [smallest, largest];
}

List<num> readNumbers() {
  final count = integer('How many numbers');
  nonnegative(count);
  return [for (var i = 0; i < count; i++) number('Number ${i + 1}')];
}

void check(bool ok) {
  if (!ok) throw StateError('Self-test failed');
}

void selfTest() {
  check(
    naturalNumbers(5).join(' ') == '1 2 3 4 5' &&
        sum(naturalNumbers(5)) == 15 &&
        naturalNumbers(0).isEmpty,
  );
  check(
    multiplicationTable(-3).last == -30 &&
        multiplicationTable(0).every((n) => n == 0),
  );
  check(
    oddNumbers(10).length == 10 &&
        oddNumbers(10).last == 19 &&
        sum(oddNumbers(10)) == 100,
  );
  check(countSigns([2, -1, 0, 0]).join(',') == '1,1,2');
  check(factorial(0) == BigInt.one && factorial(5) == BigInt.from(120));
  check(factorial(21).toString() == '51090942171709440000');
  check(
    reverseDigits(BigInt.from(-1200)) == BigInt.from(-21) &&
        reverseDigits(BigInt.zero) == BigInt.zero,
  );
  final d = divisibleByFiveAndSix();
  check(
    d.first == 120 && d.last == 990 && d.every((n) => n % 5 == 0 && n % 6 == 0),
  );
  check(
    !isPrime(-3) &&
        !isPrime(0) &&
        !isPrime(1) &&
        isPrime(2) &&
        !isPrime(9) &&
        isPrime(17),
  );
  check(
    integerPower(2, 3) == BigInt.from(8) &&
        integerPower(-2, 3) == BigInt.from(-8) &&
        integerPower(7, 0) == BigInt.one,
  );
  check(minMax([-8, -2, -5]).join(',') == '-8,-2');
  var rejected = false;
  try {
    minMax([]);
  } on ArgumentError {
    rejected = true;
  }
  check(rejected);
  print('Assignment 2 self-tests passed');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    selfTest();
    return;
  }
  try {
    final q = args.isEmpty ? integer('Question 1-10') : int.parse(args.first);
    switch (q) {
      case 1:
        final a = naturalNumbers(integer('n'));
        print(a.join(' '));
        print('Sum = ${sum(a)}');
        break;
      case 2:
        final n = integer('n'), table = multiplicationTable(n);
        for (var i = 0; i < 10; i++) {
          print('$n x ${i + 1} = ${table[i]}');
        }
        break;
      case 3:
        final a = oddNumbers(integer('Number of odd terms'));
        print(a.join(' '));
        print('Sum = ${sum(a)}');
        break;
      case 4:
        final c = countSigns(readNumbers());
        print('Positive: ${c[0]}\nNegative: ${c[1]}\nZeros: ${c[2]}');
        break;
      case 5:
        print(factorial(integer('n')));
        break;
      case 6:
        print(reverseDigits(BigInt.parse(readText('Integer'))));
        break;
      case 7:
        print(divisibleByFiveAndSix().join(' '));
        break;
      case 8:
        print(isPrime(integer('Integer')) ? 'yes' : 'no');
        break;
      case 9:
        print(integerPower(integer('Base'), integer('Nonnegative exponent')));
        break;
      case 10:
        final r = minMax(readNumbers());
        print('Maximum: ${r[1]}\nMinimum: ${r[0]}');
        break;
      default:
        print('Choose a question from 1 to 10.');
    }
  } on FormatException catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  } on ArgumentError catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  }
}
