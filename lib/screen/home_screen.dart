import 'package:api/network_manager/product_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  ProductController controller = Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GET')),
      body: _listView(),
    );
  }

  Widget _listView() {
    return Obx(
      () => controller.isLoading.value
          ? Center(child: CircularProgressIndicator())
          : controller.products.isEmpty
          ? Center(child: Text("No item in list"))
          : ListView.builder(
              itemCount: controller.products.length,
              itemBuilder: (context, index) {
                final data = controller.products[index];
                return Card(
                  child: ListTile(
                    leading: Image.network(data.images?.first ?? ""),
                    title: Text(data.title ?? ""),
                    subtitle: Text(data.description ?? ""),
                  ),
                );
              },
            ),
    );
  }
}
