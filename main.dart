import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Climate Control',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool power = true;
  double temp = 22.0;
  String speed = 'Medium';

  final double roomTemp = 23.5;
  final double humidity = 58.0;

  void addTemp() {
    if (temp < 30) {
      setState(() {
        temp += 0.5;
      });
    }
  }

  void subTemp() {
    if (temp > 16) {
      setState(() {
        temp -= 0.5;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Living Room',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                power ? '● Active' : '○ Off',
                style: TextStyle(
                  fontSize: 13,
                  color: power
                      ? Colors.greenAccent
                      : Colors.grey,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [
                  Expanded(
                    child: InfoCard(
                      text: 'Temperature',
                      value:
                          '${roomTemp.toStringAsFixed(1)}°C',
                      icon: Icons.thermostat,
                      color: Colors.orangeAccent,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: InfoCard(
                      text: 'Humidity',
                      value: '${humidity.toInt()}%',
                      icon: Icons.water_drop,
                      color: Colors.blueAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Target Temperature',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed:
                              power ? subTemp : null,
                          icon: const Icon(Icons.remove),
                          style: IconButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF0F3460),
                            foregroundColor: Colors.white,
                            minimumSize:
                                const Size(52, 52),
                          ),
                        ),

                        Text(
                          '${temp.toStringAsFixed(1)}°C',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight:
                                FontWeight.w300,
                            color: power
                                ? Colors.white
                                : Colors.grey,
                          ),
                        ),

                        IconButton(
                          onPressed:
                              power ? addTemp : null,
                          icon: const Icon(Icons.add),
                          style: IconButton.styleFrom(
                            backgroundColor:
                                Colors.blueAccent,
                            foregroundColor: Colors.white,
                            minimumSize:
                                const Size(52, 52),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: power
                        ? Colors.greenAccent
                            .withOpacity(0.4)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.power_settings_new,
                          color: power
                              ? Colors.greenAccent
                              : Colors.grey,
                        ),

                        const SizedBox(width: 14),

                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Power',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),

                            Text(
                              power
                                  ? 'System running'
                                  : 'System stopped',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Switch(
                      value: power,
                      onChanged: (v) {
                        setState(() {
                          power = v;
                        });
                      },
                      activeThumbColor:
                          Colors.greenAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Fan Speed',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children:
                          ['Low', 'Medium', 'High']
                              .map((item) {
                        final active =
                            speed == item && power;

                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right:
                                  item == 'High'
                                      ? 0
                                      : 8,
                            ),
                            child: GestureDetector(
                              onTap: power
                                  ? () {
                                      setState(() {
                                        speed = item;
                                      });
                                    }
                                  : null,
                              child: AnimatedContainer(
                                duration:
                                    const Duration(
                                  milliseconds: 200,
                                ),
                                padding:
                                    const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? Colors.blueAccent
                                      : const Color(
                                          0xFF0F3460),
                                  borderRadius:
                                      BorderRadius.circular(
                                    10,
                                  ),
                                ),
                                alignment:
                                    Alignment.center,
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: active
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: power
                                        ? Colors.white
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String text;
  final String value;
  final IconData icon;
  final Color color;

  const InfoCard({
    super.key,
    required this.text,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}