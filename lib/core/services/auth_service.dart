class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final Map<String, _AuthUser> _users = {};

  bool register({
    required String name,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_users.containsKey(normalizedEmail)) {
      return false;
    }

    _users[normalizedEmail] = _AuthUser(
      name: name.trim(),
      email: normalizedEmail,
      password: password,
    );
    return true;
  }

  _AuthUser? _currentUser;

  bool login({required String email, required String password}) {
    final normalizedEmail = email.trim().toLowerCase();
    final user = _users[normalizedEmail];
    if (user == null) {
      return false;
    }

    final success = user.password == password;
    if (success) {
      _currentUser = user;
    }
    return success;
  }

  bool exists(String email) {
    return _users.containsKey(email.trim().toLowerCase());
  }

  bool get isAuthenticated => _currentUser != null;

  void logout() {
    _currentUser = null;
  }
}

class _AuthUser {
  _AuthUser({required this.name, required this.email, required this.password});

  final String name;
  final String email;
  final String password;
}
