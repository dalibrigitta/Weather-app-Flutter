import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherService {
  
  final String apiKey = '6bf1b019a26893adad5deb5b97a24c69';




 
  Future<Map<String, dynamic>> getWeather(String city) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body); 
    } else {
      throw Exception('Hiba történt: ${response.statusCode}');
    }
  }
}
