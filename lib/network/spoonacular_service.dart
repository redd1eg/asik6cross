import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

import '../data/models/recipe.dart';
import 'model_response.dart';
import 'query_result.dart';
import 'service_interface.dart';
import 'spoonacular_model.dart';

// 1. Константы для API
const String apiKey = '86aa7ce67d24487ca6be3b7481cac4dc'; 
const String apiUrl = 'https://api.spoonacular.com/';

class SpoonacularService implements ServiceInterface {
  
  // Метод для выполнения GET-запросов
  Future getData(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return response.body;
    } else {
      log(response.statusCode.toString());
      throw Exception('Failed to load data');
    }
  }

  @override
  Future<RecipeDetailsResponse> queryRecipe(String id) async {
    // Реализация получения деталей конкретного рецепта
    final recipeData = await getData(
        '${apiUrl}recipes/$id/information?apiKey=$apiKey&includeNutrition=false');
    
    final spoonacularRecipe = SpoonacularRecipe.fromJson(jsonDecode(recipeData));
    final recipe = spoonacularRecipeToRecipe(spoonacularRecipe);
    
    return Success(recipe);
  }

  @override
  Future<RecipeResponse> queryRecipes(
      String query, int offset, int number) async {
    
    // Формируем URL для поиска рецептов
    final recipeData = await getData(
        '${apiUrl}recipes/complexSearch?apiKey=$apiKey&query=$query&offset=$offset&number=$number');

    final spoonacularResults =
        SpoonacularResults.fromJson(jsonDecode(recipeData));
    
    final recipes = spoonacularResultsToRecipe(spoonacularResults);

    final apiQueryResults = QueryResult(
        offset: spoonacularResults.offset,
        number: spoonacularResults.number,
        totalResults: spoonacularResults.totalResults,
        recipes: recipes);

    return Success(apiQueryResults);
  }
}