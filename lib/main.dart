// ============================================================
//  ElectroCalc (Инженерный помощник)
//  Приложение для студентов 1 курса «Электротехника и электроника»
//  Весь код находится в одном файле: lib/main.dart
//
//  Версия 2: три языка интерфейса (RU / AZ / LEZ) и окно «О приложении»
// ============================================================

import 'dart:math'; // нужен для sqrt() (квадратный корень) и pow() (степень)
import 'package:flutter/material.dart';

// ============================================================
//  БЛОК ПЕРЕВОДОВ (мультиязычность)
//  Структура словаря: ключ → { код языка → текст }
//  Коды языков: 'ru' — русский, 'az' — азербайджанский, 'lez' — лезгинский.
//  Если в тексте есть {0} или {1} — туда подставляются значения
//  (например, номер поля или величина тока).
// ============================================================
const Map<String, Map<String, String>> kTexts = {
  // ---------- Общие слова ----------
  'home_subtitle': {
    'ru': 'Инженерный помощник для студентов',
    'az': 'Tələbələr üçün mühəndis köməkçisi',
    'lez': 'Студентар патал инженер куьмекчи',
  },
  'language': {
    'ru': 'Язык',
    'az': 'Dil',
    'lez': 'ЧӀал',
  },
  'calculate': {
    'ru': 'Рассчитать',
    'az': 'Hesabla',
    'lez': 'Гьисаб авун',
  },
  'reset': {
    'ru': 'Сброс',
    'az': 'Sıfırla',
    'lez': 'Михьи авун',
  },
  'result': {
    'ru': 'Результат',
    'az': 'Nəticə',
    'lez': 'Нетижа',
  },

  // ---------- Единицы измерения ----------
  'u_V': {'ru': 'В', 'az': 'V', 'lez': 'В'},
  'u_A': {'ru': 'А', 'az': 'A', 'lez': 'А'},
  'u_Ohm': {'ru': 'Ом', 'az': 'Om', 'lez': 'Ом'},
  'u_kOhm': {'ru': 'кОм', 'az': 'kOm', 'lez': 'кОм'},
  'u_MOhm': {'ru': 'МОм', 'az': 'MOm', 'lez': 'МОм'},
  'u_W': {'ru': 'Вт', 'az': 'Vt', 'lez': 'Вт'},
  'u_kW': {'ru': 'кВт', 'az': 'kVt', 'lez': 'кВт'},
  'u_m': {'ru': 'м', 'az': 'm', 'lez': 'м'},
  'u_mm2': {'ru': 'мм²', 'az': 'mm²', 'lez': 'мм²'},

  // ---------- Главный экран ----------
  'card_ohm_title': {
    'ru': 'Закон Ома и мощность',
    'az': 'Om qanunu və güc',
    'lez': 'Омдин закон ва мощность',
  },
  'card_ohm_sub': {
    'ru': 'Введите любые две величины из U, I, R, P',
    'az': 'U, I, R, P kəmiyyətlərindən istənilən ikisini daxil edin',
    'lez': 'Кьве кьадар (U, I, R, P) кхьин',
  },
  'card_res_title': {
    'ru': 'Маркировка резисторов',
    'az': 'Rezistorların markalanması',
    'lez': 'Резисторрин маркировка',
  },
  'card_res_sub': {
    'ru': 'Цветовые полоски → номинал и допуск',
    'az': 'Rəngli zolaqlar → nominal və tolerans',
    'lez': 'Рангар (полоскаяр) → номинал ва допуск',
  },
  'card_cab_title': {
    'ru': 'Сечение кабеля',
    'az': 'Kabelin en kəsiyi',
    'lez': 'Кабелдин сечение',
  },
  'card_cab_sub': {
    'ru': 'Мощность и длина → сечение провода',
    'az': 'Güc və uzunluq → naqilin en kəsiyi',
    'lez': 'Мощность ва кабелдин яргъивал → симдин сечение',
  },

  // ---------- Окно «О приложении» ----------
  'about': {
    'ru': 'О приложении',
    'az': 'Tətbiq haqqında',
    'lez': 'Программадикай',
  },
  'version': {
    'ru': 'Версия',
    'az': 'Versiya',
    'lez': 'Версия',
  },
  'developer': {
    'ru': 'Разработчик',
    'az': 'Tərtibatçı',
    'lez': 'Разработчик',
  },
  'university': {
    'ru': 'Университет',
    'az': 'Universitet',
    'lez': 'Университет',
  },
  'faculty': {
    'ru': 'Факультет',
    'az': 'Fakültə',
    'lez': 'Факультет',
  },
  'close': {
    'ru': 'Закрыть',
    'az': 'Bağla',
    'lez': 'ОК',
  },
  'about_name': {
    'ru': 'Рамиль Гани-заде',
    'az': 'Ramil Qənizadə',
    'lez': 'Рамиль Гани-заде',
  },
  'about_university': {
    'ru':
        'АДНСУ — Азербайджанский государственный университет нефти и промышленности',
    'az': 'ADNSU — Azərbaycan Dövlət Neft və Sənaye Universiteti',
    'lez':
        'АДНСУ — Азербайджандин Гьукуматдин Нефтдин ва Промышленностдин Университет',
  },
  'about_faculty': {
    'ru': 'Факультет энергетики',
    'az': 'Energetika fakültəsi',
    'lez': 'Энергетикадин факультет',
  },

  // ---------- Экран «Закон Ома» ----------
  'ohm_hint': {
    'ru': 'Заполните любые два поля — остальные два будут вычислены.',
    'az': 'İstənilən iki sahəni doldurun — qalan ikisi hesablanacaq.',
    'lez': 'Кьве кьадар кхьин — маса кьве кьадар гьисаб ийида.',
  },
  'f_U': {
    'ru': 'Напряжение U',
    'az': 'Gərginlik U',
    'lez': 'Напряжение U',
  },
  'f_I': {
    'ru': 'Ток I',
    'az': 'Cərəyan I',
    'lez': 'Ток I',
  },
  'f_R': {
    'ru': 'Сопротивление R',
    'az': 'Müqavimət R',
    'lez': 'Сопротивление R',
  },
  'f_P': {
    'ru': 'Мощность P',
    'az': 'Güc P',
    'lez': 'Мощность P',
  },
  'err_positive': {
    'ru': 'Поле «{0}»: введите положительное число',
    'az': '«{0}» sahəsi: müsbət ədəd daxil edin',
    'lez': '«{0}» поледа нулдилай чӀехи кьадар кхьин',
  },
  'err_two_fields': {
    'ru': 'Заполните ровно два поля (сейчас заполнено: {0})',
    'az': 'Dəqiq iki sahəni doldurun (hazırda doldurulub: {0})',
    'lez': 'Дуьз кьве поле ацӀурун (гила ацӀанвайди: {0})',
  },
  'err_too_many': {
    'ru': 'Заполнено слишком много полей — оставьте только два',
    'az': 'Çox sahə doldurulub — yalnız ikisini saxlayın',
    'lez': 'Гзаф поле ацӀанва — анжах кьве поле туна, амайбур михьи авун',
  },

  // ---------- Экран «Резисторы» ----------
  'band1': {
    'ru': '1-я полоска (первая цифра)',
    'az': '1-ci zolaq (birinci rəqəm)',
    'lez': '1-лагьай полоска (цифр)',
  },
  'band2': {
    'ru': '2-я полоска (вторая цифра)',
    'az': '2-ci zolaq (ikinci rəqəm)',
    'lez': '2-лагьай полоска (цифр)',
  },
  'band3': {
    'ru': '3-я полоска (множитель)',
    'az': '3-cü zolaq (vuruq)',
    'lez': '3-лагьай полоска (множитель)',
  },
  'band4': {
    'ru': '4-я полоска (допуск)',
    'az': '4-cü zolaq (tolerans)',
    'lez': '4-лагьай полоска (допуск)',
  },
  // Названия цветов
  'c_black': {'ru': 'Чёрный', 'az': 'Qara', 'lez': 'ЧӀулав'},
  'c_brown': {'ru': 'Коричневый', 'az': 'Qəhvəyi', 'lez': 'Коричневый'},
  'c_red': {'ru': 'Красный', 'az': 'Qırmızı', 'lez': 'Яру'},
  'c_orange': {'ru': 'Оранжевый', 'az': 'Narıncı', 'lez': 'Оранжевый'},
  'c_yellow': {'ru': 'Жёлтый', 'az': 'Sarı', 'lez': 'Жёлтый'},
  'c_green': {'ru': 'Зелёный', 'az': 'Yaşıl', 'lez': 'Зелёный'},
  'c_blue': {'ru': 'Синий', 'az': 'Göy', 'lez': 'Синий'},
  'c_violet': {'ru': 'Фиолетовый', 'az': 'Bənövşəyi', 'lez': 'Фиолетовый'},
  'c_grey': {'ru': 'Серый', 'az': 'Boz', 'lez': 'Серый'},
  'c_white': {'ru': 'Белый', 'az': 'Ağ', 'lez': 'Лацу'},
  'c_gold': {'ru': 'Золотой', 'az': 'Qızılı', 'lez': 'Золотой'},
  'c_silver': {'ru': 'Серебряный', 'az': 'Gümüşü', 'lez': 'Серебряный'},
  // Подписи результата
  'r_nominal': {'ru': 'Номинал', 'az': 'Nominal', 'lez': 'Номинал'},
  'r_tolerance': {'ru': 'Допуск', 'az': 'Tolerans', 'lez': 'Допуск'},
  'r_range': {'ru': 'Диапазон', 'az': 'Diapazon', 'lez': 'Диапазон'},
  'r_ohms': {'ru': 'В Омах', 'az': 'Om ilə', 'lez': 'Ом гьисабда'},

  // ---------- Экран «Сечение кабеля» ----------
  'cab_power': {
    'ru': 'Мощность нагрузки',
    'az': 'Yükün gücü',
    'lez': 'Нагрузкадин мощность',
  },
  'cab_length': {
    'ru': 'Длина кабеля',
    'az': 'Kabelin uzunluğu',
    'lez': 'Кабелдин яргъивал',
  },
  'cab_material': {
    'ru': 'Материал жилы',
    'az': 'Damar materialı',
    'lez': 'Симдин материал',
  },
  'cab_copper': {'ru': 'Медь', 'az': 'Mis', 'lez': 'Мис'},
  'cab_aluminum': {'ru': 'Алюминий', 'az': 'Alüminium', 'lez': 'Алюминий'},
  'cab_voltage': {
    'ru': 'Напряжение сети',
    'az': 'Şəbəkə gərginliyi',
    'lez': 'Сетьдин напряжение',
  },
  'cab_1ph': {
    'ru': '220 В (1 фаза)',
    'az': '220 V (1 faza)',
    'lez': '220 В (1 фаза)',
  },
  'cab_3ph': {
    'ru': '380 В (3 фазы)',
    'az': '380 V (3 faza)',
    'lez': '380 В (3 фаза)',
  },
  'err_cab_empty': {
    'ru': 'Заполните оба поля: мощность и длину кабеля',
    'az': 'Hər iki sahəni doldurun: güc və kabelin uzunluğu',
    'lez': 'Кьве поле ацӀурун: мощность ва кабелдин яргъивал',
  },
  'err_cab_positive': {
    'ru': 'Введите положительные числа (например, 3.5 и 25)',
    'az': 'Müsbət ədədlər daxil edin (məsələn, 3.5 və 25)',
    'lez': 'Нулдилай чӀехи кьадарар кхьин (месела, 3.5 ва 25)',
  },
  'err_cab_big': {
    'ru':
        'Ток {0} А слишком большой для таблицы (макс. 120 мм²). Нужен индивидуальный расчёт.',
    'az':
        '{0} A cərəyan cədvəl üçün çox böyükdür (maks. 120 mm²). Fərdi hesablama lazımdır.',
    'lez':
        'Токдин кьадар ({0} А) таблицадиз гзаф чӀехи я (макс. 120 мм²). Хсуси гьисаб герек я.',
  },
  'cab_current': {
    'ru': 'Расчётный ток',
    'az': 'Hesablanmış cərəyan',
    'lez': 'Гьисаб авунвай ток',
  },
  'cab_by_heat': {
    'ru': 'Сечение по нагреву',
    'az': 'İstiləşməyə görə en kəsiyi',
    'lez': 'Нагрев гьисабдай сечение',
  },
  'cab_recommended': {
    'ru': 'Рекомендуемое сечение',
    'az': 'Tövsiyə olunan en kəsiyi',
    'lez': 'Тавсия авунвай сечение',
  },
  'cab_drop': {
    'ru': 'Падение напряжения',
    'az': 'Gərginlik itkisi',
    'lez': 'Напряжениедин квахьун',
  },
  'warn_drop_too_big': {
    'ru':
        'Даже сечение 120 мм² даёт падение напряжения больше 5 %. Уменьшите длину линии или нагрузку.',
    'az':
        'Hətta 120 mm² en kəsiyi də gərginlik itkisini 5 %-dən çox edir. Xəttin uzunluğunu və ya yükü azaldın.',
    'lez':
        '120 мм² сечение хьайитӀани, напряжениедин квахьун 5 %-дилай гзаф жезва. Я линиядин яргъивал, я нагрузка тӀимил авун.',
  },
  'warn_increased': {
    'ru':
        'Сечение увеличено из-за большой длины линии (потери напряжения).',
    'az':
        'Xəttin uzunluğu böyük olduğuna görə en kəsiyi artırılıb (gərginlik itkisi).',
    'lez':
        'Линиядин яргъивал гзаф хьуниз килигна, сечение чӀехи авунва (напряжениедин квахьун).',
  },
  'cab_note': {
    'ru':
        'Учебный расчёт: cosφ = 0,95, допустимое падение напряжения 5 %. Для реального монтажа сверяйтесь с ПУЭ и подбирайте автомат защиты.',
    'az':
        'Tədris hesablamasıdır: cosφ = 0,95, icazə verilən gərginlik itkisi 5 %. Real quraşdırma üçün normativ sənədlərə baxın və qoruyucu avtomat seçin.',
    'lez':
        'Тарс патал гьисаб: cosφ = 0,95, напряжениедин ихтияр авай квахьун — 5 %. Гьакъикъи монтаж авайла нормативрихъ килигна автомат хкягъун герек я.',
  },
};

