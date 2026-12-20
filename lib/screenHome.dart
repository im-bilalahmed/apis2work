import 'package:apis2work/model_books.dart';
import'package:flutter/material.dart';
import 'package:http/http.dart' as http;



class Screenhome extends StatefulWidget {
  const Screenhome({super.key});

  @override
  State<Screenhome> createState() => _ScreenhomeState();
}

class _ScreenhomeState extends State<Screenhome> {

  List<ModelBooks> modelBooks =[];

  @override
  void initState() {
    super.initState();
    loadData();
  }
    loadData() async{

       String stringurl = 'https://fakeapi.extendsclass.com/books';
      Uri uri = Uri.parse(stringurl);
      var response = await http.get(uri);
      if(response.statusCode == 200){
         modelBooks = modelBooksFromJson(response.body);
         setState(() {});
        print('success ${modelBooks.length}');

      }else{
        print('failed');
      }
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      print(await http.read(Uri.https('example.com', 'foobar.txt')));
    }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text('Home Screen'),
      ),
      body: modelBooks.length > 0 ? ListView.builder(
        itemCount: modelBooks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(modelBooks[index].title),
            subtitle: Text(modelBooks[index].authors.toString()),
          );
        },
      ) : Center(
          child: CircularProgressIndicator()),
    );
  }
}
