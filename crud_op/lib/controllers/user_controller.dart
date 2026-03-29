import 'package:crud_op/models/user_model.dart';
import 'package:get/get.dart';


class UserController extends GetxController {
  var users = <User>[].obs;

  int _idCounter = 0;

  // CREATE
  void addUser(String name) {
    users.add(User(id: _idCounter++, name: name));
  }

  // READ (automatically handled by Obx)

  // UPDATE
  void updateUser(int id, String newName) {
    int index = users.indexWhere((user) => user.id == id);
    if (index != -1) {
      users[index].name = newName;
      users.refresh(); // Important
    }
  }

  // DELETE
  void deleteUser(int id) {
    users.removeWhere((user) => user.id == id);
  }
}