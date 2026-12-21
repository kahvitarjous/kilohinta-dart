/// Price-per-kilo (kilohinta) calculations for comparing grocery offers.
/// Live calculator: https://kahvitarjous.com/kahvin-kilohinta/
library;

/// A grocery offer: shelf price in EUR and pack weight in grams.
class Offer {
  final String name;
  final double price;
  final double grams;
  const Offer(this.name, this.price, this.grams);
  double get pricePerKilo => kilohinta(price, grams);
}

double _round2(double x) => (x * 100).round() / 100;

/// EUR per kilogram for a pack, rounded to 2 decimals.
/// Example: kilohinta(6.00, 500) == 12.00.
double kilohinta(double price, double grams) {
  if (price < 0) throw ArgumentError('Price must not be negative.');
  if (grams <= 0) throw ArgumentError('Weight in grams must be positive.');
  return _round2(price / (grams / 1000));
}

/// Rank offers cheapest per kilo first.
List<Offer> rankOffers(List<Offer> offers) {
  final ranked = [...offers];
  ranked.sort((a, b) => a.pricePerKilo.compareTo(b.pricePerKilo));
  return ranked;
}

/// How much cheaper per kilo offer [a] is than offer [b] (EUR/kg).
double savingsPerKilo(Offer a, Offer b) =>
    _round2(b.pricePerKilo - a.pricePerKilo);
