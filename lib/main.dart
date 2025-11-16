import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
      ),
      home: ConverterApp(),
    );
  }
}

class ConverterApp extends StatefulWidget {
  const ConverterApp({super.key});

  @override
  State<ConverterApp> createState() => _ConverterAppState();
}

class _ConverterAppState extends State<ConverterApp> {
  final mainInputController = TextEditingController();
  var output = "e.g. 100000 grams";

  String? fromDropDown;
  String? toDropDown;

  //? Conversion functionality
  void convertKgToGrams() {
    double? solution;
    var text = mainInputController.value.text;

    //? formula
    if(fromDropDown!.contains("Kg")){
      solution = 1000 * (double.tryParse(text) ?? 1);
      output = "$solution grams";
    }else if(fromDropDown!.contains("km")){
      solution=1000 * (double.tryParse(text) ?? 1);
    output = "$solution meters";
    }
    debugPrint(text);

    setState(() {
      mainInputController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Flutter Converter App",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black87,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //? Main Lable
            Text("Edit the values"),
            SizedBox(height: 8),
            TextField(
              controller: mainInputController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                fillColor: Colors.grey[200],
                filled: true,
              ),
            ),

            // ? Button At the end
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // for "From DropDown"
                DropdownButton<String>(
                  hint: Text("\"From\""),
                  value: fromDropDown,
                  items: [
                    DropdownMenuItem<String>(value: "kg", child:Text("Kg") ),
                    DropdownMenuItem<String>(value: "km", child:Text("Km") ),
                  ],
                  onChanged: (String? value) {
                    setState(() {
                      fromDropDown = value;
                    });
                  },
                ),

                // for "From DropDown"
                DropdownButton<String>(
                  hint: Text("\"To\""),
                  value: toDropDown,
                  items: [
                    DropdownMenuItem<String>(value: "g", child:Text("g") ),
                    DropdownMenuItem<String>(value: "m", child:Text("m") ),
                  ],
                  onChanged: (String? value) {
                    setState(() {
                      toDropDown = value;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: () {
                    convertKgToGrams();
                  },
                  child: Text("Convert"),
                ),
              ],
            ),

            // ? Secondary lable
            SizedBox(height: 20),
            Text(
              "After Conversion",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            Text(output),
          ],
        ),
      ),
    );
  }
}
