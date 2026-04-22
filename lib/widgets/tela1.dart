import 'package:flutter/material.dart';
import '../models/Tarea.dart';

class Tela1 extends StatefulWidget {
  const Tela1({super.key});

  @override
  State<Tela1> createState() => _Tela1State();
}

class _Tela1State extends State<Tela1> {
  var listaTareas = [];
  final nombreController = TextEditingController();
  final descripcionController = TextEditingController();

  void _delete(int i){
    setState(() {
      listaTareas.removeAt(i);
    });
  }

  void _agregar(nombre, descripcion) {
    setState(() {
      listaTareas.add(
        Tarea(
        nombre: nombre, 
        descripcion: descripcion
        )
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de Tareas"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: listaTareas.isEmpty
        ? const Center(
            child: Text("No hay tareas"),
        )
        : ListView.builder(
        itemCount: listaTareas.length,
        itemBuilder:(context, index) {
          var tarea = listaTareas[index];
          return Card(
            child: ListTile(
              title: Text(tarea.nombre),
              subtitle: Text(tarea.descripcion),
              trailing: IconButton(onPressed: (){
                _delete(index);
              }, 
              icon: Icon(Icons.delete, color: Colors.red)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.add),
        onPressed: (){
          showModalBottomSheet(context: context, builder: (context){
            return Container(
              height: 400,
              width: double.infinity,
              margin: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Nueva Tarea", 
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                  SizedBox(height: 45),
                  TextField(
                    controller: nombreController,
                    decoration: InputDecoration(labelText: "Nombre"),
                  ),
                  TextField(
                    controller: descripcionController,
                    decoration: InputDecoration(labelText: "Descripción"),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(onPressed: (){
                    if (nombreController.text.isNotEmpty && descripcionController.text.isNotEmpty) {
                      _agregar(nombreController.text, descripcionController.text);
                      nombreController.clear();
                      descripcionController.clear();
                      Navigator.pop(context);
                    }
                  }, 
                  child: Text("Agregar"))
                ],
              ),
            );
          });
        }),
    );
  }
}