import 'package:crud_op/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomePage extends StatelessWidget {
  final UserController controller = Get.put(UserController());
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD with GetX")),

      body: Column(
        children: [

          // Input Field
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: textController,
              decoration: InputDecoration(
                labelText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          // Add Button
          ElevatedButton(
            onPressed: () {
              controller.addUser(textController.text);
              textController.clear();
            },
            child: Text("Add"),
          ),

          // List View
          Expanded(
            child: Obx(() => ListView.builder(
                  itemCount: controller.users.length,
                  itemBuilder: (context, index) {
                    var user = controller.users[index];

                    return ListTile(
                      title: Text(user.name),

                      // UPDATE
                      onTap: () {
                        Get.defaultDialog(
                          title: "Update",
                          content: TextField(
                            onSubmitted: (value) {
                              controller.updateUser(user.id, value);
                              Get.back();
                            },
                          ),
                        );
                      },

                      // DELETE
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          controller.deleteUser(user.id);
                        },
                      ),
                    );
                  },
                )),
          ),
        ],
      ),
    );
  }
}