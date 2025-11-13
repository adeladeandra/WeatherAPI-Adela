import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../services/weather_model.dart';
import '../widgets/weather_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final WeatherService _weatherService = WeatherService();
  late Future<WeatherModel> _weatherFuture;
  String selectedCity = 'DENPASAR';

  @override
  void initState() {
    super.initState();
    _weatherFuture = _weatherService.fetchWeather(selectedCity);
  }

  void _onCityChanged(String city) {
    setState(() {
      selectedCity = city;
      _weatherFuture = _weatherService.fetchWeather(selectedCity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Cuaca'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<WeatherModel>(
        future: _weatherFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Terjadi kesalahan: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Tidak ada data cuaca"));
          }

          final weather = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                DropdownButton<String>(
                  value: selectedCity,
                  onChanged: (value) {
                    if (value != null) _onCityChanged(value);
                  },
                  items: const [
                    DropdownMenuItem(value: 'Jakarta', child: Text('Jakarta')),
                    DropdownMenuItem(value: 'Bandung', child: Text('Bandung')),
                    DropdownMenuItem(value: 'Surabaya', child: Text('Surabaya')),
                    DropdownMenuItem(value: 'Denpasar', child: Text('Denpasar')),
                  ],
                ),
                const SizedBox(height: 20),
                WeatherCard(weather: weather),
              ],
            ),
          );
        },
      ),
    );
  }
}
