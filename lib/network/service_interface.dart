import '../data/models/recipe.dart';
import 'model_response.dart';
import 'query_result.dart';

// Удаляем импорт chopper и возвращаем Result<T> напрямую
typedef RecipeResponse = Result<QueryResult>;
typedef RecipeDetailsResponse = Result<Recipe>;

abstract class ServiceInterface {
  Future<RecipeResponse> queryRecipes(
      String query,
      int offset,
      int number,
      );

  Future<RecipeDetailsResponse> queryRecipe(
      String id,
      );
}