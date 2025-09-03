import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  String? operacao = "";
  List<String>operacoes = <String>["+", "-", "*", "/"];

  void soma() {
    print(numeroUm + numeroDois);
  }

  void subtracao() {
    print(numeroUm - numeroDois);
  }

  void multiplicacao() {
    print(numeroUm * numeroDois);
  }

  void divisao() {
    print(numeroUm / numeroDois);
  }

  void calcular() {

    switch (operacao) {
      case "+":
        soma();

      case "-":
        subtracao();

      case "*":
        multiplicacao();
      
      case "/":
        divisao();

      break;
    }
  }

  void getOperacao() {
    print("Digite uma operação: ${operacoes.toString()}");
    String? entrada = stdin.readLineSync();

    if (entrada != null) {
      if (operacoes.contains(entrada)) {
        operacao = entrada;
      } else {
        print("Operação inválida.");
        getOperacao();
      }
    }
  }

  print("Digite o primeiro valor");

  String? entrada = stdin.readLineSync();

  getOperacao();
  
  print("Digite o segundo valor:");
  String? entrada2 = stdin.readLineSync();

  if (entrada != null && entrada.isNotEmpty) {
    numeroUm = double.parse(entrada);
  }

  if (entrada2 != null && entrada2.isNotEmpty) {
    numeroDois = double.parse(entrada2);
  }

  print("O resultado da operação é: ");
  calcular();

}
