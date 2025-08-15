import 'package:flutter/material.dart';

class MoneyMGN extends StatefulWidget {
  const MoneyMGN({super.key});

  @override
  State<MoneyMGN> createState() => _MoneyMGNState();
}

class _MoneyMGNState extends State<MoneyMGN> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> _earning = [];
  List<Map<String, dynamic>> _expense = [];

  double get totalEarning => _earning.fold(0, (sum, item)=>sum+item['Amount']);
  double get totalExpanse => _expense.fold(0, (sum, item)=>sum+item['Amount']);
  double get balance => totalEarning - totalExpanse;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void addEntry(String title, double amount, DateTime date, bool isEarning){
    setState(() {
      if(isEarning){
        _earning.add({
          'Title': title,
          'Amount': amount,
          'Date': date
        });
      }else{
        _expense.add({
          'Title': title,
          'Amount': amount,
          'Date': date
        });
      }
    });
  }

  void _floatingButtonOption(BuildContext context){
    showModalBottomSheet(context: context, builder: (context){
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green
                ),
                onPressed: (){
                  Navigator.pop(context);
                  _showForm(true);
                  },
                child: Text('Earning')),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red
                ),
                onPressed: (){
                  Navigator.pop(context);
                  _showForm(false);
                },
                child: Text('Expanse'))
          ],
        ),
      );
    });
  }

  void _showForm( bool isEarning){
    TextEditingController titleController = TextEditingController();
    TextEditingController amountController = TextEditingController();
    DateTime entryTime = DateTime.now();


    showModalBottomSheet(context: context, builder: (context){
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(isEarning ? 'Add Earning' : 'Add Expense',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            ),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 20,
            ),

            TextField(

              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder()
              ),
            ),

            SizedBox(
              height: 20,
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isEarning ? Colors.green : Colors.red,
                  ),
                  onPressed: (){
                    if(titleController.text.isNotEmpty && amountController.text.isNotEmpty){
                      addEntry(titleController.text, double.parse(amountController.text), entryTime, isEarning);
                      Navigator.pop(context);
                    }
                  },
                  child: Text(isEarning ? 'Add Money' : 'Add Expanse')),
            )
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Money Managment',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 20,),),
        bottom: TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
          Tab(text: 'Earning', icon: Icon(Icons.arrow_upward,),),
          Tab(text: 'Expense', icon: Icon(Icons.arrow_downward),),
        ]),
        
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                _cutomCard(title: 'Earning',  value: totalEarning, color: Colors.green),
                _cutomCard(title: 'Expance',  value: totalExpanse, color: Colors.red),
                _cutomCard(title: 'Saving',  value: balance, color: Colors.blue),


              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: TabBarView(
                  controller: _tabController,
                  children: [
                _buildList(_earning, Colors.green, true),
                _buildList(_expense, Colors.red, false),

              ]),
            )
          ],

        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.teal,
        onPressed: ()=>_floatingButtonOption(context),
      child: Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}


Widget _cutomCard({required String title, required double value, required Color color}){
  return  Expanded(
    child: Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Text(title, style: TextStyle(fontSize: 16, color: Colors.white),),
              Text(value.toString(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),)

            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildList(List<Map<String, dynamic>> item, Color color,bool isEarning){
  return ListView.builder(
      itemCount: item.length,
      itemBuilder: (context, index){
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: color,
              child: Icon(isEarning ? Icons.arrow_upward : Icons.arrow_downward, color: Colors.white,),
            ),
            title: Text(item[index]['Title']),
            subtitle: Text(item[index]['Date'].toString()),
            trailing: Text('৳ ${item[index]['Amount']}',
            style: TextStyle(
              color: color
            ),
            ),
          ),
        );
  });

}