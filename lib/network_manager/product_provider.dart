import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../model/product_model.dart';

class ProductController extends GetxController {
  final Dio dio = Dio();
  var isLoading = false.obs;
  var products = <ProductModel>[].obs;

  Future<void> get() async {
    try {
      isLoading.value = true;
      final response = await dio.get(
        'https://api.escuelajs.co/api/v1/products',

      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        products.value = data
            .map((item) => ProductModel.fromJson(item))
            .toList();
        print(products);
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> post() async {
    try {
      isLoading.value = true;
      final response = await dio.post(
        'https://api.escuelajs.co/api/v1/products',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        products.value = data
            .map((item) => ProductModel.fromJson(item))
            .toList();
        print(products);
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> put() async {
    try {
      isLoading.value = true;
      final response = await dio.post(
        'https://api.escuelajs.co/api/v1/products',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        products.value = data
            .map((item) => ProductModel.fromJson(item))
            .toList();
        print(products);
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> delete() async {
    try {
      isLoading.value = true;
      final response = await dio.post(
        'https://api.escuelajs.co/api/v1/products',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        products.value = data
            .map((item) => ProductModel.fromJson(item))
            .toList();
        print(products);
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    get();
    // TODO: implement onInit
    super.onInit();
  }
}
