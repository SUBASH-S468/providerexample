import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/counterprovider.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
     final counterProvider = Provider.of<CounterProvider>(context);
     final counter = counterProvider.counter;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Provider Counter"),
      ),
      body: Center(
        child: Text(
          'you pressed button for\n $counter times',
          textAlign: TextAlign.center,
         
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
//       floatingActionButton: FloatingActionButton(onPressed: (){
// counterProvider.incrementCounter();
//       },
//       child: Icon(Icons.plus_one),
      
//       ),
      
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterProvider.incrementCounter();
            },
            child: const Icon(Icons.plus_one),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              counterProvider.decrementCounter();
            },
            child: const Icon(Icons.exposure_minus_1),
          ),
        ],
      ),
    );
  }
}
