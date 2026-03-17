import 'package:flutter/material.dart';
import 'second_activity.dart';

/// MainActivity – equivalent to Android's MainActivity.
/// Contains an EditText (TextField) and a "Send Data" button.
/// On button press, it passes the entered data to SecondActivity
/// via Navigator arguments (equivalent to Android Intents).
class MainActivity extends StatefulWidget {
  const MainActivity({super.key});

  @override
  State<MainActivity> createState() => _MainActivityState();
}

class _MainActivityState extends State<MainActivity> {
  // Controller for the EditText (TextField)
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  // Called when "Send Data" button is pressed – acts like startActivity(intent)
  void _sendData() {
    final String name = _nameController.text.trim();
    final String message = _messageController.text.trim();

    if (name.isEmpty && message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter some data before sending.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Navigate to SecondActivity and pass the data as route arguments
    // (equivalent to intent.putExtra("key", value) in Android)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondActivity(
          name: name,
          message: message,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'MainActivity',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            const Text(
              'Enter Data to Send',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Data will be passed to SecondActivity\nusing Intent (Navigator arguments)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 36),

            // EditText – Name field
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                hintText: 'Enter your name',
                prefixIcon: const Icon(Icons.person, color: Colors.deepPurple),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                ),
                labelStyle: const TextStyle(color: Colors.deepPurple),
              ),
              textInputAction: TextInputAction.next,
            ),

            const SizedBox(height: 20),

            // EditText – Message field
            TextField(
              controller: _messageController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Message',
                hintText: 'Enter your message',
                alignLabelWithHint: true,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 60),
                  child: Icon(Icons.message, color: Colors.deepPurple),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                ),
                labelStyle: const TextStyle(color: Colors.deepPurple),
              ),
              textInputAction: TextInputAction.done,
            ),

            const SizedBox(height: 36),

            // "Send Data" Button – triggers startActivity(intent)
            ElevatedButton.icon(
              onPressed: _sendData,
              icon: const Icon(Icons.send, color: Colors.white),
              label: const Text(
                'Send Data',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.1,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
            ),

            const SizedBox(height: 24),

            // Info card explaining the Intent concept
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade100),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Android Intent equivalent:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Intent intent = new Intent(this, SecondActivity.class);\n'
                    'intent.putExtra("name", name);\n'
                    'intent.putExtra("message", message);\n'
                    'startActivity(intent);',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