/// Список языков для меню: код → название на самом языке
const Map<String, String> kLanguages = {
  'ru': 'Русский',
  'az': 'Azərbaycanca',
  'lez': 'Лезги чӀал',
};

/// Текущий язык приложения. При изменении значения интерфейс перерисуется.
final ValueNotifier<String> appLangNotifier = ValueNotifier<String>('ru');

/// "Область видимости" языка: через неё любой экран узнаёт текущий язык
/// и автоматически перерисовывается, когда язык меняется.
class LangScope extends InheritedNotifier<ValueNotifier<String>> {
  const LangScope({
    super.key,
    required ValueNotifier<String> notifier,
    required super.child,
  }) : super(notifier: notifier);

  /// Возвращает код текущего языка ('ru', 'az' или 'lez')
  static String of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LangScope>();
    return scope?.notifier?.value ?? 'ru';
  }
}

/// Главная функция перевода: tr(context, 'ключ') → текст на нужном языке.
/// Если перевода нет — берётся русский, а если и его нет — сам ключ.
String tr(BuildContext context, String key, [List<Object> args = const []]) {
  final lang = LangScope.of(context);
  var text = kTexts[key]?[lang] ?? kTexts[key]?['ru'] ?? key;
  // Подставляем значения вместо {0}, {1} ...
  for (var i = 0; i < args.length; i++) {
    text = text.replaceAll('{$i}', args[i].toString());
  }
  return text;
}

