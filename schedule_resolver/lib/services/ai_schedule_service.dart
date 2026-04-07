import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/schedule_analysis.dart';
import '../models/task_model.dart';

class AiScheduleService extends ChangeNotifier {

  ScheduleAnalysis? _currentAnalysis;
  bool _isLoading = false;
  String? _errorMessage;

  final String _apikey = '';

  Future<void> analyzeSchedule(List<TaskModel> tasks) async {
    if (_apikey.isEmpty) || tasks.isEmpty) return;
    is_Loading = true;
    _errorMessage = null;
    notifyListeners();

    try {

      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey);
      final tasksjson = jsonEncode(tasks.map((t) => t.toJson()).toList());
      final prompt
    } catch (e) {}
  }
}