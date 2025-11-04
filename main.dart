import 'package:flutter/material.dart';

void main() {
  runApp(BillingSystem());
}

class BillingSystem extends StatefulWidget {
  const BillingSystem({super.key});

  @override
  State<BillingSystem> createState() => _BillingSystemState();
}

class _BillingSystemState extends State<BillingSystem> {
  final _formKey = GlobalKey<FormState>();
  final _productNameController = TextEditingController();
  final _productPriceController = TextEditingController();
  final _quantityController = TextEditingController();

  String _result = "";

  void _calculateBill() {
    if (_formKey.currentState!.validate()) {
      String name = _productNameController.text; // Text input
      double price = double.tryParse(_productPriceController.text) ?? 0.0;
      double quantity = double.tryParse(_quantityController.text) ?? 0.0;

      double subtotal = price * quantity;
      double gst = 0.0;
      if (subtotal > 1000) {
        gst = subtotal * 0.05;
      }
      double total = subtotal + gst;

      setState(() {
        _result =
            "Product: $name\nSubtotal: ₹${subtotal.toStringAsFixed(2)}\n"
            "GST: ₹${gst.toStringAsFixed(2)}\n"
            "Total Amount: ₹${total.toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Billing System',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Product Billing System'),
          backgroundColor: const Color.fromARGB(137, 168, 38, 38),
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Product Name
                TextFormField(
                  controller: _productNameController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: "Enter the product name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the product name";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Product Price
                TextFormField(
                  controller: _productPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Enter the product price",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the product price";
                    }
                    final price = double.tryParse(value);
                    if (price == null || price <= 0) {
                      return "Please enter a valid price";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Product Quantity
                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Enter the product quantity",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the quantity";
                    }
                    final qty = double.tryParse(value);
                    if (qty == null || qty <= 0) {
                      return "Please enter a valid quantity";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _calculateBill,
                  child: const Text('Calculate Bill'),
                ),
                const SizedBox(height: 10),

                // Result
                Text(
                  _result,
                  style: const TextStyle(color: Colors.green, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