/// Сообщение (ошибка или предупреждение) хранится как "ключ + параметры",
/// а не как готовый текст. Благодаря этому при смене языка сообщение
/// на экране тоже сразу переводится.
class Msg {
  final String key;
  final List<Object> args;
  const Msg(this.key, [this.args = const []]);
}

// ------------------------------------------------------------
//  ТОЧКА ВХОДА: с этой функции начинается работа программы
// ------------------------------------------------------------
void main() => runApp(
      // LangScope оборачивает всё приложение, чтобы язык был доступен везде
      LangScope(notifier: appLangNotifier, child: const ElectroCalcApp()),
    );

// ------------------------------------------------------------
//  КОРНЕВОЙ ВИДЖЕТ ПРИЛОЖЕНИЯ: тема оформления и стартовый экран
// ------------------------------------------------------------
class ElectroCalcApp extends StatelessWidget {
  const ElectroCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ElectroCalc',
      debugShowCheckedModeBanner: false, // убираем красную ленту "debug"
      theme: ThemeData(
        useMaterial3: true, // включаем современный дизайн Material 3
        // Цветовая схема строится из синего "инженерного" цвета, тёмный режим
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B1622), // тёмно-синий фон
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================
//  ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ (используются на всех экранах)
// ============================================================

/// Превращает текст из поля ввода в число.
/// Понимает и точку, и запятую (1,5 и 1.5). Если это не число — вернёт null.
double? parseNumber(String text) {
  final value = double.tryParse(text.trim().replaceAll(',', '.'));
  if (value == null || !value.isFinite) return null;
  return value;
}

/// Красиво выводит число: убирает лишние нули и слишком длинные "хвосты".
String fmt(double v) {
  if (v == 0) return '0';
  // Очень большие или очень маленькие числа — в научной записи
  if (v.abs() >= 1e9 || v.abs() < 1e-4) return v.toStringAsExponential(3);
  var s = double.parse(v.toStringAsPrecision(6)).toString();
  if (s.endsWith('.0')) s = s.substring(0, s.length - 2);
  return s;
}

// ============================================================
//  ОБЩИЕ ВИДЖЕТЫ (чтобы не копировать один и тот же код)
// ============================================================

/// Кнопка выбора языка для верхней панели (AppBar)
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final current = LangScope.of(context);
    return PopupMenuButton<String>(
      tooltip: tr(context, 'language'),
      // При выборе пункта меняем язык — всё приложение перерисуется
      onSelected: (code) => appLangNotifier.value = code,
      itemBuilder: (_) => kLanguages.entries
          .map(
            (e) => PopupMenuItem<String>(
              value: e.key,
              child: Row(
                children: [
                  Icon(
                    e.key == current
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Text('${e.key.toUpperCase()} — ${e.value}'),
                ],
              ),
            ),
          )
          .toList(),
      // Внешний вид кнопки: иконка и код текущего языка
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.translate),
            const SizedBox(width: 4),
            Text(current.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

/// Поле для ввода числа (с иконкой и единицей измерения)
class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label; // подпись поля, например "Напряжение U"
  final String unit; // единица измерения, например "В"
  final IconData icon;

  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.unit,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        // Цифровая клавиатура с десятичной точкой
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          suffixText: unit,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

/// Красная плашка с сообщением об ошибке (пустое поле, неверное число и т.д.)
class ErrorBox extends StatelessWidget {
  final String message;
  const ErrorBox(this.message, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0x33FF5252),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFF5252)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Color(0xFFFF8A80)),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }
}

