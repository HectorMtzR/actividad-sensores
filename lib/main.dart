import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sensores App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: SensorScreen(),
    );
  }
}

class SensorScreen extends StatefulWidget {
  @override
  _SensorScreenState createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  // Variables para el Acelerómetro
  double _accelX = 0.0, _accelY = 0.0, _accelZ = 0.0;
  
  // Variables para el Giroscopio
  double _gyroX = 0.0, _gyroY = 0.0, _gyroZ = 0.0;
  
  // Suscripciones independientes para cada sensor
  StreamSubscription<AccelerometerEvent>? _accelSubscription;
  StreamSubscription<GyroscopeEvent>? _gyroSubscription;

  @override
  void initState() {
    super.initState();
    
    // Escuchamos el Acelerómetro
    _accelSubscription = accelerometerEvents.listen((AccelerometerEvent event) {
      setState(() {
        _accelX = event.x;
        _accelY = event.y;
        _accelZ = event.z;
      });
    });

    // Escuchamos el Giroscopio
    _gyroSubscription = gyroscopeEvents.listen((GyroscopeEvent event) {
      setState(() {
        _gyroX = event.x;
        _gyroY = event.y;
        _gyroZ = event.z;
      });
    });
  }

  @override
  void dispose() {
    // Limpiamos la memoria cancelando ambas suscripciones
    _accelSubscription?.cancel();
    _gyroSubscription?.cancel();
    super.dispose();
  }

  // Widget de apoyo para no repetir código al crear las tarjetas
  Widget _buildSensorCard(String title, IconData icon, Color color, double x, double y, double z) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 30, color: color),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
            const Divider(height: 30, thickness: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAxisText('X', x),
                _buildAxisText('Y', y),
                _buildAxisText('Z', z),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget para darle formato a los valores de cada eje
  Widget _buildAxisText(String axis, double value) {
    return Column(
      children: [
        Text(axis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 5),
        Text(value.toStringAsFixed(2), style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acelerómetro & Giroscopio'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSensorCard(
              'Acelerómetro', 
              Icons.speed, 
              Colors.blue, 
              _accelX, _accelY, _accelZ
            ),
            const SizedBox(height: 30),
            _buildSensorCard(
              'Giroscopio', 
              Icons.screen_rotation, 
              Colors.green, 
              _gyroX, _gyroY, _gyroZ
            ),
          ],
        ),
      ),
    );
  }
}