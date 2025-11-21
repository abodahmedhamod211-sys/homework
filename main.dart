import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Complete Form Example',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const CompleteFormScreen(),
    );
  }
}

class CompleteFormScreen extends StatefulWidget {
  const CompleteFormScreen({super.key});

  @override
  State<CompleteFormScreen> createState() => _CompleteFormScreenState();
}

class _CompleteFormScreenState extends State<CompleteFormScreen> {
  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  // Dropdown values
  String? gender;
  String? country;

  // Date & Time
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  // Sliders
  double satisfaction = 3.0;
  double progress = 50;
  RangeValues budget = const RangeValues(20, 80);

  // Switch & Checkbox
  bool subscribe = false;
  bool agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Personal Information
            const Text(
              "Personal Information",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            buildTextField("Full Name", Icons.person, nameController),
            buildTextField("Email Address", Icons.email, emailController),
            buildTextField(
              "Password",
              Icons.lock,
              passController,
              isPassword: true,
            ),
            buildTextField("Phone Number", Icons.phone, phoneController),
            buildTextField("Age", Icons.cake, ageController),

            const SizedBox(height: 25),

            // Demographics
            const Text(
              "Demographics",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Gender
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Gender",
                prefixIcon: Icon(Icons.wc),
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "Male", child: Text("Male")),
                DropdownMenuItem(value: "Female", child: Text("Female")),
              ],
              value: gender,
              onChanged: (val) => setState(() => gender = val),
            ),
            const SizedBox(height: 10),

            // Country
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Country",
                prefixIcon: Icon(Icons.location_on),
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "Yemen", child: Text("Yemen")),
                DropdownMenuItem(
                  value: "Saudi Arabia",
                  child: Text("Saudi Arabia"),
                ),
                DropdownMenuItem(value: "Egypt", child: Text("Egypt")),
              ],
              value: country,
              onChanged: (val) => setState(() => country = val),
            ),

            const SizedBox(height: 25),

            // Date & Time
            const Text(
              "Date & Time",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.date_range),
                    label: Text(
                      selectedDate == null
                          ? "Birth Date"
                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                    ),
                    onPressed: pickDate,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.access_time),
                    label: Text(
                      selectedTime == null
                          ? "Preferred Time"
                          : "${selectedTime!.hour}:${selectedTime!.minute}",
                    ),
                    onPressed: pickTime,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Ratings and Preferences
            const Text(
              "Ratings & Preferences",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
            Slider(
              value: satisfaction,
              min: 1,
              max: 5,
              divisions: 4,
              label: satisfaction.toString(),
              onChanged: (val) => setState(() => satisfaction = val),
            ),

            Text("Progress Level: ${progress.toInt()}%"),
            Slider(
              value: progress,
              min: 0,
              max: 100,
              divisions: 20,
              label: progress.toString(),
              onChanged: (val) => setState(() => progress = val),
            ),

            Text(
              "Budget Range: \$${budget.start.toInt()} - \$${budget.end.toInt()}",
            ),
            RangeSlider(
              values: budget,
              min: 0,
              max: 100,
              divisions: 20,
              onChanged: (val) => setState(() => budget = val),
            ),

            const SizedBox(height: 20),
            const Text(
              "Preferences",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            SwitchListTile(
              value: subscribe,
              title: const Text("Subscribe to Newsletter"),
              subtitle: const Text("Receive updates and promotions"),
              onChanged: (val) => setState(() => subscribe = val),
            ),

            CheckboxListTile(
              value: agree,
              title: const Text("I agree to the Terms and Conditions"),
              subtitle: const Text("You must agree to proceed"),
              onChanged: (val) => setState(() => agree = val!),
            ),

            const SizedBox(height: 20),

            // Buttons
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Submit Form"),
            ),

            TextButton(onPressed: resetForm, child: const Text("Reset Form")),
          ],
        ),
      ),
    );
  }

  // Custom TextField Widget
  Widget buildTextField(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  // Pick Date
  Future pickDate() async {
    DateTime? result = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (result != null) setState(() => selectedDate = result);
  }

  // Pick Time
  Future pickTime() async {
    TimeOfDay? result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (result != null) setState(() => selectedTime = result);
  }

  // Reset Form
  void resetForm() {
    setState(() {
      nameController.clear();
      emailController.clear();
      passController.clear();
      phoneController.clear();
      ageController.clear();
      gender = null;
      country = null;
      selectedDate = null;
      selectedTime = null;
      satisfaction = 3;
      progress = 50;
      budget = const RangeValues(20, 80);
      subscribe = false;
      agree = false;
    });
  }
}