/// Панель для вывода результатов расчёта
class ResultPanel extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const ResultPanel({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF12263A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF1E88E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

/// Одна строка результата: "Название ........ значение"
class ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight; // true — значение выделяется (это вычисленная величина)

  const ResultRow({
    super.key,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label)),
          const SizedBox(width: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 18 : 16,
              fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              color: highlight ? const Color(0xFF64B5F6) : null,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//  ОКНО «О ПРИЛОЖЕНИИ» (информация о разработчике)
// ============================================================

/// Одна пара "подпись — значение" в окне «О приложении»
Widget aboutRow(BuildContext context, String labelKey, String valueKey) {
  return Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr(context, labelKey),
          style: const TextStyle(fontSize: 12, color: Color(0xFF90A4AE)),
        ),
        const SizedBox(height: 2),
        Text(tr(context, valueKey), style: const TextStyle(fontSize: 15)),
      ],
    ),
  );
}

/// Открывает диалоговое окно «О приложении»
void showAboutAppDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.bolt, color: Color(0xFFFFC107)),
          const SizedBox(width: 8),
          Expanded(child: Text(tr(ctx, 'about'))),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ElectroCalc',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(tr(ctx, 'home_subtitle'),
                style: const TextStyle(color: Color(0xFF90A4AE))),
            const SizedBox(height: 4),
            Text('${tr(ctx, 'version')} 1.0',
                style: const TextStyle(color: Color(0xFF90A4AE))),
            const Divider(height: 28),
            aboutRow(ctx, 'developer', 'about_name'),
            aboutRow(ctx, 'university', 'about_university'),
            aboutRow(ctx, 'faculty', 'about_faculty'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(tr(ctx, 'close')),
        ),
      ],
    ),
  );
}

