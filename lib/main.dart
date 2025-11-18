import 'package:flutter/material.dart';

void main() {
  runApp(MyAppWeatherUI());
}

class MyAppWeatherUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.pink[50],
        appBar: AppBar(title: const Text("Alignment")),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 40),

              // Judul kota
              const Text(
                "Malang",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 40),

              // Suhu besar
              const Text(
                "25°",
                style: TextStyle(
                  fontSize: 120,
                ),
              ),

              const SizedBox(height: 60),

              // Row hari + icon + suhu kecil
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [

                  // Minggu
                  WeatherItem(
                    day: "Minggu",
                    icon: Icons.sunny,
                    temp: "20°C",
                  ),

                  // Senin
                  WeatherItem(
                    day: "Senin",
                    icon: Icons.cloudy_snowing,
                    temp: "23°C",
                  ),

                  // Selasa
                  WeatherItem(
                    day: "Selasa",
                    icon: Icons.cloud,
                    temp: "22°C",
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}

// Widget kecil untuk item cuaca
class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Icon(
          icon,
          size: 40,
        ),
        const SizedBox(height: 10),
        Text(
          temp,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}
