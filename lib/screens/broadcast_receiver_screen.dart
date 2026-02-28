import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

class BroadcastReceiverScreen extends StatefulWidget {
  const BroadcastReceiverScreen({super.key});

  @override
  State<BroadcastReceiverScreen> createState() =>
      _BroadcastReceiverScreenState();
}

class _BroadcastReceiverScreenState extends State<BroadcastReceiverScreen> {
  String _selectedReceiver = 'Custom broadcast receiver';
  final List<String> _options = [
    'Custom broadcast receiver',
    'System battery notification receiver',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Receiver Setup')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Receiver Type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: _selectedReceiver,
              isExpanded: true,
              items: _options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  if (newValue != null) {
                    _selectedReceiver = newValue;
                  }
                });
              },
            ),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedReceiver == 'Custom broadcast receiver') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CustomBroadcastScreen(),
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BatteryReceiverScreen(),
                      ),
                    );
                  }
                },
                child: const Text('Proceed'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomBroadcastScreen extends StatefulWidget {
  const CustomBroadcastScreen({super.key});

  @override
  State<CustomBroadcastScreen> createState() => _CustomBroadcastScreenState();
}

class _CustomBroadcastScreenState extends State<CustomBroadcastScreen> {
  final TextEditingController _msgController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Broadcast')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _msgController,
              decoration: const InputDecoration(
                labelText: 'Enter Broadcast Message',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CustomBroadcastResultScreen(
                      message: _msgController.text,
                    ),
                  ),
                );
              },
              child: const Text('Send Broadcast'),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomBroadcastResultScreen extends StatelessWidget {
  final String message;
  const CustomBroadcastResultScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Received Broadcast')),
      body: Center(
        child: Text(
          'Received Message:\n$message',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class BatteryReceiverScreen extends StatelessWidget {
  const BatteryReceiverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Battery Status')),
      body: Center(
        child: StreamBuilder<BatteryState>(
          stream: Battery().onBatteryStateChanged,
          builder: (context, snapshot) {
            String stateStr = 'Unknown';
            if (snapshot.hasData) {
              stateStr = snapshot.data.toString().split('.').last;
            }
            return FutureBuilder<int>(
              future: Battery().batteryLevel,
              builder: (context, levelSnapshot) {
                String levelStr = '...';
                if (levelSnapshot.hasData) {
                  levelStr = '${levelSnapshot.data}%';
                }
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.battery_charging_full,
                      size: 80,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Battery Level: $levelStr',
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Status: $stateStr',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Listening to battery changes...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