// ============================================================
//  ГЛАВНЫЙ ЭКРАН: меню с тремя карточками
// ============================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Верхняя панель: выбор языка и кнопка «О приложении»
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          const LanguageButton(),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: tr(context, 'about'),
            onPressed: () => showAboutAppDialog(context),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            // Заголовок приложения
            Row(
              children: const [
                Icon(Icons.bolt, size: 40, color: Color(0xFFFFC107)),
                SizedBox(width: 10),
                Text('ElectroCalc',
                    style:
                        TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              tr(context, 'home_subtitle'),
              style: const TextStyle(fontSize: 16, color: Color(0xFF90A4AE)),
            ),
            const SizedBox(height: 28),

            // Карточка 1: закон Ома
            MenuCard(
              icon: Icons.flash_on,
              title: tr(context, 'card_ohm_title'),
              subtitle: tr(context, 'card_ohm_sub'),
              colors: const [Color(0xFF1565C0), Color(0xFF42A5F5)],
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const OhmScreen())),
            ),
            const SizedBox(height: 16),

            // Карточка 2: резисторы
            MenuCard(
              icon: Icons.linear_scale,
              title: tr(context, 'card_res_title'),
              subtitle: tr(context, 'card_res_sub'),
              colors: const [Color(0xFF00695C), Color(0xFF26A69A)],
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ResistorScreen())),
            ),
            const SizedBox(height: 16),

            // Карточка 3: кабель
            MenuCard(
              icon: Icons.cable,
              title: tr(context, 'card_cab_title'),
              subtitle: tr(context, 'card_cab_sub'),
              colors: const [Color(0xFF4527A0), Color(0xFF7E57C2)],
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CableScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

/// Красивая карточка-кнопка для главного меню (с градиентом)
class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<Color> colors; // два цвета градиента
  final VoidCallback onTap; // что произойдёт при нажатии

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
              color: Color(0x66000000), blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      // Material + InkWell дают эффект "волны" при нажатии
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Color(0x33FFFFFF),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 34, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(subtitle,
                          style: const TextStyle(
                              fontSize: 14, color: Color(0xCCFFFFFF))),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
//  ЭКРАН 1: ЗАКОН ОМА И МОЩНОСТЬ
// ============================================================
class OhmScreen extends StatefulWidget {
  const OhmScreen({super.key});

  @override
  State<OhmScreen> createState() => _OhmScreenState();
}

class _OhmScreenState extends State<OhmScreen> {
  // Контроллеры хранят текст, который пользователь ввёл в поля
  final _uCtrl = TextEditingController();
  final _iCtrl = TextEditingController();
  final _rCtrl = TextEditingController();
  final _pCtrl = TextEditingController();

  Map<String, double>? _result; // итоговые значения U, I, R, P
  Set<String> _computed = {}; // какие величины были вычислены
  Msg? _error; // сообщение об ошибке (ключ перевода + параметры)

  @override
  void dispose() {
    // Освобождаем память, когда экран закрывается
    _uCtrl.dispose();
    _iCtrl.dispose();
    _rCtrl.dispose();
    _pCtrl.dispose();
    super.dispose();
  }

  /// Главная функция расчёта (формулы не менялись)
  void _calculate() {
    FocusScope.of(context).unfocus(); // прячем клавиатуру

    final texts = {
      'U': _uCtrl.text,
      'I': _iCtrl.text,
      'R': _rCtrl.text,
      'P': _pCtrl.text,
    };

    // 1. Собираем только заполненные поля и проверяем их
    final values = <String, double>{};
    for (final entry in texts.entries) {
      final t = entry.value.trim();
      if (t.isEmpty) continue; // пустое поле пропускаем
      final v = parseNumber(t);
      if (v == null || v <= 0) {
        setState(() {
          _result = null;
          _error = Msg('err_positive', [entry.key]);
        });
        return;
      }
      values[entry.key] = v;
    }

    // 2. Должно быть заполнено РОВНО два поля
    if (values.length != 2) {
      setState(() {
        _result = null;
        _error = values.length < 2
            ? Msg('err_two_fields', [values.length])
            : const Msg('err_too_many');
      });
      return;
    }

    // 3. Считаем недостающие величины по формулам
    double? u = values['U'];
    double? i = values['I'];
    double? r = values['R'];
    double? p = values['P'];

    if (u != null && i != null) {
      r = u / i; // R = U / I
      p = u * i; // P = U * I
    } else if (u != null && r != null) {
      i = u / r; // I = U / R
      p = u * u / r; // P = U² / R
    } else if (u != null && p != null) {
      i = p / u; // I = P / U
      r = u * u / p; // R = U² / P
    } else if (i != null && r != null) {
      u = i * r; // U = I * R
      p = i * i * r; // P = I² * R
    } else if (i != null && p != null) {
      u = p / i; // U = P / I
      r = p / (i * i); // R = P / I²
    } else if (r != null && p != null) {
      u = sqrt(p * r); // U = √(P * R)
      i = sqrt(p / r); // I = √(P / R)
    }

    setState(() {
      _error = null;
      _result = {'U': u!, 'I': i!, 'R': r!, 'P': p!};
      // Вычислены те величины, которые пользователь НЕ вводил
      _computed = {'U', 'I', 'R', 'P'}.difference(values.keys.toSet());
    });
  }

  /// Очистка всех полей
  void _reset() {
    setState(() {
      _uCtrl.clear();
      _iCtrl.clear();
      _rCtrl.clear();
      _pCtrl.clear();
      _result = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, 'card_ohm_title')),
        actions: const [LanguageButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            tr(context, 'ohm_hint'),
            style: const TextStyle(color: Color(0xFF90A4AE)),
          ),
          const SizedBox(height: 16),
          NumberField(
              controller: _uCtrl,
              label: tr(context, 'f_U'),
              unit: tr(context, 'u_V'),
              icon: Icons.bolt),
          NumberField(
              controller: _iCtrl,
              label: tr(context, 'f_I'),
              unit: tr(context, 'u_A'),
              icon: Icons.electric_meter),
          NumberField(
              controller: _rCtrl,
              label: tr(context, 'f_R'),
              unit: tr(context, 'u_Ohm'),
              icon: Icons.settings_ethernet),
          NumberField(
              controller: _pCtrl,
              label: tr(context, 'f_P'),
              unit: tr(context, 'u_W'),
              icon: Icons.power),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate),
                  label: Text(tr(context, 'calculate')),
                  style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: _reset,
                  style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: Text(tr(context, 'reset')),
                ),
              ),
            ],
          ),
          // Показываем ошибку (переведённую на текущий язык), если она есть
          if (_error != null)
            ErrorBox(tr(context, _error!.key, _error!.args)),
          // Показываем результат, если расчёт прошёл успешно
          if (_result != null)
            ResultPanel(
              title: tr(context, 'result'),
              children: [
                ResultRow(
                    label: tr(context, 'f_U'),
                    value: '${fmt(_result!['U']!)} ${tr(context, 'u_V')}',
                    highlight: _computed.contains('U')),
                ResultRow(
                    label: tr(context, 'f_I'),
                    value: '${fmt(_result!['I']!)} ${tr(context, 'u_A')}',
                    highlight: _computed.contains('I')),
                ResultRow(
                    label: tr(context, 'f_R'),
                    value: '${fmt(_result!['R']!)} ${tr(context, 'u_Ohm')}',
                    highlight: _computed.contains('R')),
                ResultRow(
                    label: tr(context, 'f_P'),
                    value: '${fmt(_result!['P']!)} ${tr(context, 'u_W')}',
                    highlight: _computed.contains('P')),
              ],
            ),
        ],
      ),
    );
  }
}

