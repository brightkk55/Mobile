
import 'package:material_ui/material_ui.dart';
import 'foodMenu.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'ร้านนี้อร่อย'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("ผัดซีอิ๋ว", "50", "assets/images/padCeww.jpeg"),
    foodMenu("ราดหน้า", "50", "assets/images/Ratna.jpeg"),
    foodMenu("สัมตำ", "70", "assets/images/somtum.jpg"),
  ];
  int number = 0;
  int totalDish = 0;
  int totalPrice = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> data = getata(number);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index){
          foodMenu food = menu[index];
          return ListTile(
            leading: Image.asset(food.img),
            title: Text(
              "${index + 1}. " + food.name,
              style: TextStyle(fontSize: 20,
              color: Colors.red,)
            ),
            subtitle: Text("ราคา " + food.price + " บาท"),
            onTap: (){
              //print("คุณเลือกเมนู คือ " + food.name);
              setState(() {
                totalDish++;
                totalPrice += int.parse(food.price);
              });
              AlertDialog alert = AlertDialog(
                title: Text("คุณเลือกเมนู คือ " + food.name + "\n รวมทั้งหมด $totalDish จาน" + "\n ราคารวม $totalPrice บาท"),
              );
              showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return alert;
                         }
              );
            },
          );
        },
        //children: data,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> getata(int numList) {
    List<Widget> data = [];

    data.add(
      Column(
        children: [
          const Text(
            'กดปุ่ม ครั้งที่',
            style: TextStyle(fontSize: 40, color: Colors.red),
          ),
          Text(
            '$number',
            style: const TextStyle(fontSize: 40, color: Colors.green),
          ),
        ],
      ),
    );

    for (var i = 1; i <= numList; i++) {
      var menu = ListTile(
        title: Text('เมนูที่ : $i'),
        subtitle: Text('หัวข้อย่อยที่ $i'),
      );

      data.add(menu);
    }

    return data;
  }
}
