import 'package:flutter/material.dart';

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

          backgroundColor: Colors.brown,

          centerTitle: true,

          title: Text(
            currentTranslations['title']!,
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

        body: ListView.builder(

          padding: const EdgeInsets.all(20),

          itemCount: menuCategories.length,

          itemBuilder: (context, categoryIndex) {

            final category = menuCategories[categoryIndex];

            final translatedCategory =
                currentTranslations[category['category']] ??
                    category['category'];

            return Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 20),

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

                    return buildMenuItem(
                      name: item['name'],
                      price: item['price'],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget buildMenuItem({

  required String name,
  required String price,

}) {

  return Card(

    elevation: 4,

    margin: const EdgeInsets.only(bottom: 18),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),

    child: Padding(

      padding: const EdgeInsets.all(18),

      child: Row(

        children: [

          Container(

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(

              color: const Color(0xFFF3E2CC),

              borderRadius: BorderRadius.circular(16),
            ),

            child: const Icon(

              Icons.restaurant_menu,

              size: 34,

              color: Colors.brown,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(

            child: Text(

              name,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Text(

            price,

            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
        ],
      ),
    ),
  );
}