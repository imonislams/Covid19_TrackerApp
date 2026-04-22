import 'dart:convert';

import 'package:covid_19_flutter_app/Model/WorldStatesModel.dart';
import 'package:covid_19_flutter_app/Services/Utilities/App_url.dart';
import 'package:http/http.dart' as http;

class StatesService {
  Future<WorldStatesModel>
  fetchWorldStatesRecords() async {
    final response = await http.get(
      Uri.parse(AppUrl.worldStatesApi),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(
        response.body,
      );
      return WorldStatesModel.fromJson(
        data,
      );
    } else {
      throw Exception('Error');
    }
  }
}
