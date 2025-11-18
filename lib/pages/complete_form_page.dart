import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_dropdown.dart';
import '../widgets/custom_button.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_chip.dart';

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});

  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  double satisfaction = 3.0;
  double progress = 50.0;
  RangeValues budget = const RangeValues(20, 80);

  final Map<String, bool> selectedSkills = {
    "Flutter": false,
    "Dart": false,
    "Firebase": false,
    "API Integration": false,
    "Testing": false,
    "State Management": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
        backgroundColor: Colors.teal,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.tealAccent, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PERSONAL INFORMATION
              const SectionTitle(
                title: "Personal Information",
                icon: Icons.person,
                color: Colors.teal,
              ),
              const SizedBox(height: 10),

              const CustomTextField(hint: "Full Name", icon: Icons.person),
              const CustomTextField(hint: "Email Address", icon: Icons.email),
              const CustomTextField(
                hint: "Password",
                isPassword: true,
                icon: Icons.lock,
              ),
              const CustomTextField(hint: "Phone Number", icon: Icons.phone),
              const CustomTextField(hint: "Age", icon: Icons.cake),

              const SizedBox(height: 25),

              // DEMOGRAPHICS
              const SectionTitle(
                title: "Demographics",
                icon: Icons.group,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 10),

              const CustomDropdown(
                text: "Select your gender",
                icon: Icons.male,
              ),
              const CustomDropdown(
                text: "Select your country",
                icon: Icons.flag,
              ),

              const SizedBox(height: 25),

              // DATE & TIME
              const SectionTitle(
                title: "Date & Time",
                icon: Icons.calendar_today,
                color: Colors.orange,
              ),
              const SizedBox(height: 10),

              const CustomButton(text: "Birth Date", icon: Icons.date_range),
              const CustomButton(
                text: "Preferred Time",
                icon: Icons.access_time,
              ),

              const SizedBox(height: 25),

              // SKILLS
              const SectionTitle(
                title: "Skills & Experience",
                icon: Icons.school,
                color: Colors.pink,
              ),
              const SizedBox(height: 10),

              const CustomDropdown(
                text: "Select your experience level",
                icon: Icons.work,
              ),

              const SizedBox(height: 10),
              const Text(
                "Select Your Skills:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                children:
                    selectedSkills.keys.map((skill) {
                      return SkillChip(
                        skill: skill,
                        selected: selectedSkills[skill]!,
                        onSelected: (selected) {
                          setState(() {
                            selectedSkills[skill] = selected;
                          });
                        },
                      );
                    }).toList(),
              ),

              const SizedBox(height: 20),
              const CustomTextField(
                hint: "Bio / Description",
                maxLines: 4,
                icon: Icons.note,
              ),

              const SizedBox(height: 25),

              // RATINGS
              const SectionTitle(
                title: "Ratings & Preferences",
                icon: Icons.star,
                color: Colors.amber,
              ),
              const SizedBox(height: 20),

              Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
              Slider(
                value: satisfaction,
                min: 1,
                max: 5,
                activeColor: Colors.amber,
                onChanged: (v) => setState(() => satisfaction = v),
              ),

              Text("Progress Level: ${progress.toInt()}%"),
              Slider(
                value: progress,
                min: 0,
                max: 100,
                activeColor: Colors.green,
                onChanged: (v) => setState(() => progress = v),
              ),

              Text(
                "Budget Range: £${budget.start.toInt()} - £${budget.end.toInt()}",
              ),
              RangeSlider(
                values: budget,
                min: 0,
                max: 200,
                activeColor: Colors.purple,
                onChanged: (v) => setState(() => budget = v),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
