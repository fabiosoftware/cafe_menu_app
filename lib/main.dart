import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/menu_data.dart';
import 'translations/translations.dart';

void main() {
  runApp(const CafeMenuApp());
}

class CafeMenuApp extends StatefulWidget {
  const CafeMenuApp({super.key});

  @override
  State<CafeMenuApp> createState() => _CafeMenuAppState();
}

class _CafeMenuAppState extends State<CafeMenuApp> {

  String currentLanguage = 'pt';

  final List<Map<String, dynamic>> cartItems = [];

  void addToCart(Map<String, dynamic> item) {

    setState(() {

      cartItems.add(item);
    });
  }

  void clearCart() {

    setState(() {

      cartItems.clear();
    });
  }

  double calculateTotal() {

    double total = 0;

    for (var item in cartItems) {

      String priceText = item['price']
          .replaceAll('R\$', '')
          .replaceAll('.', '')
          .replaceAll(',', '.')
          .trim();

      total += double.tryParse(priceText) ?? 0;
    }

    return total;
  }

  Future<void> sendOrderToWhatsApp() async {

    if (cartItems.isEmpty) {
      return;
    }

    String message = 'Pedido Cafe Menu%0A%0A';

    for (var item in cartItems) {

      message +=
      '${item['code']} - ${item['name']} (${item['price']})%0A';
    }

    message +=
    '%0ATotal: R\$ ${calculateTotal().toStringAsFixed(2)}';

    final Uri whatsappUrl = Uri.parse(
      'https://wa.me/?text=$message',
    );

    if (await canLaunchUrl(whatsappUrl)) {

      await launchUrl(
        whatsappUrl,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final currentTranslations = translations[currentLanguage]!;

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Cafe Menu',

      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),

      home: Scaffold(

        backgroundColor: const Color(0xFFF5E6D3),

        appBar: AppBar(

          elevation: 0,

          backgroundColor: Colors.brown,

          centerTitle: true,

          title: Text(
            '${currentTranslations['title']} (${cartItems.length})',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          actions: [

            Padding(

              padding: const EdgeInsets.only(right: 12),

              child: DropdownButton<String>(

                value: currentLanguage,

                dropdownColor: Colors.brown,

                underline: Container(),

                iconEnabledColor: Colors.white,

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),

                items: const [

                  DropdownMenuItem(
                    value: 'pt',
                    child: Text('PT'),
                  ),

                  DropdownMenuItem(
                    value: 'en',
                    child: Text('EN'),
                  ),

                  DropdownMenuItem(
                    value: 'es',
                    child: Text('ES'),
                  ),

                  DropdownMenuItem(
                    value: 'fr',
                    child: Text('FR'),
                  ),

                  DropdownMenuItem(
                    value: 'it',
                    child: Text('IT'),
                  ),

                  DropdownMenuItem(
                    value: 'de',
                    child: Text('DE'),
                  ),

                  DropdownMenuItem(
                    value: 'jp',
                    child: Text('JP'),
                  ),
                ],

                onChanged: (value) {

                  setState(() {

                    currentLanguage = value!;
                  });
                },
              ),
            ),
          ],
        ),

        body: Column(

          children: [

            if (cartItems.isNotEmpty)

              Container(

                width: double.infinity,

                padding: const EdgeInsets.all(16),

                color: Colors.brown.shade100,

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [

                        Text(

                          'Meu Pedido (${cartItems.length})',

                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown,
                          ),
                        ),

                        ElevatedButton(

                          onPressed: clearCart,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),

                          child: const Text('Limpar'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    ...cartItems.map(

                          (item) => Padding(

                        padding: const EdgeInsets.only(bottom: 8),

                        child: Text(

                          '${item['code']} - ${item['name']} (${item['price']})',

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const Divider(height: 30),

                    Text(

                      'Total: R\$ ${calculateTotal().toStringAsFixed(2)}',

                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(

                      width: double.infinity,

                      child: ElevatedButton.icon(

                        onPressed: sendOrderToWhatsApp,

                        icon: const Icon(Icons.send),

                        label: const Text(
                          'Enviar Pedido',
                        ),

                        style: ElevatedButton.styleFrom(

                          backgroundColor: Colors.green,

                          foregroundColor: Colors.white,

                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            Expanded(

              child: ListView(

                padding: const EdgeInsets.all(20),

                children: [

                  const SizedBox(height: 10),

                  const Center(

                    child: Column(

                      children: [

                        Icon(
                          Icons.coffee,
                          size: 70,
                          color: Colors.brown,
                        ),

                        SizedBox(height: 10),

                        Text(
                          'Taste • Culture • Experience',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  ...List.generate(

                    menuCategories.length,

                        (categoryIndex) {

                      final category = menuCategories[categoryIndex];

                      final translatedCategory =
                          currentTranslations[category['category']] ??
                              category['category'];

                      return Column(

                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(

                            translatedCategory,

                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          ),

                          const SizedBox(height: 20),

                          ...List.generate(

                            category['items'].length,

                                (itemIndex) {

                              final item = category['items'][itemIndex];

                              final translatedName =
                                  currentTranslations[item['name']] ??
                                      item['name'];

                              return buildMenuItem(

                                code: item['code'],
                                name: translatedName,
                                price: item['price'],

                                onAdd: () {

                                  addToCart({
                                    'code': item['code'],
                                    'name': translatedName,
                                    'price': item['price'],
                                  });
                                },
                              );
                            },
                          ),

                          const SizedBox(height: 20),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildMenuItem({

  required String code,
  required String name,
  required String price,
  required VoidCallback onAdd,

}) {

  return Card(

    elevation: 5,

    color: Colors.white,

    margin: const EdgeInsets.only(bottom: 18),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),

    child: Padding(

      padding: const EdgeInsets.all(18),

      child: Row(

        children: [

          Container(

            width: 70,

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color: Colors.brown,

              borderRadius: BorderRadius.circular(16),
            ),

            child: Center(

              child: Text(

                code,

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(

                  name,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(

                  price,

                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.brown,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(

            onPressed: onAdd,

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown,
              foregroundColor: Colors.white,
            ),

            child: const Text('+ Adicionar'),
          ),
        ],
      ),
    ),
  );
}