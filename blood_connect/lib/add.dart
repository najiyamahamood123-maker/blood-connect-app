/*import 'dart:math';

import 'package:flutter/material.dart';
class adduser extends StatefulWidget {
  const adduser({super.key});

  @override
  State<adduser> createState() => _adduserState();
}

class _adduserState extends State<adduser> {
  final bloodgroup=["A+","B+","O+","A-","B-"];
  String ? selectedgroup;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
        title: Text("add users"),
        backgroundColor: Colors.red,

      ),
      body: Padding(
      padding:const EdgeInsets.all(15),
        child:Column(children: [
        TextField(decoration: InputDecoration(
          border: OutlineInputBorder(),label: Text("donor name")
        ),),
        const SizedBox(height: 15,),
    
      
          TextField( keyboardType: TextInputType.number,maxLength: 10, decoration: InputDecoration(
            border: OutlineInputBorder(),label: Text("phone no")
          ),), const SizedBox(height: 15,),
        
        DropdownButtonFormField(
          decoration: InputDecoration(
          border: OutlineInputBorder(),label: Text("blood group")
        ),items: bloodgroup.map((e)=> DropdownMenuItem(child: Text(e),value:e,)).toList(), onChanged: (val){selectedgroup=val;}),
        const SizedBox(height: 15,),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),onPressed: (){}, child: Text("submit",
        style: TextStyle(fontSize: 20),))


        


      
      ],),
    ),);

  }
}*/


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddUser extends StatefulWidget {
  const AddUser({super.key});

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  final bloodgroup = ["A+", "B+", "O+", "A-", "B-"];
  String? selectedgroup;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  void addUser() async {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        selectedgroup == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection("donors").add({
      "name": nameController.text,
      "phone": phoneController.text,
      "blood_group": selectedgroup,
      "time": DateTime.now(),
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Added Successfully")),
    );

    nameController.clear();
    phoneController.clear();

    setState(() {
      selectedgroup = null;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Users"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Donor Name"),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Phone No"),
              ),
            ),
            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: selectedgroup,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Blood Group"),
              ),
              items: bloodgroup
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedgroup = val as String;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: addUser,
              child: const Text(
                "Submit",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}