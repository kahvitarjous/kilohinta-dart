import 'package:kilohinta/kilohinta.dart';

void main() {
  print(kilohinta(6.00, 500)); // 12.0
  final ranked = rankOffers([
    Offer('Pack B', 5.49, 450),
    Offer('Pack A', 6.00, 500),
  ]);
  print(ranked.first.name); // Pack A
}