// ============================================================
//  ЭКРАН 2: ЦВЕТОВАЯ МАРКИРОВКА РЕЗИСТОРОВ (4 полоски)
// ============================================================

/// Описание одного цвета полоски резистора
class BandColor {
  final String key; // ключ перевода названия цвета (например, 'c_black')
  final Color color; // сам цвет для отображения
  final int? digit; // цифра (для 1-й и 2-й полоски)
  final int? exp; // степень десяти (для множителя 3-й полоски)
  final double? tol; // допуск в процентах (для 4-й полоски)

  const BandColor(this.key, this.color, {this.digit, this.exp, this.tol});
}

// Таблица цветов резистора (стандарт для 4 полосок)
const _black = BandColor('c_black', Color(0xFF111111), digit: 0, exp: 0);
const _brown =
    BandColor('c_brown', Color(0xFF795548), digit: 1, exp: 1, tol: 1);
const _red = BandColor('c_red', Color(0xFFE53935), digit: 2, exp: 2, tol: 2);
const _orange = BandColor('c_orange', Color(0xFFFB8C00), digit: 3, exp: 3);
const _yellow = BandColor('c_yellow', Color(0xFFFDD835), digit: 4, exp: 4);
const _green =
    BandColor('c_green', Color(0xFF43A047), digit: 5, exp: 5, tol: 0.5);
const _blue =
    BandColor('c_blue', Color(0xFF1E88E5), digit: 6, exp: 6, tol: 0.25);
const _violet =
    BandColor('c_violet', Color(0xFF8E24AA), digit: 7, exp: 7, tol: 0.1);
const _grey =
    BandColor('c_grey', Color(0xFF9E9E9E), digit: 8, exp: 8, tol: 0.05);
const _white = BandColor('c_white', Color(0xFFFAFAFA), digit: 9, exp: 9);
const _gold = BandColor('c_gold', Color(0xFFFFC107), exp: -1, tol: 5);
const _silver = BandColor('c_silver', Color(0xFFCFD8DC), exp: -2, tol: 10);

// Списки цветов для каждого выпадающего списка
const _firstDigitColors = [
  _brown, _red, _orange, _yellow, _green, _blue, _violet, _grey, _white
]; // 1-я цифра не может быть 0, поэтому чёрного нет
const _secondDigitColors = [
  _black, _brown, _red, _orange, _yellow, _green, _blue, _violet, _grey, _white
];
const _multiplierColors = [
  _black, _brown, _red, _orange, _yellow, _green, _blue, _violet, _grey, _white,
  _gold, _silver
];
const _toleranceColors = [
  _gold, _silver, _brown, _red, _green, _blue, _violet, _grey
];

class ResistorScreen extends StatefulWidget {
  const ResistorScreen({super.key});

  @override
  State<ResistorScreen> createState() => _ResistorScreenState();
}

class _ResistorScreenState extends State<ResistorScreen> {
  // Выбранные цвета (значения по умолчанию)
  BandColor _band1 = _brown;
  BandColor _band2 = _black;
  BandColor _band3 = _red;
  BandColor _band4 = _gold;

  /// Превращает сопротивление в Омах в строку: Ом / кОм / МОм
  /// (единицы измерения берутся из переводов)
  String _formatResistance(double ohms) {
    if (ohms >= 1e6) return '${fmt(ohms / 1e6)} ${tr(context, 'u_MOhm')}';
    if (ohms >= 1e3) return '${fmt(ohms / 1e3)} ${tr(context, 'u_kOhm')}';
    return '${fmt(ohms)} ${tr(context, 'u_Ohm')}';
  }

