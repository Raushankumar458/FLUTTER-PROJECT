import 'package:flutter/material.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
 final List<Map<String, String>> quotes = [
  {
    "text": "The only way to do great work is to love what you do.",
    "author": "Steve Jobs"
  },
  {
    "text": "Success is not final, failure is not fatal: It is the courage to continue that counts.",
    "author": "Winston Churchill"
  },
  {
    "text": "Believe you can and you're halfway there.",
    "author": "Theodore Roosevelt"
  },
  {
    "text": "Don't watch the clock; do what it does. Keep going.",
    "author": "Sam Levenson"
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Random Quote Generator",
        style: TextStyle(
          color: Colors.white,),
      ),
      
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('"${quotes[0]['text']!}"',
              style:const TextStyle(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                color: Colors.white,),
              ),
              const SizedBox(height: 20,),
              Text ("- ${quotes[0]['author']!}",
              style:  TextStyle(
                fontSize: 18,
                color: Colors.grey[300],),
              ),
               const SizedBox(height: 40,),
              //button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal, foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                   // Generate a random quote
                    final randomQuote = (quotes..shuffle()).first;
                    setState(() {
                      quotes[0] = randomQuote;
                    });
                  
                },
                child: const Text("Inspire me"),
              
              ),
            ],
          ),
        ),
      ),
    );
  }
}