import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // TODO: Replace with your actual Supabase Project URL (e.g. https://<project-ref>.supabase.co)
  static const String supabaseUrl = '';
  static const String supabaseAnonKey =
      'sb_publishable__j_Y5MA3Mg80h8EWj_YWXA_du6qs-g2';

  static final SupabaseClient client = Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
}
