import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/meals_provider.dart';

enum Filter {
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

class FilterNotifier extends StateNotifier<Map<Filter, bool>> {
  FilterNotifier()
      : super({
          Filter.glutenFree: false,
          Filter.lactoseFree: false,
          Filter.vegetarian: false,
          Filter.vegan: false
        });
  void setFilters(Map<Filter, bool> chosenFilters) {
    state = chosenFilters;
  }

  void setFilter(Filter filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filtersProvider =
    StateNotifierProvider<FilterNotifier, Map>((ref) => FilterNotifier());
final filteredMealsProvider = Provider((ref) {
  final allMeals = ref.watch(mealProvider);
  final filtersActive = ref.watch(filtersProvider);
  return allMeals.where((meal) {
    if (filtersActive[Filter.glutenFree]! && !meal.isGlutenFree) {
      return false;
    }
    if (filtersActive[Filter.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    }
    if (filtersActive[Filter.vegetarian]! && !meal.isVegetarian) {
      return false;
    }
    if (filtersActive[Filter.vegan]! && !meal.isVegan) {
      return false;
    }
    return true;
  }).toList();
});
