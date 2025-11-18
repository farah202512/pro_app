import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  final String skill;
  final bool selected;
  final Function(bool)? onSelected;

  const SkillChip({
    super.key,
    required this.skill,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(skill, style: const TextStyle(color: Colors.white)),
      selected: selected,
      selectedColor: Colors.blueAccent,
      backgroundColor: Colors.grey,
      onSelected: onSelected,
    );
  }
}