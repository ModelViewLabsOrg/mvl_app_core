import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mvl_app_core/extensions/date_time_ext.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;

void main() {
  setUpAll(tz_data.initializeTimeZones);

  group('America/Sao_Paulo calendar day', () {
    test('stays on the Brasília date after 21:00, when UTC is already the next day', () {
      // 2026-12-02 22:30 America/Sao_Paulo == 2026-12-03 01:30 UTC
      withClock(Clock.fixed(DateTime.utc(2026, 12, 3, 1, 30)), () {
        expect(Dt.todayBrTz(), DateTime(2026, 12, 2));
        expect(Dt.todayBrTz().onlyDateToServerFormat(), '2026-12-02');
        expect(DateTime(2026, 12, 2, 23, 59).isBeforeBrToday(), isFalse);
        expect(DateTime(2026, 12).isBeforeBrToday(), isTrue);
      });
    });

    test('a clock in Manaus past midnight still follows Brasília', () {
      // 2026-12-02 23:30 America/Manaus == 2026-12-03 00:30 America/Sao_Paulo
      withClock(Clock.fixed(DateTime.utc(2026, 12, 3, 3, 30)), () {
        expect(Dt.todayBrTz().onlyDateToServerFormat(), '2026-12-03');
        expect(DateTime(2026, 12, 2).isBeforeBrToday(), isTrue);
        expect(DateTime(2026, 12, 3).isBeforeBrToday(), isFalse);
      });
    });

    test('Fernando de Noronha does not treat Brasília today as already past', () {
      // 2026-12-02 00:30 America/Noronha == 2026-12-01 23:30 America/Sao_Paulo
      withClock(Clock.fixed(DateTime.utc(2026, 12, 2, 2, 30)), () {
        expect(Dt.todayBrTz().onlyDateToServerFormat(), '2026-12-01');
        expect(DateTime(2026, 12).isBeforeBrToday(), isFalse);
      });
    });
  });
}
