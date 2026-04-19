import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 5),
    ),
  );

  final String baseUrl = "https://69e3871a3327837a155341a8.mockapi.io/login/";

  // ================= LOGIN =================
  Future<List<dynamic>> login() async {
    try {
      final response = await _dio.get("$baseUrl/login");

      print("DATA API: ${response.data}"); // debug

      return response.data is List ? response.data : [];
    } catch (e) {
      print("Lỗi API: $e");
      return [];
    }
  }

  // ================= SIGNUP =================
  Future<bool> signup({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        "$baseUrl/login",
        data: {"username": username.trim(), "password": password.trim()},
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("Lỗi đăng ký: $e");
      return false;
    }
  }

  // ================= RESET PASSWORD =================
  Future<bool> resetPassword({required String email}) async {
    await Future.delayed(Duration(seconds: 1));
    return true;
  }
}