  /// Рисует резистор с цветными полосками
  Widget _resistorPicture() {
    // Одна цветная полоска
    Widget band(Color c) => Container(width: 16, height: 64, color: c);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(width: 40, height: 6, color: const Color(0xFFB0BEC5)), // вывод
        Container(
          width: 190,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFD7B98E), // корпус резистора
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              band(_band1.color),
              band(_band2.color),
              band(_band3.color),
              const SizedBox(width: 18), // промежуток перед допуском
              band(_band4.color),
            ],
          ),
        ),
        Container(width: 40, height: 6, color: const Color(0xFFB0BEC5)), // вывод
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Расчёт номинала: (цифра1 * 10 + цифра2) * 10^множитель
    final base = _band1.digit! * 10 + _band2.digit!;
    final ohms = base * pow(10, _band3.exp!).toDouble();
    final tol = _band4.tol!;
    final minOhms = ohms * (1 - tol / 100);
    final maxOhms = ohms * (1 + tol / 100);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, 'card_res_title')),
        actions: const [LanguageButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 8),
          _resistorPicture(),
          const SizedBox(height: 24),

          // Четыре выпадающих списка
          BandDropdown(
            label: tr(context, 'band1'),
            value: _band1,
            items: _firstDigitColors,
            describe: (c) => '${tr(context, c.key)} (${c.digit})',
            onChanged: (c) => setState(() => _band1 = c),
          ),
          BandDropdown(
            label: tr(context, 'band2'),
            value: _band2,
            items: _secondDigitColors,
            describe: (c) => '${tr(context, c.key)} (${c.digit})',
            onChanged: (c) => setState(() => _band2 = c),
          ),
          BandDropdown(
            label: tr(context, 'band3'),
            value: _band3,
            items: _multiplierColors,
            describe: (c) =>
                '${tr(context, c.key)} (${c.exp == 0 ? '×1' : '×10^${c.exp}'})',
            onChanged: (c) => setState(() => _band3 = c),
          ),
          BandDropdown(
            label: tr(context, 'band4'),
            value: _band4,
            items: _toleranceColors,
            describe: (c) => '${tr(context, c.key)} (±${fmt(c.tol!)}%)',
            onChanged: (c) => setState(() => _band4 = c),
          ),

          // Результат обновляется автоматически при выборе цвета
          ResultPanel(
            title: tr(context, 'result'),
            children: [
              ResultRow(
                  label: tr(context, 'r_nominal'),
                  value: _formatResistance(ohms),
                  highlight: true),
              ResultRow(
                  label: tr(context, 'r_tolerance'),
                  value: '±${fmt(tol)} %'),
              ResultRow(
                  label: tr(context, 'r_range'),
                  value:
                      '${_formatResistance(minOhms)} … ${_formatResistance(maxOhms)}'),
              ResultRow(
                  label: tr(context, 'r_ohms'),
                  value: '${fmt(ohms)} ${tr(context, 'u_Ohm')}'),
            ],
          ),
        ],
      ),
    );
  }
}

/// Выпадающий список с цветными кружками для выбора цвета полоски
class BandDropdown extends StatelessWidget {
  final String label;
  final BandColor value; // текущий выбранный цвет
  final List<BandColor> items; // из каких цветов можно выбирать
  final String Function(BandColor) describe; // как подписать пункт списка
  final ValueChanged<BandColor> onChanged; // что делать при выборе

  const BandDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.describe,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<BandColor>(
            value: value,
            isExpanded: true,
            items: items
                .map(
                  (c) => DropdownMenuItem<BandColor>(
                    value: c,
                    child: Row(
                      children: [
                        // Цветной кружок
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: c.color,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white54),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(describe(c),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
            onChanged: (c) {
              if (c != null) onChanged(c); // защита от null
            },
          ),
        ),
      ),
    );
  }
}

// ============================================================
//  ЭКРАН 3: РАСЧЁТ СЕЧЕНИЯ КАБЕЛЯ
// ============================================================

// Стандартные сечения проводов, мм²
const List<double> _sections = [
  1.5, 2.5, 4, 6, 10, 16, 25, 35, 50, 70, 95, 120
];
// Допустимый длительный ток, А (учебные значения, близкие к таблицам ПУЭ)
const List<double> _copperCurrents = [
  19, 27, 38, 46, 70, 85, 115, 135, 175, 215, 260, 300
];
// Для алюминия сечение 1,5 мм² не применяют — ставим 0, оно не пройдёт отбор
const List<double> _aluminumCurrents = [
  0, 21, 29, 38, 55, 70, 90, 105, 135, 165, 200, 230
];

class CableScreen extends StatefulWidget {
  const CableScreen({super.key});

  @override
  State<CableScreen> createState() => _CableScreenState();
}

class _CableScreenState extends State<CableScreen> {
  final _powerCtrl = TextEditingController(); // мощность, кВт
  final _lengthCtrl = TextEditingController(); // длина, м

  String _material = 'cu'; // 'cu' — медь, 'al' — алюминий
  bool _threePhase = false; // false — 220 В, true — 380 В

  Msg? _error; // ошибка (ключ перевода + параметры)
  Msg? _warning; // предупреждение (ключ перевода)
  double? _current; // расчётный ток
  double? _sectionByCurrent; // сечение по нагреву
  double? _sectionFinal; // итоговое сечение (с учётом падения напряжения)
  double? _drop; // падение напряжения, %

  @override
  void dispose() {
    _powerCtrl.dispose();
    _lengthCtrl.dispose();
    super.dispose();
  }

  /// Вид числа сечения: 2.5 → "2.5", 4.0 → "4"
  String _fmtSection(double s) =>
      s == s.roundToDouble() ? s.toInt().toString() : s.toString();

