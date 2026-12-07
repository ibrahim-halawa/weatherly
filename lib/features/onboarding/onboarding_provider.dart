import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Overridden in main() with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(),
);

class UserNameController extends Notifier<String?> {
  static const _key = 'user_name';

  @override
  String? build() => ref.watch(sharedPreferencesProvider).getString(_key);

  Future<void> save(String name) async {
    await ref.read(sharedPreferencesProvider).setString(_key, name);
    state = name;
  }
}

final userNameProvider = NotifierProvider<UserNameController, String?>(
  UserNameController.new,
);
