import 'dart:math';

// Shopping cart item class
class CartItem {
  String name;
  double price;

  CartItem(this.name, this.price);

  @override
  String toString() => "$name: \$${price.toStringAsFixed(2)}";
}

// 1. Filter items below $10 using an anonymous function
List<CartItem> filterItems(List<CartItem> items) {
  return items.where((item) => item.price >= 10).toList();
}

// 2. Higher-order function to apply discount
List<CartItem> applyDiscount(List<CartItem> items, double percent, double Function(double, double) discountFn) {
  return items.map((item) => CartItem(item.name, discountFn(item.price, percent))).toList();
}

// Discount function
double discount(double price, double percent) => price * (1 - percent / 100);

// 3. Calculate total price with optional tax
double calculateTotal(List<CartItem> items, {double taxRate = 0.0}) {
  double subtotal = items.fold(0, (sum, item) => sum + item.price);
  return subtotal * (1 + taxRate / 100);
}

// 4. Recursive factorial function
int factorial(int n) => (n <= 1) ? 1 : n * factorial(n - 1);

// 5. Apply factorial-based discount (e.g., additional discount = factorial(n) %)
// For demonstration, cap the extra discount to avoid negative/zero prices
List<CartItem> applyFactorialDiscount(List<CartItem> items) {
  int count = items.length;
  double extraDiscount = min(factorial(count).toDouble(), 50); // Cap at 50%
  return items.map((item) => CartItem(item.name, discount(item.price, extraDiscount))).toList();
}

void main() {
  // Example cart
  List<CartItem> cart = [
    CartItem("Laptop", 1200),
    CartItem("Mouse", 8.5),
    CartItem("Keyboard", 32.99),
    CartItem("USB Cable", 5),
    CartItem("Monitor", 199.99),
    CartItem("Headset", 49.99),
  ];

  print("Original cart:");
  cart.forEach(print);

  // Step 1: Filter items
  cart = filterItems(cart);
  print("\nFiltered (>= \$10):");
  cart.forEach(print);

  // Step 2: Apply 10% discount
  cart = applyDiscount(cart, 10, discount);
  print("\nAfter 10% discount:");
  cart.forEach(print);

  // Step 3: Apply tax (e.g., 8%)
  double totalWithTax = calculateTotal(cart, taxRate: 8);
  print("\nTotal with 8% tax: \$${totalWithTax.toStringAsFixed(2)}");

  // Step 4 & 5: Factorial discount
  cart = applyFactorialDiscount(cart);
  print("\nAfter factorial discount:");
  cart.forEach(print);

  // Calculate final total
  double finalTotal = calculateTotal(cart, taxRate: 8);
  print("\nFinal price after all discounts and tax: \$${finalTotal.toStringAsFixed(2)}");
}