  /// Главная функция расчёта (формулы не менялись)
  void _calculate() {
    FocusScope.of(context).unfocus();

    // 1. Проверка полей ввода
    final power = parseNumber(_powerCtrl.text);
    final length = parseNumber(_lengthCtrl.text);

    if (_powerCtrl.text.trim().isEmpty || _lengthCtrl.text.trim().isEmpty) {
      setState(() {
        _current = null;
        _warning = null;
        _error = const Msg('err_cab_empty');
      });
      return;
    }
    if (power == null || length == null || power <= 0 || length <= 0) {
      setState(() {
        _current = null;
        _warning = null;
        _error = const Msg('err_cab_positive');
      });
      return;
    }

    // 2. Расчётный ток нагрузки
    const cosPhi = 0.95; // коэффициент мощности (принят для упрощения)
    final voltage = _threePhase ? 380.0 : 220.0;
    final current = _threePhase
        ? power * 1000 / (sqrt(3) * voltage * cosPhi) // I = P / (√3·U·cosφ)
        : power * 1000 / (voltage * cosPhi); //          I = P / (U·cosφ)

    // 3. Выбор сечения
    final currents = _material == 'cu' ? _copperCurrents : _aluminumCurrents;
    final rho = _material == 'cu' ? 0.0175 : 0.0283; // удельное сопротивление, Ом·мм²/м

    int? byCurrentIndex; // первое сечение, подходящее по току
    int? finalIndex; // первое сечение, подходящее и по току, и по падению напряжения
    double drop = 0;

    for (var k = 0; k < _sections.length; k++) {
      if (currents[k] < current) continue; // не проходит по нагреву
      byCurrentIndex ??= k;

      // Падение напряжения в процентах
      final s = _sections[k];
      final dropVolts = _threePhase
          ? sqrt(3) * rho * length * current / s // трёхфазная линия
          : 2 * rho * length * current / s; //       туда и обратно
      drop = dropVolts / voltage * 100;

      if (drop <= 5) {
        // допустимое падение напряжения — не более 5 %
        finalIndex = k;
        break;
      }
    }

    // 4. Вывод результата
    if (byCurrentIndex == null) {
      setState(() {
        _current = current;
        _sectionByCurrent = null;
        _sectionFinal = null;
        _warning = null;
        _error = Msg('err_cab_big', [fmt(current)]);
      });
      return;
    }

    setState(() {
      _error = null;
      _current = current;
      _sectionByCurrent = _sections[byCurrentIndex!];
      if (finalIndex == null) {
        _sectionFinal = null;
        _warning = const Msg('warn_drop_too_big');
      } else {
        _sectionFinal = _sections[finalIndex];
        _drop = drop;
        _warning = _sections[finalIndex] > _sections[byCurrentIndex!]
            ? const Msg('warn_increased')
            : null;
      }
    });
  }

  void _reset() {
    setState(() {
      _powerCtrl.clear();
      _lengthCtrl.clear();
      _current = null;
      _error = null;
      _warning = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, 'card_cab_title')),
        actions: const [LanguageButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          NumberField(
              controller: _powerCtrl,
              label: tr(context, 'cab_power'),
              unit: tr(context, 'u_kW'),
              icon: Icons.power),
          NumberField(
              controller: _lengthCtrl,
              label: tr(context, 'cab_length'),
              unit: tr(context, 'u_m'),
              icon: Icons.straighten),

          // Выбор материала жилы
          Text(tr(context, 'cab_material')),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                  value: 'cu', label: Text(tr(context, 'cab_copper'))),
              ButtonSegment(
                  value: 'al', label: Text(tr(context, 'cab_aluminum'))),
            ],
            selected: {_material},
            onSelectionChanged: (s) => setState(() => _material = s.first),
          ),
          const SizedBox(height: 16),

          // Выбор напряжения сети
          Text(tr(context, 'cab_voltage')),
          const SizedBox(height: 8),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(tr(context, 'cab_1ph'))),
              ButtonSegment(value: true, label: Text(tr(context, 'cab_3ph'))),
            ],
            selected: {_threePhase},
            onSelectionChanged: (s) => setState(() => _threePhase = s.first),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate),
                  label: Text(tr(context, 'calculate')),
                  style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: _reset,
                  style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: Text(tr(context, 'reset')),
                ),
              ),
            ],
          ),

          if (_error != null)
            ErrorBox(tr(context, _error!.key, _error!.args)),

          if (_current != null && _sectionByCurrent != null)
            ResultPanel(
              title: tr(context, 'result'),
              children: [
                ResultRow(
                    label: tr(context, 'cab_current'),
                    value: '${fmt(_current!)} ${tr(context, 'u_A')}'),
                ResultRow(
                    label: tr(context, 'cab_by_heat'),
                    value:
                        '${_fmtSection(_sectionByCurrent!)} ${tr(context, 'u_mm2')}'),
                if (_sectionFinal != null) ...[
                  ResultRow(
                      label: tr(context, 'cab_recommended'),
                      value:
                          '${_fmtSection(_sectionFinal!)} ${tr(context, 'u_mm2')}',
                      highlight: true),
                  ResultRow(
                      label: tr(context, 'cab_drop'),
                      value: '${fmt(_drop!)} %'),
                ],
                if (_warning != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(tr(context, _warning!.key, _warning!.args),
                        style: const TextStyle(color: Color(0xFFFFC107))),
                  ),
                const SizedBox(height: 10),
                Text(
                  tr(context, 'cab_note'),
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF90A4AE)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
