/*
    Ukraine Unity
    SA-MP 0.3.7 / SA-MP Mobile
    Бібліотеки: a_samp, a_mysql (R41-4), Pawn.CMD
    Кодування файлу: Windows-1251
*/

#include <a_samp>
#include <a_mysql>
#include <Pawn.CMD>

#if !defined INVALID_PLAYER_TEXT_DRAW
    #define INVALID_PLAYER_TEXT_DRAW (PlayerText:0xFFFF)
#endif

// Вибір скіна: чи оголошувати власні колбеки кліків у цьому файлі.
// Якщо компілятор пише "symbol already defined: OnPlayerClickTextDraw" (або ...PlayerTextDraw),
// бо колбек уже є в іншому місці файлу - поставте 0 для нього і додайте у той колбек
// рядок із коментаря "ЯКЩО 0" біля відповідного блоку нижче.
#define SKINSEL_OWN_CLICKTD    1
#define SKINSEL_OWN_CLICKPTD   1

#pragma tabsize 0

// ============================================================================
//  НАЛАШТУВАННЯ MySQL
// ============================================================================
#define MYSQL_HOST          "127.0.0.1"
#define MYSQL_USER          "gs6345"
#define MYSQL_PASS          "DErTjiC8p3"
#define MYSQL_BASE          "gs6345"

// ============================================================================
//  КООРДИНАТИ СПАВНУ (залізничний вокзал)
// ============================================================================
#define SPAWN_X             1759.0189
#define SPAWN_Y             -1898.1260
#define SPAWN_Z             13.5615
#define SPAWN_A             266.4503

// Камера під час авторизації
#define CAM_X               1785.0000
#define CAM_Y               -1925.0000
#define CAM_Z               22.0000

// ============================================================================
//  ТОЧКИ НА МАПІ (орієнтовні координати LS - змініть під свою мапу)
// ============================================================================
#define POS_STATION         SPAWN_X, SPAWN_Y, SPAWN_Z
#define POS_MAYOR           1481.0292, -1772.3114, 18.7958
#define POS_SCHOOL          -2026.50, -101.50, 35.16
#define DRIVE_CP_SIZE       5.0
#define LEARN_CAR_COUNT     4
#define LEARN_RESPAWN       120
#define POS_JOB             2182.75, -2253.55, 14.77   // роздягальня вантажника
#define POS_BAG             2230.06, -2285.63, 14.37   // де брати мішок
#define POS_TRAM_ENTER      -2275.71, 541.33, 35.11     // вхід у депо трамваїв
#define POS_NPU             627.27, -571.86, 17.91
#define POS_SBU             -2765.0, 375.0, 6.3
#define POS_NABU            -2650.0, 376.0, 6.1
#define POS_DPSU            -1694.0, 535.0, 38.6
#define POS_TRUCK           -491.72, -557.88, 25.52    // мітка GPS
#define POS_TRUCK_BASE      -483.00, -512.29, 25.52    // пікап, оренда та вантаж
#define TRUCK_SPAWN_X       -483.00
#define TRUCK_SPAWN_Y       -512.29
#define TRUCK_SPAWN_Z       25.52
#define TRUCK_SPAWN_A       90.0    // напрямок фури (змініть за потреби)
#define TRUCK_SPAWN_LIFT    0.5     // підйом по Z, щоб фура не застрягла в землі
#define TRUCK_FREE_RADIUS   5.0     // мінімальна відстань до іншого транспорту при спавні (м)
#define TRUCK_TRAILER_DIST  8.0     // відстань причепа позаду тягача (м)
#define TRUCK_TRAILER_LIFT  1.0     // підйом по Z при спавні причепа (м)
#define TRUCK_ATTACH_DELAY  300     // затримка зчеплення причепа (мс)
#define TRUCK_MODEL         515
#define TRAILER_MODEL       435
#define TRUCK_SKIN          133
#define PRICE_TRUCK         2000
#define PAY_TRUCK           3500
#define TRUCK_TIME          600     // секунд на доставку
#define TRUCK_POINTS        4

// Оренда скутерів на вокзалі
#define POS_ST_SCOOTER      1766.49, -1904.47, 13.55
#define ST_SC_SPAWN         1763.49, -1904.47, 13.55, 90.0
#define ST_SC_TIME          180000

// Робота водія автобуса (автостанція, район Market)
#define POS_BUS_WEAR        1219.27, -1811.70, 16.59
#define BUS_MODEL           437
#define BUS_SKIN            253
#define PRICE_BUS           150
#define PAY_BUS_STOP        150
#define PAY_BUS_BONUS       600
#define PAY_BUS_POINT       25
#define PAY_BUS_R1_BONUS    800
#define BUS_STOP_SECONDS    10
#define BUS_LEAVE_TIME      120000
#define BUS_R1_COUNT        27
#define BUS_SLOTS           4
#define BUS_RESPAWN_TIME    120000
#define BUS_R2_COUNT        10

// Робота шахтаря (кар'єр)
#define POS_MINE_WEAR       587.35, 875.47, -42.49
#define POS_MINE_SELL       648.57, 864.33, -42.43
#define MINE_POINTS         5
#define MINE_SKIN           27
#define MINE_PAY            180
#define MINE_TIME           4000
#define MINE_PICK_MODEL     19631
#define MINE_ORE_MODEL      2936
#define MINE_PICK_SLOT      1
#define MINE_ORE_SLOT       2

// Бізнеси на Центральному ринку
#define POS_MARKET          1152.77, -1440.68, 15.79
#define BIZ_COUNT           60
#define BIZ_DB_FIRST        11      // ID першого бізнесу в таблиці businesses
#define BIZ_PICK_FREE       1273    // зелений будинок - бізнес вільний
#define BIZ_PICK_BUSY       1272    // будинок іншого кольору - бізнес куплений
#define BIZ_PRICE           1000000
#define BIZ_SELL_PRICE      500000
#define BIZ_VW              2000    // VW бізнесу = BIZ_VW + індекс (2000..2059)
#define ACC_FIRST_SLOT      3       // слоти аксесуарів 3..9
#define ACC_SLOTS           7
#define CANISTER_MAX        20

// Квестовий персонаж на спавні (скін 59, можна 171)
#define NPC_SKIN            59
#define NPC_X               1759.0189
#define NPC_Y               -1893.5000
#define NPC_Z               13.5615
#define NPC_A               180.0
#define POS_NPC             NPC_X, NPC_Y, NPC_Z
#define POS_NPC_PICK        NPC_X, -1895.2000, NPC_Z

// Вантажник: роздягальня, видача та здача мішків
#define POS_UNLOAD          2172.56, -2250.14, 13.30   // здача мішка
#define PAY_CARGO           150
#define CARGO_NEED          30
#define CARGO_RADIUS        1.5
#define CARGO_SLOT          0
#define CARGO_MODEL         2060   // мішок

new g_CargoDone[MAX_PLAYERS];

// Час (мс) на повернення до орендованого скутера
#define SCOOTER_TIME        180000

// Скутери для оренди біля спавну (x, y, z, кут)
#define SCOOTER_COUNT       4
#define SCOOTER_MODEL       462

new const Float:g_ScooterPos[SCOOTER_COUNT][4] =
{
    {1875.0, -2512.0, 13.5, 90.0},
    {1875.0, -2509.0, 13.5, 90.0},
    {1875.0, -2506.0, 13.5, 90.0},
    {1875.0, -2503.0, 13.5, 90.0}
};

// ============================================================================
//  ЗАГАЛЬНІ КОНСТАНТИ
// ============================================================================
#define SERVER_NAME         "Ukraine Unity"

#define PASS_MIN            6
#define PASS_MAX            24
#define MAX_ATTEMPTS        3

#define START_MONEY         5000
#define START_LEVEL         1

#define GENDER_MALE         1
#define GENDER_FEMALE       2
#define SKIN_MALE           46
#define SKIN_FEMALE         11

#define MAX_GIVE_AMOUNT     1000000
#define MAX_TOTAL_MONEY     2000000000

#define PRICE_PASSPORT      200
#define PRICE_LICENSE       500
#define PRICE_THEORY        300   // вартість здачі теорії в автошколі
#define PRICE_SCOOTER       50

// Новорічна ялинка (якщо висить або провалюється - змініть XMAS_Z)
#define XMAS_X              1481.0
#define XMAS_Y              -1755.0
#define XMAS_Z              18.8
#define XMAS_TREE_MODEL     673     // 700 - інше дерево, 19076 - готова новорічна ялинка SA-MP

// Ворота на виїзді з двору Автошколи (СФ)
#define SCHOOL_GATE_X       -2047.32
#define SCHOOL_GATE_Y       -102.82
#define SCHOOL_GATE_Z       35.18
#define SCHOOL_GATE_TIME    7000

#define MAX_FRACTION        5
#define FRAC_BUILDINGS      4       // фракції 1..4 мають будівлі з інтер'єрами
#define FRAC_ZSU            5

#define POS_ZSU_WEAR        2731.58, -2416.65, 13.63    // вхід у казарму (вулиця)
#define POS_ZSU_IN          384.80, 173.80, 1008.38     // поява всередині
#define POS_ZSU_EXIT        389.80, 173.80, 1008.38
#define POS_ZSU_LOCKER      375.0, 173.80, 1008.38
#define POS_ZSU_STOCK       362.0, 173.80, 1008.38
#define POS_ZSU_MATS        2695.05, -2468.95, 13.65
#define ZSU_INT             3
#define ZSU_VW              15
#define ZSU_SKIN            287
#define ZSU_TRUCKS          4
#define ZSU_RACKS           17
#define ZSU_MAX_AMMO        15000
#define ZSU_MAX_MATS        10000
#define ZSU_MAX_MEDS        20000
#define ZSU_CRATE_AMMO      500
#define ZSU_CRATE_MATS      200
#define ZSU_CRATE_SLOT      9       // attached-слот ящика
#define ZSU_PAY             500     // премія за розвантаження
#define MAX_RANK            10

#define COLOR_WHITE         0xFFFFFFFF
#define COLOR_GREEN         0x33CC33FF
#define COLOR_RED           0xFF4040FF
#define COLOR_YELLOW        0xFFD700FF
#define COLOR_GREY          0xAFAFAFFF
#define COLOR_ORANGE        0xFF8C00FF

// Адмін-система
#define OWNER_NAME          "Yrii_Sokolov"
#define MAX_ADMIN_LEVEL     9
#define JAIL_X              264.6200
#define JAIL_Y              77.5700
#define JAIL_Z              1001.0300
#define JAIL_INT            6

// Адмін-зона (дах хмарочоса)
#define AZ_X                1544.0
#define AZ_Y                -1353.0
#define AZ_Z                329.5
#define AZ_HALF             8.0
#define AZ_BUILD_OBJECTS    0       // 1 - будувати платформу й огорожу з об'єктів (на даху є власні поручні й колізія)
#define AZ_LIFT_DEFAULT     3.0     // на скільки метрів вище AZ_Z з'являється гравець (міняється в грі: /azlift)
#define AZ_FENCE_Z          (AZ_Z - 1.0 + gAZLift)
#define AZ_FENCE_STEP       4.0

// Лікарня (All Saints General Hospital, Лос-Сантос)
#define HOSP_X              1178.0
#define HOSP_Y              -1324.0
#define HOSP_Z              14.1
#define HOSP_A              270.0

// Доми
#define NO_HOUSE            -1

enum
{
    DIALOG_NONE,
    DIALOG_REGISTER,
    DIALOG_GENDER,
    DIALOG_LOGIN,
    DIALOG_MENU,
    DIALOG_QUEST,
    DIALOG_PASSPORT,
    DIALOG_LICENSE,
    DIALOG_JOB,
    DIALOG_GPS,
    DIALOG_SCOOTER,
    DIALOG_SHIFT,
    DIALOG_GPS_PLACES,
    DIALOG_GPS_NEWBIE,
    DIALOG_GPS_JOBS,
    DIALOG_GPS_FRAC,
    DIALOG_AGE,
    DIALOG_THEORY1,
    DIALOG_THEORY2,
    DIALOG_THEORY3,
    DIALOG_THEORY4,
    DIALOG_REPORT_INPUT,
    DIALOG_REPORT_LIST,
    DIALOG_REPORT_ACTION,
    DIALOG_REPORT_REPLY,
    DIALOG_ASTATS,
    DIALOG_SPAWN,
    DIALOG_STSCOOTER,
    DIALOG_BUS_RENT,
    DIALOG_BUS_WEAR,
    DIALOG_BUS_ROUTE,
    DIALOG_FRAC_DUTY,
    DIALOG_FRAC_STOCK,
    DIALOG_MINE,
    DIALOG_BIZ_DOOR,
    DIALOG_BIZ_BUY,
    DIALOG_BIZ_SHOP,
    DIALOG_BIZ_MANAGE,
    DIALOG_BIZ_SELL,
    DIALOG_TRUCK,
    DIALOG_JOB_WEAR,
    DIALOG_MECH_OFFER,
    DIALOG_PASS_RESID,
    DIALOG_PASS_FORM,
    DIALOG_TRUCK_CARGO,
    DIALOG_ZSU_WEAR,
    DIALOG_ZSU_MATS,
    DIALOG_ZSU_STOCK,
    DIALOG_HOUSE_DOOR,
    DIALOG_HOUSE_MENU,
    DIALOG_HOUSE_SELL,
    DIALOG_HOUSE_OFFER
}

enum E_PLAYER
{
    pID,
    pPass[65],
    pSalt[17],
    pTempPass[25],
    pGender,
    pAge,
    pSkin,
    pMoney,
    pLevel,
    pExp,
    pPassport,
    pLicense,
    pFraction,
    pRank,
    pQuest,
    bool:pQuestStarted,
    pQuestProg,
    pAdmin,
    pHouse,
    pMuteTime,
    pJailTime,
    pAttempts,
    pSession,
    pPickTick,
    pPendScooter,
    pCargo,
    bool:pWorking,
    bool:pHasAccount,
    bool:pLogged
}

new MySQL:g_SQL;
new pInfo[MAX_PLAYERS][E_PLAYER];

// Візуальний вибір стартового скіна (гардеробна при реєстрації)
new bool:pSkinSelectMode[MAX_PLAYERS];
new pSkinIdx[MAX_PLAYERS];
new PlayerText:pSkinTD[MAX_PLAYERS][3]; // 0 - <<, 1 - ACCEPT, 2 - >> (особисті для кожного гравця)
new const gSkinMale[6]   = {78, 137, 230, 79, 134, 212};
new const gSkinFemale[4] = {77, 196, 197, 131};
// ============================================================================
//  ІНВЕНТАР + ЛОГОТИП (раніше inv_logo.inc, тепер усередині моду)
//  Колбеки викликаються вручну: OnGameModeInit, OnPlayerConnect, OnPlayerDisconnect,
//  OnPlayerSpawn, OnPlayerClickTextDraw, OnPlayerKeyStateChange, OnDialogResponse.
//  Інвентар: /inv або клавіша N / Y. Курсор: /cur, /cursor.
// ============================================================================

// ============================================================================
//  НАЛАШТУВАННЯ
// ============================================================================
#if !defined INV_TD_CYRILLIC
    #define INV_TD_CYRILLIC     0       // 0 = англійські підписи (SAMP Unity не малює кирилицю в TextDraw), 1 = кирилиця
#endif

#define INV_SLOTS               24
#define INV_COLS                4       // 4 колонки x 6 рядків = 24 комірки
#define INV_ROWS                6
#define INV_ITEM_COUNT          22
#define INV_MAX_STACK           99

#define INV_ITEM_MEDKIT         1       // Аптечка (+100 HP)
#define INV_ITEM_FOOD           2       // Бургер / Їжа (+35 HP)
#define INV_ITEM_REPAIRKIT      3       // Ремкомплект
#define INV_ITEM_CANISTER       4       // Каністра пального
#define INV_ITEM_GLASSES        5       // Чорні окуляри (19006)
#define INV_ITEM_WATCH          6       // Золотий годинник (19042)
#define INV_ITEM_BACKPACK       7       // Рюкзак (3026)
#define INV_ITEM_GUITAR         8       // Гітара на спину (19317)
#define INV_ITEM_HAT            9       // Чорний капелюх (18639) - слот голови
#define INV_ITEM_CLOTH1         10      // Одяг: змінює скін (ID скінів у gInvItemModel)
#define INV_ITEM_CLOTH2         11
#define INV_ITEM_CLOTH3         12
#define INV_ITEM_CLOTH4         13
#define INV_ITEM_PASSPORT       14      // Паспорт громадянина (1581)
#define INV_ITEM_LICENSE        15      // Водійські права (1581)
#define INV_ITEM_CAP            16      // Кепка (18636)
#define INV_ITEM_SHERIFF        17      // Капелюх шерифа (19095)
#define INV_ITEM_MASK           18      // Маска (19036)
#define INV_ITEM_HEADPHONES     19      // Навушники (19421)
#define INV_ITEM_SILVERWATCH    20      // Срібний годинник (19040)
#define INV_ITEM_CHAIN          21      // Золотий ланцюг (19054)
#define INV_ITEM_GLASSES2       22      // Елітні окуляри (19022)
#define INV_CLOTH_FIRST         INV_ITEM_CLOTH1
#define INV_CLOTH_LAST          INV_ITEM_CLOTH4

#define INV_ACC_COUNT           12

// Слоти одягу на панелі персонажа
#define INV_EQ_HEAD             0
#define INV_EQ_EYES             1
#define INV_EQ_BACK             2
#define INV_EQ_HAND             3
#define INV_EQ_SKIN             4
#define INV_EQ_NECK             5
#define INV_EQ_COUNT            6

// Бокс 3D-прев'ю скіна: природні пропорції, по центру лівої підкладки
#define INV_SKINVIEW_W          82.0
#define INV_SKINVIEW_H          145.0

#if !defined DIALOG_INV_DROP
    #define DIALOG_INV_DROP     7703    // ввід кількості для "Викинути"
#endif
#define DIALOG_INV_ITEM         7704    // список дій над предметом
#define DIALOG_INV_INFO         7705    // інформація про предмет

#define INV_CURSOR_COLOR        0xFFCC00FF

#define INV_CLR_OK              0x33CC33FF
#define INV_CLR_ERR             0xFF4040FF
#define INV_CLR_INFO            0xFFD700FF
#define INV_CLR_GREY            0xAFAFAFFF

#define INV_CLR_BTN_RED         0xC62828E6
#define INV_CLR_BTN_DARK        0x363636E6

// Шрифти TextDraw (4 = SPRITE_DRAW, 5 = MODEL_PREVIEW)
#define INV_FONT_SPRITE         4
#if defined TEXT_DRAW_FONT_MODEL_PREVIEW
    #define INV_FONT_MODEL      TEXT_DRAW_FONT_MODEL_PREVIEW
#else
    #define INV_FONT_MODEL      5
#endif

// ---- Команди кнопок (змініть на ваші, якщо команди називаються інакше) ----
#define INV_CMD_HELP            "/help"
#define INV_CMD_REPORT          "/report"
#define INV_CMD_GPS             "/gps"
#define INV_CMD_MENU            "/menu"
#define INV_CMD_SETTINGS        "/settings"
#define INV_CMD_TRANSPORT       "/transport"
#define INV_CMD_BUSINESS        "/business"
#define INV_CMD_QUESTS          "/quest"
#define INV_CMD_STATS           "/stats"

// ---- Макет інвентарю (екран TextDraw 640x448; чат займає верх до ~y=85) ----
#define INV_PANEL_X             123.0
#define INV_PANEL_Y             92.0
#define INV_PANEL_W             394.0
#define INV_PANEL_H             322.0

// Ліва панель: скін на всю висоту + слоти одягу + HP/ARM
#define INV_LX                  (INV_PANEL_X + 8.0)
#define INV_LW                  196.0
#define INV_CHAR_Y              (INV_PANEL_Y + 8.0)
#define INV_SKIN_W              90.0
#define INV_SKIN_H              277.0
#define INV_EQ_X                (INV_LX + 96.0)
#define INV_EQ_W                47.0
#define INV_EQ_H                47.0
#define INV_EQ_GAP              6.0
#define INV_STAT_W              100.0

// Права панель: сітка 4x6 + кнопка закриття
#define INV_RX                  (INV_PANEL_X + 214.0)
#define INV_RW                  172.0
#define INV_CELL_W              36.0
#define INV_CELL_H              42.0
#define INV_GAP_X               5.0
#define INV_GAP_Y               5.0
#define INV_GRID_X              (INV_RX + 6.5)
#define INV_GRID_Y              (INV_PANEL_Y + 8.0)

#define INV_PTD_NONE            (PlayerText:0xFFFF)

// ---- Підписи TextDraw (обробляються FixTextDrawRus) ----
#if INV_TD_CYRILLIC
    #define INV_L_TITLE         "ІНВЕНТАР"
    #define INV_L_HELP          "ДОПОМОГА"
    #define INV_L_REPORT        "РЕПОРТ"
    #define INV_L_GPS           "GPS"
    #define INV_L_MENU          "МЕНЮ"
    #define INV_L_SETTINGS      "НАЛАШТУВАННЯ"
    #define INV_L_TRANSPORT     "ТРАНСПОРТ"
    #define INV_L_BUSINESS      "БИЗНЕС"
    #define INV_L_QUESTS        "ЗАВДАННЯ"
    #define INV_L_STATS         "СТАТИСТИКА"
    #define INV_L_CLOSE         "X"
    #define INV_L_EQ_HEAD       "ГОЛОВА"
    #define INV_L_EQ_EYES       "ОЧІ"
    #define INV_L_EQ_BACK       "СПИНА"
    #define INV_L_EQ_HAND       "РУКА"
    #define INV_L_EQ_SKIN       "СКІН"
    #define INV_L_EQ_NECK       "ШИЯ"
#else
    #define INV_L_TITLE         "INVENTORY"
    #define INV_L_HELP          "HELP"
    #define INV_L_REPORT        "REPORT"
    #define INV_L_GPS           "GPS"
    #define INV_L_MENU          "MENU"
    #define INV_L_SETTINGS      "SETTINGS"
    #define INV_L_TRANSPORT     "TRANSPORT"
    #define INV_L_BUSINESS      "BUSINESS"
    #define INV_L_QUESTS        "QUESTS"
    #define INV_L_STATS         "STATS"
    #define INV_L_CLOSE         "X"
    #define INV_L_EQ_HEAD       "HEAD"
    #define INV_L_EQ_EYES       "EYES"
    #define INV_L_EQ_BACK       "BACK"
    #define INV_L_EQ_HAND       "HAND"
    #define INV_L_EQ_SKIN       "SKIN"
    #define INV_L_EQ_NECK       "NECK"
#endif

// ---- Пункти діалогу предмета (DIALOG_STYLE_LIST) ----
#define INV_D_USE               "1. Використати"
#define INV_D_WEAR              "1. Одягнути"
#define INV_D_INFO              "2. Інформація про предмет"
#define INV_D_DROP              "3. Викинути"

// ============================================================================
//  ДАНІ
// ============================================================================
// Клікабельні кнопки панелі (лишилась тільки ЗАКРИТИ)
enum
{
    INV_B_CLOSE,
    INV_B_COUNT
}

new Text:gInvBtn[INV_B_COUNT];                  // кнопки панелі
new Text:gInvEq[INV_EQ_COUNT];                  // слоти аксесуарів (клікабельні)
new Text:gInvCell[INV_SLOTS];                   // клітинки сітки (клікабельні)
new Text:gInvCellFrame[INV_SLOTS];              // жовта рамка виділення (під клітинками)
new Text:gInvGuiList[96];                       // усі статичні TextDraw панелі (для показу / приховування)
new gInvGuiCount;

new PlayerText:gInvPModel[MAX_PLAYERS][INV_SLOTS];      // 3D-модель предмета
new PlayerText:gInvPQty[MAX_PLAYERS][INV_SLOTS];        // кількість у кутку клітинки
new PlayerText:gInvPEq[MAX_PLAYERS][INV_EQ_COUNT];      // 3D-модель у слоті одягу
new PlayerText:gInvPSkin[MAX_PLAYERS];                  // 3D-прев'ю скіна
new PlayerText:gInvPHpTxt[MAX_PLAYERS];
new PlayerText:gInvPHpBar[MAX_PLAYERS];
new PlayerText:gInvPArTxt[MAX_PLAYERS];
new PlayerText:gInvPArBar[MAX_PLAYERS];
new PlayerText:gInvTest[MAX_PLAYERS][8];                // тест шрифтів (/tdtest)

new gPlayerInv[MAX_PLAYERS][INV_SLOTS][2];      // [слот][0] = ID предмета, [слот][1] = кількість
new gInvWorn[MAX_PLAYERS][INV_EQ_COUNT];        // ID одягненого предмета у слоті (0 = порожньо)
new gInvSel[MAX_PLAYERS];                       // вибрана клітинка (-1 = нічого)
new gInvDlgSlot[MAX_PLAYERS];                   // клітинка, з якою відкритий діалог
new gInvSkinShown[MAX_PLAYERS];
new gInvTimer[MAX_PLAYERS];
new gInvKeyTick[MAX_PLAYERS];
new bool:gInvCursor[MAX_PLAYERS];
new bool:gInvGuiOpen[MAX_PLAYERS];
new bool:gInvLoaded[MAX_PLAYERS];
new bool:gInvLoading[MAX_PLAYERS];
new bool:gInvHinted[MAX_PLAYERS];

// Назви для чату і діалогів (кирилиця працює завжди)
new const gInvItemName[INV_ITEM_COUNT + 1][] =
{
    "-",
    "Аптечка",
    "Бургер / Їжа",
    "Ремкомплект",
    "Каністра пального",
    "Чорні окуляри",
    "Золотий годинник",
    "Рюкзак",
    "Гітара на спину",
    "Чорний капелюх",
    "Одяг (скін 23)",
    "Одяг (скін 29)",
    "Одяг (скін 60)",
    "Одяг (скін 124)",
    "Паспорт громадянина",
    "Водійські права",
    "Кепка",
    "Капелюх шерифа",
    "Маска",
    "Навушники",
    "Срібний годинник",
    "Золотий ланцюг",
    "Елітні окуляри"
};

new const gInvItemInfo[INV_ITEM_COUNT + 1][] =
{
    "-",
    "відновлює здоров'я до максимуму (+100 HP).",
    "їжа, відновлює 35 HP.",
    "ремонтує авто, у якому ви за кермом.",
    "заправляє авто, у якому ви за кермом.",
    "аксесуар для очей: одягається / знімається.",
    "аксесуар для руки: одягається / знімається.",
    "аксесуар для спини: одягається / знімається.",
    "аксесуар для спини: одягається / знімається.",
    "аксесуар для голови: одягається / знімається.",
    "одяг: змінює ваш скін на ID 23.",
    "одяг: змінює ваш скін на ID 29.",
    "одяг: змінює ваш скін на ID 60.",
    "одяг: змінює ваш скін на ID 124.",
    "документ, що посвідчує особу.",
    "посвідчення водія.",
    "аксесуар для голови: одягається / знімається.",
    "аксесуар для голови: одягається / знімається.",
    "аксесуар для обличчя: одягається / знімається.",
    "аксесуар для голови: одягається / знімається.",
    "аксесуар для руки: одягається / знімається.",
    "прикраса на шию: одягається / знімається.",
    "аксесуар для очей: одягається / знімається."
};

// 3D-моделі предметів для клітинок (для одягу - ID скіна, він же використовується при надяганні)
new const gInvItemModel[INV_ITEM_COUNT + 1] =
{
    0,
    11738,      // аптечка
    2703,       // бургер
    18633,      // ремкомплект
    1650,       // каністра
    19006,      // чорні окуляри
    19042,      // золотий годинник
    3026,       // рюкзак
    19317,      // гітара
    18639,      // чорний капелюх
    23,         // одяг 1 (ID скіна)
    29,         // одяг 2
    60,         // одяг 3
    124,        // одяг 4
    1581,       // паспорт
    1581,       // водійські права
    18636,      // кепка
    19095,      // капелюх шерифа
    19036,      // маска
    19421,      // навушники
    19040,      // срібний годинник
    19054,      // ланцюг
    19022       // елітні окуляри
};

// Поворот і zoom прев'ю: rx, ry, rz, zoom
new const Float:gInvItemRot[INV_ITEM_COUNT + 1][4] =
{
    {  0.0, 0.0,   0.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {  0.0, 0.0,   0.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0},
    {-15.0, 0.0, -30.0, 1.0}
};

// Аксесуари: предмет, кістка, слот одягу; зміщення, поворот, масштаб (значення з g_Goods магазину)
new const gInvAccItem[INV_ACC_COUNT] =
{
    INV_ITEM_GLASSES, INV_ITEM_WATCH, INV_ITEM_BACKPACK, INV_ITEM_GUITAR, INV_ITEM_HAT, INV_ITEM_CAP,
    INV_ITEM_SHERIFF, INV_ITEM_MASK, INV_ITEM_HEADPHONES, INV_ITEM_SILVERWATCH, INV_ITEM_CHAIN, INV_ITEM_GLASSES2
};
new const gInvAccBone[INV_ACC_COUNT] = {2, 5, 1, 1, 2, 2, 2, 2, 2, 5, 1, 2};
new const gInvAccEq[INV_ACC_COUNT] =
{
    INV_EQ_EYES, INV_EQ_HAND, INV_EQ_BACK, INV_EQ_BACK, INV_EQ_HEAD, INV_EQ_HEAD,
    INV_EQ_HEAD, INV_EQ_EYES, INV_EQ_HEAD, INV_EQ_HAND, INV_EQ_NECK, INV_EQ_EYES
};
new const Float:gInvAccPos[INV_ACC_COUNT][9] =
{
    {  0.095,  0.035, 0.000,  90.0, 90.0, 0.0,  1.0, 1.0, 1.0},     // окуляри
    {  0.000,  0.000, 0.000,   0.0,  0.0, 0.0,  1.0, 1.0, 1.0},     // годинник
    { -0.150, -0.120, 0.000,   0.0,  0.0, 0.0,  1.0, 1.0, 1.0},     // рюкзак
    {  0.050, -0.150, 0.000,   0.0, 45.0, 0.0,  1.0, 1.0, 1.0},     // гітара
    {  0.155,  0.000, 0.000,   0.0, 90.0, 0.0,  1.0, 1.0, 1.0},     // чорний капелюх
    {  0.150,  0.000, 0.000,   0.0,  0.0, 0.0,  1.0, 1.0, 1.0},     // кепка
    {  0.160,  0.000, 0.000,   0.0,  0.0, 0.0,  1.0, 1.0, 1.0},     // капелюх шерифа
    {  0.095,  0.035, 0.000,  90.0, 90.0, 0.0,  1.0, 1.0, 1.0},     // маска
    {  0.080,  0.000, 0.000,  90.0, 90.0, 0.0,  1.0, 1.0, 1.0},     // навушники
    {  0.000,  0.000, 0.000,   0.0,  0.0, 0.0,  1.0, 1.0, 1.0},     // срібний годинник
    {  0.220,  0.140, 0.000,   0.0,  0.0, 0.0,  0.12, 0.12, 0.12},  // ланцюг
    {  0.095,  0.035, 0.000,  90.0, 90.0, 0.0,  1.0, 1.0, 1.0}      // елітні окуляри
};
// Attached-слот для кожного слота одягу (0..2 зайняті роботами gamemode)
new const gInvEqAttach[INV_EQ_COUNT] = {4, 3, 6, 5, 8, 7};

new const gInvEqLabel[INV_EQ_COUNT][12] =
{
    INV_L_EQ_HEAD, INV_L_EQ_EYES, INV_L_EQ_BACK, INV_L_EQ_HAND, INV_L_EQ_SKIN, INV_L_EQ_NECK
};

new const gInvBtnLabel[INV_B_COUNT][4] = { "X" };
new const gInvBtnCmd[INV_B_COUNT][4]   = { "" };

// ----------------------------------------------------------------------------
//  Таблиця кирилиці для TextDraw: індекс = (код Windows-1251 - 0xC0), значення = код символу
//  в шрифті GTA SA. За замовчуванням росіянська А-я лишається як у cp1251 (так зроблено в
//  більшості русифікаторів). Якщо у вашому клієнті літери зсунуті - поправте тут.
// ----------------------------------------------------------------------------
new const gInvRusMap[64] =
{
    0xC0, 0xC1, 0xC2, 0xC3, 0xC4, 0xC5, 0xC6, 0xC7, 0xC8, 0xC9, 0xCA, 0xCB, 0xCC, 0xCD, 0xCE, 0xCF,
    0xD0, 0xD1, 0xD2, 0xD3, 0xD4, 0xD5, 0xD6, 0xD7, 0xD8, 0xD9, 0xDA, 0xDB, 0xDC, 0xDD, 0xDE, 0xDF,
    0xE0, 0xE1, 0xE2, 0xE3, 0xE4, 0xE5, 0xE6, 0xE7, 0xE8, 0xE9, 0xEA, 0xEB, 0xEC, 0xED, 0xEE, 0xEF,
    0xF0, 0xF1, 0xF2, 0xF3, 0xF4, 0xF5, 0xF6, 0xF7, 0xF8, 0xF9, 0xFA, 0xFB, 0xFC, 0xFD, 0xFE, 0xFF
};

forward OnInvLoaded(playerid, session);
forward Inv_Tick(playerid);
forward Inv_TestEnd(playerid);

// ============================================================================
//  КИРИЛИЦЯ В TEXTDRAW
// ============================================================================

// Переводить рядок із Windows-1251 у таблицю шрифту GTA SA для TextDraw.
// Використання:  new buf[96]; FixTextDrawRus("ІНВЕНТАР", buf); TextDrawCreate(x, y, buf);
// Усі конструктори нижче (Inv_MakeText / Inv_MakePText) роблять це автоматично.
stock FixTextDrawRus(const src[], dest[], size = sizeof dest)
{
    new i = 0, c;
    for(i = 0; src[i] != EOS && i < size - 1; i++)
    {
        c = src[i];
        if(c < 0) c += 256;
        switch(c)
        {
            case 0xB2, 0xAF: c = 'I';       // І, Ї  -> I
            case 0xB3, 0xBF: c = 'i';       // і, ї  -> i
            case 0xAA: c = 'E';             // Є     -> E
            case 0xBA: c = 'e';             // є     -> e
            case 0xA5: c = 0xC3;            // Ґ     -> Г
            case 0xB4: c = 0xE3;            // ґ     -> г
            default:
            {
                if(c >= 0xC0) c = gInvRusMap[c - 0xC0];
            }
        }
        dest[i] = c;
    }
    dest[i] = EOS;
    return i;
}

// ============================================================================
//  TEXTDRAW: допоміжні конструктори
// ============================================================================

// Звичайний напис (без коробки), кирилиця проходить через FixTextDrawRus
stock Text:Inv_MakeText(Float:x, Float:y, const text[], font, Float:lx, Float:ly, color, align, outline = 0)
{
    new buf[96];
    FixTextDrawRus(text, buf);
    new Text:td = TextDrawCreate(x, y, buf);
    TextDrawFont(td, font);
    TextDrawLetterSize(td, lx, ly);
    TextDrawColor(td, color);
    TextDrawAlignment(td, align);
    TextDrawSetProportional(td, true);
    TextDrawBackgroundColor(td, 0x000000FF);
    TextDrawSetOutline(td, outline);
    TextDrawSetShadow(td, 0);
    return td;
}

// Точний кольоровий прямокутник (спрайт LD_SPAC:white), опційно клікабельний.
// TextDrawTextSize(w, h) для спрайта = ТОЧНА зона натискання.
stock Text:Inv_MakeRect(Float:x, Float:y, Float:w, Float:h, color, bool:selectable = false)
{
    new Text:td = TextDrawCreate(x, y, "LD_SPAC:white");
    TextDrawFont(td, INV_FONT_SPRITE);
    TextDrawLetterSize(td, 0.5, 1.0);
    TextDrawTextSize(td, w, h);
    TextDrawColor(td, color);
    TextDrawSetShadow(td, 0);
    TextDrawSetOutline(td, 0);
    if(selectable) TextDrawSetSelectable(td, true);
    return td;
}

// Реєстр статичних TextDraw панелі
stock Text:Inv_Reg(Text:td)
{
    if(gInvGuiCount < sizeof gInvGuiList) gInvGuiList[gInvGuiCount++] = td;
    return td;
}

// Кнопка панелі: клікабельний прямокутник + підпис по центру (підпис не клікабельний)
stock Inv_MakeButton(idx, Float:x, Float:y, Float:w, Float:h, color)
{
    gInvBtn[idx] = Inv_Reg(Inv_MakeRect(x, y, w, h, color, true));
    Inv_Reg(Inv_MakeText(x + w / 2.0, y + (h - 11.0) / 2.0, gInvBtnLabel[idx], 1, 0.26, 1.2, 0xFFFFFFFF, 2, 1));
    return 1;
}

// Конструктори персональних TextDraw
stock PlayerText:Inv_MakePText(playerid, Float:x, Float:y, const text[], font, Float:lx, Float:ly, color, align, outline = 1)
{
    new buf[96];
    FixTextDrawRus(text, buf);
    new PlayerText:pt = CreatePlayerTextDraw(playerid, x, y, buf);
    PlayerTextDrawFont(playerid, pt, font);
    PlayerTextDrawLetterSize(playerid, pt, lx, ly);
    PlayerTextDrawColor(playerid, pt, color);
    PlayerTextDrawAlignment(playerid, pt, align);
    PlayerTextDrawSetProportional(playerid, pt, true);
    PlayerTextDrawBackgroundColor(playerid, pt, 0x000000FF);
    PlayerTextDrawSetOutline(playerid, pt, outline);
    PlayerTextDrawSetShadow(playerid, pt, 0);
    PlayerTextDrawSetSelectable(playerid, pt, false);
    PlayerTextDrawShow(playerid, pt);
    return pt;
}

stock PlayerText:Inv_MakePRect(playerid, Float:x, Float:y, Float:w, Float:h, color)
{
    new PlayerText:pt = CreatePlayerTextDraw(playerid, x, y, "LD_SPAC:white");
    PlayerTextDrawFont(playerid, pt, INV_FONT_SPRITE);
    PlayerTextDrawLetterSize(playerid, pt, 0.5, 1.0);
    PlayerTextDrawTextSize(playerid, pt, w, h);
    PlayerTextDrawColor(playerid, pt, color);
    PlayerTextDrawSetShadow(playerid, pt, 0);
    PlayerTextDrawSetOutline(playerid, pt, 0);
    PlayerTextDrawSetSelectable(playerid, pt, false);
    PlayerTextDrawShow(playerid, pt);
    return pt;
}

// 3D-модель (TEXT_DRAW_FONT_MODEL_PREVIEW); не клікабельна, щоб клік проходив на клітинку під нею
stock PlayerText:Inv_MakePModel(playerid, Float:x, Float:y, Float:w, Float:h, model, Float:rx, Float:ry, Float:rz, Float:zoom)
{
    new PlayerText:pt = CreatePlayerTextDraw(playerid, x, y, "_");
    PlayerTextDrawFont(playerid, pt, INV_FONT_MODEL);
    PlayerTextDrawLetterSize(playerid, pt, 0.0, 0.0);
    PlayerTextDrawTextSize(playerid, pt, w, h);
    PlayerTextDrawColor(playerid, pt, 0xFFFFFFFF);
    PlayerTextDrawBackgroundColor(playerid, pt, 0x00000000);
    PlayerTextDrawSetPreviewModel(playerid, pt, model);
    PlayerTextDrawSetPreviewRot(playerid, pt, rx, ry, rz, zoom);
    PlayerTextDrawSetSelectable(playerid, pt, false);
    PlayerTextDrawShow(playerid, pt);
    return pt;
}

stock Float:Inv_CellX(col)
{
    return INV_GRID_X + float(col) * (INV_CELL_W + INV_GAP_X);
}

stock Float:Inv_CellY(row)
{
    return INV_GRID_Y + float(row) * (INV_CELL_H + INV_GAP_Y);
}

// ============================================================================
//  ЛОГОТИП UKRAINE UNITY (TextDraw, сітка 640x480)
//  Значок "U" складений із тонких смужок (плавне заокруглення), напис - шрифтом 2.
//  gLogoHud - праворуч угорі НАД грошима, gLogoAuth - на екрані входу.
// ============================================================================
#define LOGO_TD_MAX             48
#define LOGO_RED                0xFA1B08FF
#define LOGO_W                  20.0    // ширина значка U
#define LOGO_H                  34.0    // висота значка U
#define LOGO_ARM                6.8     // товщина стійки U

new Text:gLogoHud[LOGO_TD_MAX];
new Text:gLogoAuth[LOGO_TD_MAX];
new gLogoCount;

stock Logo_Build(Text:dst[], Float:ox, Float:oy)
{
    new n = 0;
    new Float:rx  = LOGO_W / 2.0;       // зовнішній радіус по X
    new Float:ry  = rx * 1.5;           // по Y більший: екран розтягує X у 1.5 раза
    new Float:irx = rx - LOGO_ARM;      // внутрішній радіус
    new Float:iry = ry * irx / rx;
    new Float:cx  = ox + rx;
    new Float:top = LOGO_H - ry;        // висота прямої частини стійок
    new Float:y, Float:t, Float:wo, Float:wi;

    dst[n++] = Inv_MakeRect(ox, oy, LOGO_ARM, top + 0.2, LOGO_RED);
    dst[n++] = Inv_MakeRect(cx + irx, oy, LOGO_ARM, top + 0.2, LOGO_RED);

    new rows = floatround(ry, floatround_ceil);
    for(new i = 0; i < rows; i++)
    {
        y = float(i) + 0.5;
        t = y / ry;
        if(t >= 1.0) break;
        wo = rx * floatsqroot(1.0 - t * t);
        wi = 0.0;
        if(y < iry)
        {
            t = y / iry;
            wi = irx * floatsqroot(1.0 - t * t);
        }
        if(n + 4 > LOGO_TD_MAX) break;
        if(wi > 0.3)
        {
            dst[n++] = Inv_MakeRect(cx - wo, oy + top + float(i), wo - wi, 1.15, LOGO_RED);
            dst[n++] = Inv_MakeRect(cx + wi, oy + top + float(i), wo - wi, 1.15, LOGO_RED);
        }
        else dst[n++] = Inv_MakeRect(cx - wo, oy + top + float(i), wo * 2.0, 1.15, LOGO_RED);
    }

    new Float:tx = ox + LOGO_W + 5.0;
    dst[n++] = Inv_MakeText(tx, oy - 1.0,  "UKRAINE", 2, 0.45, 2.1, LOGO_RED, 1, 0);
    dst[n++] = Inv_MakeText(tx, oy + 16.5, "UNITY",   2, 0.45, 2.1, LOGO_RED, 1, 0);
    return n;
}

stock Inv_CreateTextDraws()
{
    gLogoCount = Logo_Build(gLogoHud, 486.0, 1.5);     // вище грошей і смужки здоров'я
    Logo_Build(gLogoAuth, 486.0, 4.0);
    return 1;
}

stock ShowServerHUD(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    for(new i = 0; i < gLogoCount; i++) TextDrawShowForPlayer(playerid, gLogoHud[i]);
    return 1;
}

stock HideServerHUD(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    for(new i = 0; i < gLogoCount; i++) TextDrawHideForPlayer(playerid, gLogoHud[i]);
    return 1;
}

stock ShowAuthLogo(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    for(new i = 0; i < gLogoCount; i++) TextDrawShowForPlayer(playerid, gLogoAuth[i]);
    return 1;
}

stock HideAuthLogo(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    for(new i = 0; i < gLogoCount; i++) TextDrawHideForPlayer(playerid, gLogoAuth[i]);
    return 1;
}

// ============================================================================
//  TEXTDRAW: каркас графічного інвентарю (глобальні TextDraw)
//  Порядок створення = порядок малювання (нижні шари створюються першими).
// ============================================================================
stock Inv_CreateGui()
{
    new Float:x, Float:y;
    gInvGuiCount = 0;

    // --- Підкладка: тонка рамка + темна напівпрозора панель + роздільник ---
    Inv_Reg(Inv_MakeRect(INV_PANEL_X - 1.5, INV_PANEL_Y - 1.5, INV_PANEL_W + 3.0, INV_PANEL_H + 3.0, 0x444444A0));
    Inv_Reg(Inv_MakeRect(INV_PANEL_X, INV_PANEL_Y, INV_PANEL_W, INV_PANEL_H, 0x0B0B0BC8));
    Inv_Reg(Inv_MakeRect(INV_PANEL_X + 209.0, INV_PANEL_Y + 8.0, 1.5, INV_PANEL_H - 16.0, 0x666666A0));

    // --- Персонаж: підкладка під 3D-скін ---
    Inv_Reg(Inv_MakeRect(INV_LX, INV_CHAR_Y, INV_SKIN_W, INV_SKIN_H, 0x1C1C1CD2));

    // --- 6 слотів (3 ряди по 2), клікабельні, з підписом зверху ---
    for(new e = 0; e < INV_EQ_COUNT; e++)
    {
        x = INV_EQ_X + float(e % 2) * (INV_EQ_W + INV_EQ_GAP);
        y = INV_CHAR_Y + float(e / 2) * (INV_EQ_H + INV_EQ_GAP);
        gInvEq[e] = Inv_Reg(Inv_MakeRect(x, y, INV_EQ_W, INV_EQ_H, 0x2A2A2AE0, true));
        Inv_Reg(Inv_MakeText(x + INV_EQ_W / 2.0, y + 1.5, gInvEqLabel[e], 1, 0.2, 0.9, 0xB0B0B0FF, 2, 0));
    }

    // --- Підкладки смуг HP / ARM ---
    Inv_Reg(Inv_MakeRect(INV_EQ_X, INV_CHAR_Y + 197.0, INV_STAT_W, 8.0, 0x000000B0));
    Inv_Reg(Inv_MakeRect(INV_EQ_X, INV_CHAR_Y + 237.0, INV_STAT_W, 8.0, 0x000000B0));

    // Жовті рамки виділення (під клітинками, показуються лише для вибраної; не у списку Inv_Reg)
    for(new s = 0; s < INV_SLOTS; s++)
    {
        x = Inv_CellX(s % INV_COLS);
        y = Inv_CellY(s / INV_COLS);
        gInvCellFrame[s] = Inv_MakeRect(x - 2.0, y - 2.0, INV_CELL_W + 4.0, INV_CELL_H + 4.0, 0xFFCC00FF);
    }

    // Клітинки сітки 4x6 (клікабельні)
    for(new s = 0; s < INV_SLOTS; s++)
    {
        x = Inv_CellX(s % INV_COLS);
        y = Inv_CellY(s / INV_COLS);
        gInvCell[s] = Inv_Reg(Inv_MakeRect(x, y, INV_CELL_W, INV_CELL_H, 0x2E2E2EE0, true));
    }

    // Червона кнопка ЗАКРИТИ знизу праворуч
    Inv_MakeButton(INV_B_CLOSE, INV_RX, INV_PANEL_Y + 293.0, INV_RW, 21.0, INV_CLR_BTN_RED);
    return 1;
}

// ============================================================================
//  КУРСОР (вибір кнопок)
// ============================================================================
stock Inv_CursorOn(playerid)
{
    gInvCursor[playerid] = true;
    SelectTextDraw(playerid, INV_CURSOR_COLOR);
    return 1;
}

stock Inv_CursorOff(playerid)
{
    if(!gInvCursor[playerid]) return 0;
    gInvCursor[playerid] = false;
    CancelSelectTextDraw(playerid);
    return 1;
}

// ============================================================================
//  ІНВЕНТАР: базові функції
// ============================================================================
stock Inv_ValidItem(item)
{
    return (item >= 1 && item <= INV_ITEM_COUNT);
}

// Індекс аксесуара в таблицях (-1 = це не аксесуар)
stock Inv_AccIndex(item)
{
    for(new a = 0; a < INV_ACC_COUNT; a++)
    {
        if(gInvAccItem[a] == item) return a;
    }
    return -1;
}

stock Inv_IsDoc(item)
{
    return (item == INV_ITEM_PASSPORT || item == INV_ITEM_LICENSE);
}

// Документи й аксесуари - по одній штуці на гравця
stock Inv_IsUnique(item)
{
    return (Inv_IsDoc(item) || Inv_AccIndex(item) != -1);
}

// ID предмета-аксесуара за моделлю з магазину (0 = немає такого)
stock Inv_ItemByModel(model)
{
    for(new a = 0; a < INV_ACC_COUNT; a++)
    {
        if(gInvItemModel[gInvAccItem[a]] == model) return gInvAccItem[a];
    }
    return 0;
}

stock Inv_IsReady(playerid)
{
    return gInvLoaded[playerid] ? 1 : 0;
}

stock Inv_IsWorn(playerid, item)
{
    if(item >= INV_CLOTH_FIRST && item <= INV_CLOTH_LAST) return (GetPlayerSkin(playerid) == gInvItemModel[item]);
    new a = Inv_AccIndex(item);
    if(a == -1) return 0;
    return (gInvWorn[playerid][gInvAccEq[a]] == item);
}

// Індекс аксесуара, одягненого у слот eq (-1 = жодного)
stock Inv_EqAcc(playerid, eq)
{
    if(eq < 0 || eq >= INV_EQ_COUNT || gInvWorn[playerid][eq] == 0) return -1;
    return Inv_AccIndex(gInvWorn[playerid][eq]);
}

stock Inv_UsedSlots(playerid)
{
    new c = 0;
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gPlayerInv[playerid][s][0] >= 1 && gPlayerInv[playerid][s][1] >= 1) c++;
    }
    return c;
}

stock Inv_Reset(playerid)
{
    for(new s = 0; s < INV_SLOTS; s++)
    {
        gPlayerInv[playerid][s][0] = 0;
        gPlayerInv[playerid][s][1] = 0;
        gInvPModel[playerid][s] = INV_PTD_NONE;
        gInvPQty[playerid][s] = INV_PTD_NONE;
    }
    for(new e = 0; e < INV_EQ_COUNT; e++) gInvPEq[playerid][e] = INV_PTD_NONE;
    for(new t = 0; t < 8; t++) gInvTest[playerid][t] = INV_PTD_NONE;
    for(new e = 0; e < INV_EQ_COUNT; e++) gInvWorn[playerid][e] = 0;
    gInvPSkin[playerid] = INV_PTD_NONE;
    gInvPHpTxt[playerid] = INV_PTD_NONE;
    gInvPHpBar[playerid] = INV_PTD_NONE;
    gInvPArTxt[playerid] = INV_PTD_NONE;
    gInvPArBar[playerid] = INV_PTD_NONE;
    gInvSel[playerid] = -1;
    gInvDlgSlot[playerid] = -1;
    gInvSkinShown[playerid] = -1;
    gInvTimer[playerid] = 0;
    gInvKeyTick[playerid] = 0;
    gInvCursor[playerid] = false;
    gInvGuiOpen[playerid] = false;
    gInvLoaded[playerid] = false;
    gInvLoading[playerid] = false;
    gInvHinted[playerid] = false;
    return 1;
}

stock Inv_Count(playerid, item)
{
    new total = 0;
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gPlayerInv[playerid][s][0] == item) total += gPlayerInv[playerid][s][1];
    }
    return total;
}

stock GetPlayerItemAmount(playerid, item_id)
{
    if(!Inv_ValidItem(item_id)) return 0;
    return Inv_Count(playerid, item_id) + ((Inv_AccIndex(item_id) != -1 && Inv_IsWorn(playerid, item_id)) ? 1 : 0);
}

// ----------------------------------------------------------------------------
//  MySQL: таблиця player_inventory (account_id, items = "id:к-сть,id:к-сть,...")
// ----------------------------------------------------------------------------
stock Inv_Save(playerid)
{
    if(g_SQL == MYSQL_INVALID_HANDLE) return 0;
    if(!gInvLoaded[playerid] || pInfo[playerid][pID] <= 0) return 0;

    new data[200], worn[64], part[12], query[512];
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gPlayerInv[playerid][s][0] < 1 || gPlayerInv[playerid][s][1] < 1) continue;
        format(part, sizeof part, "%d:%d,", gPlayerInv[playerid][s][0], gPlayerInv[playerid][s][1]);
        strcat(data, part);
    }
    for(new e = 0; e < INV_EQ_COUNT; e++)
    {
        if(gInvWorn[playerid][e] == 0) continue;
        format(part, sizeof part, "%d,", gInvWorn[playerid][e]);
        strcat(worn, part);
    }
    mysql_format(g_SQL, query, sizeof query,
        "REPLACE INTO `player_inventory` (`account_id`, `items`, `worn`) VALUES (%d, '%e', '%e')",
        pInfo[playerid][pID], data, worn);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock Inv_Deserialize(playerid, const data[])
{
    new pos = 0, len = strlen(data), slot = 0;
    while(pos < len && slot < INV_SLOTS)
    {
        new comma = strfind(data, ",", false, pos);
        if(comma == -1) comma = len;
        new colon = strfind(data, ":", false, pos);
        if(colon != -1 && colon < comma)
        {
            new id = strval(data[pos]);
            new amt = strval(data[colon + 1]);
            if(id >= 1 && id <= INV_ITEM_COUNT && amt >= 1)
            {
                if(amt > INV_MAX_STACK) amt = INV_MAX_STACK;
                gPlayerInv[playerid][slot][0] = id;
                gPlayerInv[playerid][slot][1] = amt;
                slot++;
            }
        }
        pos = comma + 1;
    }
    return 1;
}

stock Inv_Load(playerid)
{
    if(g_SQL == MYSQL_INVALID_HANDLE || pInfo[playerid][pID] <= 0) return 0;
    gInvLoading[playerid] = true;
    new query[128];
    mysql_format(g_SQL, query, sizeof query,
        "SELECT `items`, `worn` FROM `player_inventory` WHERE `account_id` = %d LIMIT 1", pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query, "OnInvLoaded", "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public OnInvLoaded(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    gInvLoading[playerid] = false;
    new rows;
    cache_get_row_count(rows);
    if(rows > 0)
    {
        new data[256];
        cache_get_value_name(0, "items", data, sizeof data);
        Inv_Deserialize(playerid, data);

        new worn[64], pos = 0;
        cache_get_value_name(0, "worn", worn, sizeof worn);
        while(worn[pos] != EOS)
        {
            new a = Inv_AccIndex(strval(worn[pos]));
            if(a != -1) gInvWorn[playerid][gInvAccEq[a]] = gInvAccItem[a];
            new comma = strfind(worn, ",", false, pos);
            if(comma == -1) break;
            pos = comma + 1;
        }
    }
    gInvLoaded[playerid] = true;
    Inv_ApplyWorn(playerid);
    CallLocalFunction("OnPlayerInventoryReady", "d", playerid);
    return 1;
}

// ----------------------------------------------------------------------------
//  Видача / вилучення предметів (викликайте з магазинів 24/7, аптеки, аксесуарів)
// ----------------------------------------------------------------------------
stock GivePlayerItem(playerid, item_id, amount)
{
    if(!IsPlayerConnected(playerid) || !Inv_ValidItem(item_id)) return 0;
    if(amount < 1 || amount > INV_MAX_STACK * INV_SLOTS) return 0;
    if(!gInvLoaded[playerid])
    {
        SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Інвентар ще завантажується, спробуйте за секунду.");
        return 0;
    }

    if(Inv_IsUnique(item_id) && (amount != 1 || GetPlayerItemAmount(playerid, item_id) > 0)) return 0;

    // чи вистачить місця
    new space = 0;
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gPlayerInv[playerid][s][0] == item_id) space += INV_MAX_STACK - gPlayerInv[playerid][s][1];
        else if(gPlayerInv[playerid][s][0] < 1) space += INV_MAX_STACK;
    }
    if(space < amount)
    {
        SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Інвентар переповнений!");
        return 0;
    }

    new left = amount;
    for(new s = 0; s < INV_SLOTS && left > 0; s++)
    {
        if(gPlayerInv[playerid][s][0] != item_id || gPlayerInv[playerid][s][1] >= INV_MAX_STACK) continue;
        new add = INV_MAX_STACK - gPlayerInv[playerid][s][1];
        if(add > left) add = left;
        gPlayerInv[playerid][s][1] += add;
        left -= add;
    }
    for(new s = 0; s < INV_SLOTS && left > 0; s++)
    {
        if(gPlayerInv[playerid][s][0] >= 1) continue;
        new add = left;
        if(add > INV_MAX_STACK) add = INV_MAX_STACK;
        gPlayerInv[playerid][s][0] = item_id;
        gPlayerInv[playerid][s][1] = add;
        left -= add;
    }

    new msg[96];
    format(msg, sizeof msg, "[Інвентар] Ви отримали: %s x%d.", gInvItemName[item_id], amount);
    SendClientMessage(playerid, INV_CLR_OK, msg);
    Inv_Save(playerid);
    if(gInvGuiOpen[playerid]) Inv_GuiRefresh(playerid);
    return 1;
}

stock Inv_ApplyWorn(playerid)
{
    for(new e = 0; e < INV_EQ_COUNT; e++)
    {
        new a = Inv_EqAcc(playerid, e);
        if(a == -1) continue;
        SetPlayerAttachedObject(playerid, gInvEqAttach[e], gInvItemModel[gInvAccItem[a]], gInvAccBone[a],
            gInvAccPos[a][0], gInvAccPos[a][1], gInvAccPos[a][2],
            gInvAccPos[a][3], gInvAccPos[a][4], gInvAccPos[a][5],
            gInvAccPos[a][6], gInvAccPos[a][7], gInvAccPos[a][8]);
    }
    return 1;
}

// Аксесуар із клітинки slot -> на персонажа. Той, що був у слоті одягу, лягає в цю ж клітинку.
stock Inv_Equip(playerid, slot)
{
    new item = gPlayerInv[playerid][slot][0], a = Inv_AccIndex(item);
    if(a == -1 || gPlayerInv[playerid][slot][1] < 1) return 0;

    new eq = gInvAccEq[a], old = gInvWorn[playerid][eq];
    if(gPlayerInv[playerid][slot][1] > 1)
    {
        // стара стопка з кількома копіями: для заміни потрібна вільна клітинка
        if(old != 0 && !Inv_PutToGrid(playerid, old)) return 0;
        gPlayerInv[playerid][slot][1]--;
    }
    else
    {
        gPlayerInv[playerid][slot][0] = old;
        gPlayerInv[playerid][slot][1] = (old != 0) ? 1 : 0;
    }
    gInvWorn[playerid][eq] = item;
    Inv_ApplyWorn(playerid);
    Inv_Save(playerid);

    new msg[96];
    format(msg, sizeof msg, "[Інвентар] Ви одягли: %s.", gInvItemName[item]);
    SendClientMessage(playerid, INV_CLR_OK, msg);
    return 1;
}

// Покласти одну штуку у першу вільну клітинку (0 = інвентар повний)
stock Inv_PutToGrid(playerid, item)
{
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gPlayerInv[playerid][s][0] >= 1) continue;
        gPlayerInv[playerid][s][0] = item;
        gPlayerInv[playerid][s][1] = 1;
        return 1;
    }
    return 0;
}

// Зняти предмет зі слота одягу eq і повернути в сітку
stock Inv_Unequip(playerid, eq)
{
    new item = gInvWorn[playerid][eq];
    if(item == 0) return 0;
    if(!Inv_PutToGrid(playerid, item))
    {
        SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Немає вільної клітинки, щоб зняти предмет.");
        return 0;
    }
    gInvWorn[playerid][eq] = 0;
    RemovePlayerAttachedObject(playerid, gInvEqAttach[eq]);
    Inv_Save(playerid);

    new msg[96];
    format(msg, sizeof msg, "[Інвентар] Ви зняли: %s.", gInvItemName[item]);
    SendClientMessage(playerid, INV_CLR_INFO, msg);
    return 1;
}

stock Inv_RemoveSlot(playerid, slot, amount)
{
    gPlayerInv[playerid][slot][1] -= amount;
    if(gPlayerInv[playerid][slot][1] <= 0)
    {
        gPlayerInv[playerid][slot][0] = 0;
        gPlayerInv[playerid][slot][1] = 0;
    }
    Inv_Save(playerid);
    return 1;
}

stock TakePlayerItem(playerid, item_id, amount)
{
    if(!IsPlayerConnected(playerid) || !Inv_ValidItem(item_id) || amount < 1) return 0;
    if(GetPlayerItemAmount(playerid, item_id) < amount) return 0;
    new left = amount;
    for(new s = INV_SLOTS - 1; s >= 0 && left > 0; s--)
    {
        if(gPlayerInv[playerid][s][0] != item_id) continue;
        new take = gPlayerInv[playerid][s][1];
        if(take > left) take = left;
        Inv_RemoveSlot(playerid, s, take);
        left -= take;
    }
    // решта - одягнений предмет
    if(left > 0 && Inv_AccIndex(item_id) != -1)
    {
        new eq = gInvAccEq[Inv_AccIndex(item_id)];
        gInvWorn[playerid][eq] = 0;
        RemovePlayerAttachedObject(playerid, gInvEqAttach[eq]);
        Inv_Save(playerid);
    }
    if(gInvGuiOpen[playerid]) Inv_GuiRefresh(playerid);
    return 1;
}

// ----------------------------------------------------------------------------
//  Використання предметів
// ----------------------------------------------------------------------------
// Заглушка заправки: у вашому gamemode системи пального немає.
stock Inv_RefuelVehicle(vehicleid)
{
    #pragma unused vehicleid
    return 1;
}

stock Inv_UseItem(playerid, slot)
{
    if(slot < 0 || slot >= INV_SLOTS) return 0;
    new item = gPlayerInv[playerid][slot][0];
    if(!Inv_ValidItem(item) || gPlayerInv[playerid][slot][1] < 1) return 0;

    switch(item)
    {
        case INV_ITEM_MEDKIT, INV_ITEM_FOOD:
        {
            new Float:hp;
            GetPlayerHealth(playerid, hp);
            if(hp >= 100.0) return SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] У вас уже повне здоров'я.");
            if(item == INV_ITEM_MEDKIT)
            {
                hp += 100.0;
                SendClientMessage(playerid, INV_CLR_OK, "[Інвентар] Ви використали аптечку (+100 HP).");
            }
            else
            {
                hp += 35.0;
                SendClientMessage(playerid, INV_CLR_OK, "[Інвентар] Ви з'їли їжу (+35 HP).");
            }
            if(hp > 100.0) hp = 100.0;
            SetPlayerHealth(playerid, hp);
            Inv_RemoveSlot(playerid, slot, 1);
        }
        case INV_ITEM_REPAIRKIT:
        {
            if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
                return SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Ремкомплект можна використати лише за кермом.");
            new vid = GetPlayerVehicleID(playerid);
            RepairVehicle(vid);
            SetVehicleHealth(vid, 1000.0);
            SendClientMessage(playerid, INV_CLR_OK, "[Інвентар] Авто відремонтовано.");
            Inv_RemoveSlot(playerid, slot, 1);
        }
        case INV_ITEM_CANISTER:
        {
            if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
                return SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Каністру можна використати лише за кермом.");
            Inv_RefuelVehicle(GetPlayerVehicleID(playerid));
            SendClientMessage(playerid, INV_CLR_OK, "[Інвентар] Авто заправлено.");
            Inv_RemoveSlot(playerid, slot, 1);
        }
        case INV_ITEM_GLASSES .. INV_ITEM_HAT, INV_ITEM_CAP .. INV_ITEM_GLASSES2:
        {
            Inv_Equip(playerid, slot);
        }
        case INV_CLOTH_FIRST .. INV_CLOTH_LAST:
        {
            if(GetPlayerSkin(playerid) == gInvItemModel[item])
                return SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Цей одяг уже на вас.");
            SetPlayerSkin(playerid, gInvItemModel[item]);
            SendClientMessage(playerid, INV_CLR_OK, "[Інвентар] Ви змінили одяг.");
        }
    }
    return 1;
}

// ============================================================================
//  ГРАФІЧНИЙ ІНВЕНТАР: персональні TextDraw
// ============================================================================

// Видалити всі персональні TextDraw (моделі, кількість, скін, HP/ARM, слоти одягу)
stock Inv_GuiDestroyItems(playerid)
{
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(gInvPModel[playerid][s] != INV_PTD_NONE)
        {
            PlayerTextDrawDestroy(playerid, gInvPModel[playerid][s]);
            gInvPModel[playerid][s] = INV_PTD_NONE;
        }
        if(gInvPQty[playerid][s] != INV_PTD_NONE)
        {
            PlayerTextDrawDestroy(playerid, gInvPQty[playerid][s]);
            gInvPQty[playerid][s] = INV_PTD_NONE;
        }
    }
    for(new e = 0; e < INV_EQ_COUNT; e++)
    {
        if(gInvPEq[playerid][e] != INV_PTD_NONE)
        {
            PlayerTextDrawDestroy(playerid, gInvPEq[playerid][e]);
            gInvPEq[playerid][e] = INV_PTD_NONE;
        }
    }
    if(gInvPSkin[playerid] != INV_PTD_NONE)  { PlayerTextDrawDestroy(playerid, gInvPSkin[playerid]);  gInvPSkin[playerid] = INV_PTD_NONE; }
    if(gInvPHpTxt[playerid] != INV_PTD_NONE) { PlayerTextDrawDestroy(playerid, gInvPHpTxt[playerid]); gInvPHpTxt[playerid] = INV_PTD_NONE; }
    if(gInvPHpBar[playerid] != INV_PTD_NONE) { PlayerTextDrawDestroy(playerid, gInvPHpBar[playerid]); gInvPHpBar[playerid] = INV_PTD_NONE; }
    if(gInvPArTxt[playerid] != INV_PTD_NONE) { PlayerTextDrawDestroy(playerid, gInvPArTxt[playerid]); gInvPArTxt[playerid] = INV_PTD_NONE; }
    if(gInvPArBar[playerid] != INV_PTD_NONE) { PlayerTextDrawDestroy(playerid, gInvPArBar[playerid]); gInvPArBar[playerid] = INV_PTD_NONE; }
    return 1;
}

// Жовта рамка тільки навколо вибраної клітинки
stock Inv_GuiUpdateFrames(playerid)
{
    for(new s = 0; s < INV_SLOTS; s++)
    {
        if(s == gInvSel[playerid]) TextDrawShowForPlayer(playerid, gInvCellFrame[s]);
        else TextDrawHideForPlayer(playerid, gInvCellFrame[s]);
    }
    return 1;
}

// HP / ARM (смуги + текст) і скін (якщо змінився)
stock Inv_UpdateStats(playerid)
{
    if(gInvPHpBar[playerid] == INV_PTD_NONE || gInvPArBar[playerid] == INV_PTD_NONE) return 0;

    new Float:hp, Float:ar, Float:w, str[24];
    GetPlayerHealth(playerid, hp);
    GetPlayerArmour(playerid, ar);
    if(hp < 0.0) hp = 0.0;
    if(hp > 100.0) hp = 100.0;
    if(ar < 0.0) ar = 0.0;
    if(ar > 100.0) ar = 100.0;

    format(str, sizeof str, "HP: %d", floatround(hp));
    PlayerTextDrawSetString(playerid, gInvPHpTxt[playerid], str);
    w = hp * INV_STAT_W / 100.0;
    if(w < 1.0) w = 1.0;
    PlayerTextDrawTextSize(playerid, gInvPHpBar[playerid], w, 8.0);
    PlayerTextDrawShow(playerid, gInvPHpBar[playerid]);

    format(str, sizeof str, "ARM: %d", floatround(ar));
    PlayerTextDrawSetString(playerid, gInvPArTxt[playerid], str);
    w = ar * INV_STAT_W / 100.0;
    if(w < 1.0) w = 1.0;
    PlayerTextDrawTextSize(playerid, gInvPArBar[playerid], w, 8.0);
    PlayerTextDrawShow(playerid, gInvPArBar[playerid]);

    new skin = GetPlayerSkin(playerid);
    if(skin != gInvSkinShown[playerid])
    {
        gInvSkinShown[playerid] = skin;
        if(gInvPSkin[playerid] != INV_PTD_NONE)
        {
            PlayerTextDrawSetPreviewModel(playerid, gInvPSkin[playerid], skin);
            PlayerTextDrawShow(playerid, gInvPSkin[playerid]);
        }
        if(gInvPEq[playerid][INV_EQ_SKIN] != INV_PTD_NONE)
        {
            PlayerTextDrawSetPreviewModel(playerid, gInvPEq[playerid][INV_EQ_SKIN], skin);
            PlayerTextDrawShow(playerid, gInvPEq[playerid][INV_EQ_SKIN]);
        }
    }
    return 1;
}

public Inv_Tick(playerid)
{
    if(!IsPlayerConnected(playerid) || !gInvGuiOpen[playerid])
    {
        if(gInvTimer[playerid]) KillTimer(gInvTimer[playerid]);
        gInvTimer[playerid] = 0;
        return 1;
    }
    Inv_UpdateStats(playerid);
    return 1;
}

// Перемалювати все відповідно до gPlayerInv: скін, слоти одягу, HP/ARM, предмети в сітці
stock Inv_GuiRefresh(playerid)
{
    if(!gInvGuiOpen[playerid]) return 0;
    Inv_GuiDestroyItems(playerid);

    if(gInvSel[playerid] >= 0 && gPlayerInv[playerid][gInvSel[playerid]][0] < 1) gInvSel[playerid] = -1;

    // --- 3D-прев'ю поточного скіна ---
    new skin = GetPlayerSkin(playerid);
    gInvSkinShown[playerid] = skin;
    gInvPSkin[playerid] = Inv_MakePModel(playerid, INV_LX + (INV_SKIN_W - INV_SKINVIEW_W) / 2.0, INV_CHAR_Y + (INV_SKIN_H - INV_SKINVIEW_H) / 2.0,
        INV_SKINVIEW_W, INV_SKINVIEW_H, skin, -5.0, 0.0, -15.0, 0.92);

    // --- слоти одягу: модель надітого аксесуара (СКІН - поточний скін) ---
    for(new e = 0; e < INV_EQ_COUNT; e++)
    {
        new model = 0, acc = -1;
        new Float:ex = INV_EQ_X + float(e % 2) * (INV_EQ_W + INV_EQ_GAP);
        new Float:ey = INV_CHAR_Y + float(e / 2) * (INV_EQ_H + INV_EQ_GAP);
        if(e == INV_EQ_SKIN) model = skin;
        else
        {
            acc = Inv_EqAcc(playerid, e);
            if(acc != -1) model = gInvItemModel[gInvAccItem[acc]];
        }
        if(model == 0) continue;
        if(acc != -1)
        {
            new it = gInvAccItem[acc];
            gInvPEq[playerid][e] = Inv_MakePModel(playerid, ex + 2.0, ey + 10.0, INV_EQ_W - 4.0, INV_EQ_H - 12.0, model, gInvItemRot[it][0], gInvItemRot[it][1], gInvItemRot[it][2], gInvItemRot[it][3]);
        }
        else gInvPEq[playerid][e] = Inv_MakePModel(playerid, ex + 2.0, ey + 10.0, INV_EQ_W - 4.0, INV_EQ_H - 12.0, model, 0.0, 0.0, 0.0, 1.0);
    }

    // --- HP / ARM ---
    gInvPHpTxt[playerid] = Inv_MakePText(playerid, INV_EQ_X, INV_CHAR_Y + 185.0, "HP", 1, 0.24, 1.0, 0xFF5050FF, 1, 1);
    gInvPHpBar[playerid] = Inv_MakePRect(playerid, INV_EQ_X, INV_CHAR_Y + 197.0, INV_STAT_W, 8.0, 0xD02828FF);
    gInvPArTxt[playerid] = Inv_MakePText(playerid, INV_EQ_X, INV_CHAR_Y + 225.0, "ARM", 1, 0.24, 1.0, 0xE0E0E0FF, 1, 1);
    gInvPArBar[playerid] = Inv_MakePRect(playerid, INV_EQ_X, INV_CHAR_Y + 237.0, INV_STAT_W, 8.0, 0xDDDDDDFF);
    Inv_UpdateStats(playerid);

    // --- предмети в сітці 4x6 ---
    for(new s = 0; s < INV_SLOTS; s++)
    {
        new item = gPlayerInv[playerid][s][0], amount = gPlayerInv[playerid][s][1];
        if(item < 1 || amount < 1) continue;

        new Float:cx = Inv_CellX(s % INV_COLS), Float:cy = Inv_CellY(s / INV_COLS);

        gInvPModel[playerid][s] = Inv_MakePModel(playerid, cx + 2.0, cy + 2.0, INV_CELL_W - 4.0, INV_CELL_H - 4.0,
            gInvItemModel[item], gInvItemRot[item][0], gInvItemRot[item][1], gInvItemRot[item][2], gInvItemRot[item][3]);

        // кількість у кутку клітинки (зелена - якщо аксесуар одягнено)
        new qs[12];
        if(item == INV_ITEM_PASSPORT) format(qs, sizeof qs, "ID");
        else if(item == INV_ITEM_LICENSE) format(qs, sizeof qs, "B");
        else format(qs, sizeof qs, "x%d", amount);
        gInvPQty[playerid][s] = Inv_MakePText(playerid, cx + INV_CELL_W - 3.0, cy + INV_CELL_H - 11.0, qs, 1, 0.22, 0.95,
            Inv_IsWorn(playerid, item) ? 0x33FF33FF : 0xFFFFFFFF, 3, 1);
    }

    Inv_GuiUpdateFrames(playerid);
    return 1;
}

// Відкрити інвентар (автоматично вмикає курсор SelectTextDraw(playerid, 0xFFCC00FF))
stock Inv_Show(playerid)
{
    if(!pInfo[playerid][pLogged]) return 0;
    if(!gInvLoaded[playerid])
        return SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Інвентар ще завантажується, спробуйте за секунду.");

    if(!gInvGuiOpen[playerid])
    {
        gInvGuiOpen[playerid] = true;
        gInvSel[playerid] = -1;
        for(new i = 0; i < gInvGuiCount; i++) TextDrawShowForPlayer(playerid, gInvGuiList[i]);
        if(gInvTimer[playerid] == 0) gInvTimer[playerid] = SetTimerEx("Inv_Tick", 1000, true, "d", playerid);
    }
    Inv_GuiRefresh(playerid);
    gInvCursor[playerid] = true;
    SelectTextDraw(playerid, INV_CURSOR_COLOR);
    return 1;
}

// Сховати всі TextDraw інвентарю (курсор не чіпає)
stock Inv_GuiHide(playerid)
{
    if(gInvTimer[playerid])
    {
        KillTimer(gInvTimer[playerid]);
        gInvTimer[playerid] = 0;
    }
    if(!gInvGuiOpen[playerid]) return 0;
    gInvGuiOpen[playerid] = false;
    for(new i = 0; i < gInvGuiCount; i++) TextDrawHideForPlayer(playerid, gInvGuiList[i]);
    for(new s = 0; s < INV_SLOTS; s++) TextDrawHideForPlayer(playerid, gInvCellFrame[s]);
    Inv_GuiDestroyItems(playerid);
    return 1;
}

// Закрити інвентар + вимкнути курсор
stock Inv_GuiClose(playerid)
{
    Inv_GuiHide(playerid);
    Inv_CursorOff(playerid);
    return 1;
}

stock Inv_CursorToggle(playerid)
{
    if(gInvGuiOpen[playerid] || gInvCursor[playerid])
    {
        Inv_GuiClose(playerid);
        SendClientMessage(playerid, INV_CLR_GREY, "[Курсор] Вимкнено.");
    }
    else
    {
        Inv_CursorOn(playerid);
        SendClientMessage(playerid, INV_CLR_INFO, "[Курсор] Увімкнено (ESC - вимкнути).");
    }
    return 1;
}

// ============================================================================
//  ДІАЛОГИ ПРЕДМЕТА
// ============================================================================

// Діалоги й курсор TextDraw одночасно не працюють - перед діалогом ховаємо інвентар
stock Inv_HideForDialog(playerid)
{
    Inv_GuiHide(playerid);
    Inv_CursorOff(playerid);
    return 1;
}

// Повернутись в інвентар і виділити клітинку slot (якщо в ній ще є предмет)
stock Inv_Reopen(playerid, slot)
{
    Inv_Show(playerid);
    if(gInvGuiOpen[playerid] && slot >= 0 && slot < INV_SLOTS && gPlayerInv[playerid][slot][0] >= 1)
    {
        gInvSel[playerid] = slot;
        Inv_GuiUpdateFrames(playerid);
    }
    return 1;
}

stock Inv_ShowItemDialog(playerid, slot)
{
    new item = gPlayerInv[playerid][slot][0];
    if(!Inv_ValidItem(item)) return 0;

    new cap[64], list[320];
    gInvDlgSlot[playerid] = slot;
    format(cap, sizeof cap, "%s (x%d)", gInvItemName[item], gPlayerInv[playerid][slot][1]);
    format(list, sizeof list, "{AAAAAA}Опис: {FFFFFF}%s\n", gInvItemInfo[item]);
    if(Inv_AccIndex(item) != -1) strcat(list, INV_D_WEAR);
    else strcat(list, INV_D_USE);
    strcat(list, "\n");
    strcat(list, INV_D_INFO);
    strcat(list, "\n");
    strcat(list, INV_D_DROP);

    Inv_HideForDialog(playerid);
    return ShowPlayerDialog(playerid, DIALOG_INV_ITEM, DIALOG_STYLE_LIST, cap, list, "Обрати", "Назад");
}

stock Inv_ShowInfoDialog(playerid, slot)
{
    new item = gPlayerInv[playerid][slot][0], str[360];
    gInvDlgSlot[playerid] = slot;
    format(str, sizeof str, "{FFCC00}Назва: {FFFFFF}%s\n{FFCC00}Кількість: {FFFFFF}%d\n{FFCC00}Опис: {FFFFFF}%s",
        gInvItemName[item], gPlayerInv[playerid][slot][1], gInvItemInfo[item]);
    if(Inv_IsWorn(playerid, item)) strcat(str, "\n{33CC33}Зараз одягнено.");
    Inv_HideForDialog(playerid);
    return ShowPlayerDialog(playerid, DIALOG_INV_INFO, DIALOG_STYLE_MSGBOX, "Інформація про предмет", str, "Назад", "");
}

stock Inv_ShowDrop(playerid, slot)
{
    new info[128];
    gInvDlgSlot[playerid] = slot;
    format(info, sizeof info, "{FFFFFF}Скільки штук викинути? (1-%d)", gPlayerInv[playerid][slot][1]);
    Inv_HideForDialog(playerid);
    return ShowPlayerDialog(playerid, DIALOG_INV_DROP, DIALOG_STYLE_INPUT, "Викинути предмет", info, "Викинути", "Назад");
}

stock Inv_Drop(playerid, slot, amount)
{
    new item = gPlayerInv[playerid][slot][0];
    if(!Inv_ValidItem(item) || amount < 1 || amount > gPlayerInv[playerid][slot][1]) return 0;
    new msg[96];
    format(msg, sizeof msg, "[Інвентар] Ви викинули: %s x%d.", gInvItemName[item], amount);
    Inv_RemoveSlot(playerid, slot, amount);
    SendClientMessage(playerid, INV_CLR_INFO, msg);
    return 1;
}

// ============================================================================
//  КЛІКИ ПО ПАНЕЛІ
// ============================================================================

stock Inv_OnCellClick(playerid, slot)
{
    if(gPlayerInv[playerid][slot][0] < 1 || gPlayerInv[playerid][slot][1] < 1)
    {
        gInvSel[playerid] = -1;      // порожня клітинка - зняти виділення
        Inv_GuiUpdateFrames(playerid);
        return 1;
    }
    gInvSel[playerid] = slot;
    Inv_GuiUpdateFrames(playerid);
    new item = gPlayerInv[playerid][slot][0];
    if(Inv_IsDoc(item))
    {
        // документ: одразу показуємо анкету / посвідчення (текст формує gamemode)
        gInvDlgSlot[playerid] = slot;
        Inv_HideForDialog(playerid);
        CallLocalFunction("OnPlayerShowDocument", "dd", playerid, item);
        return 1;
    }
    Inv_ShowItemDialog(playerid, slot);
    return 1;
}

stock Inv_OnEqClick(playerid, eq)
{
    if(eq == INV_EQ_SKIN)
    {
        new msg[64];
        format(msg, sizeof msg, "[Інвентар] Ваш скін: ID %d.", GetPlayerSkin(playerid));
        SendClientMessage(playerid, INV_CLR_INFO, msg);
        return 1;
    }
    if(Inv_EqAcc(playerid, eq) == -1)
    {
        SendClientMessage(playerid, INV_CLR_GREY, "[Інвентар] Слот порожній. Одягніть предмет із сітки інвентарю.");
        return 1;
    }
    if(Inv_Unequip(playerid, eq)) Inv_GuiRefresh(playerid);
    return 1;
}

// ============================================================================
//  ГОТОВІ ФУНКЦІЇ-ОБРОБНИКИ
// ============================================================================
stock Inv_OnGameModeInit()
{
    if(g_SQL != MYSQL_INVALID_HANDLE)
    {
        mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `player_inventory` (`account_id` INT UNSIGNED NOT NULL, `items` VARCHAR(255) NOT NULL DEFAULT '', `worn` VARCHAR(63) NOT NULL DEFAULT '', PRIMARY KEY (`account_id`))");
        // для вже існуючої таблиці; якщо колонка є, MySQL лише запише помилку в лог
        mysql_tquery(g_SQL, "ALTER TABLE `player_inventory` ADD COLUMN `worn` VARCHAR(63) NOT NULL DEFAULT ''");
    }
    Inv_CreateTextDraws();
    Inv_CreateGui();
    return 1;
}

stock Inv_OnPlayerConnect(playerid)
{
    return Inv_Reset(playerid);
}

stock Inv_OnPlayerDisconnect(playerid)
{
    Inv_Save(playerid);
    if(gInvTimer[playerid]) KillTimer(gInvTimer[playerid]);
    Inv_Reset(playerid);
    return 1;
}

stock Inv_OnPlayerSpawn(playerid)
{
    if(!pInfo[playerid][pLogged]) return 0;
    ShowServerHUD(playerid);
    if(gInvGuiOpen[playerid]) Inv_GuiClose(playerid);

    if(!gInvLoaded[playerid] && !gInvLoading[playerid]) Inv_Load(playerid);

    Inv_ApplyWorn(playerid);

    if(!gInvHinted[playerid])
    {
        gInvHinted[playerid] = true;
        SendClientMessage(playerid, INV_CLR_GREY, "[Підказка] Інвентар: /inv або клавіша N / Y.");
    }
    return 1;
}

stock Inv_OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(clickedid == INVALID_TEXT_DRAW)
    {
        // курсор закрито (ESC / Cancel): ховаємо інвентар, якщо він був відкритий
        gInvCursor[playerid] = false;
        if(gInvGuiOpen[playerid]) Inv_GuiHide(playerid);
        return 0;       // не перехоплюємо - решта вашого коду теж бачить закриття курсору
    }
    if(!pInfo[playerid][pLogged]) return 0;

    // --- Графічний інвентар ---
    if(gInvGuiOpen[playerid])
    {
        for(new s = 0; s < INV_SLOTS; s++)
        {
            if(clickedid == gInvCell[s]) return Inv_OnCellClick(playerid, s);
        }
        for(new e = 0; e < INV_EQ_COUNT; e++)
        {
            if(clickedid == gInvEq[e]) return Inv_OnEqClick(playerid, e);
        }
        for(new b = 0; b < INV_B_COUNT; b++)
        {
            if(clickedid != gInvBtn[b]) continue;
            Inv_GuiClose(playerid);
            return 1;
        }
    }
    return 0;
}

// Клавіші N (KEY_NO) і Y (KEY_YES) відкривають / закривають інвентар.
stock Inv_OnPlayerKeyStateChange(playerid, t_KEY:newkeys, t_KEY:oldkeys)
{
    if(!pInfo[playerid][pLogged]) return 0;
    new bool:pressed = false;
    if((_:newkeys & _:KEY_NO) && !(_:oldkeys & _:KEY_NO)) pressed = true;
    if((_:newkeys & _:KEY_YES) && !(_:oldkeys & _:KEY_YES)) pressed = true;
    if(!pressed) return 0;

    new tick = GetTickCount();
    if(tick - gInvKeyTick[playerid] < 400) return 1;
    gInvKeyTick[playerid] = tick;
    if(gInvGuiOpen[playerid]) Inv_GuiClose(playerid);
    else Inv_Show(playerid);
    return 1;
}

stock Inv_OnDialogResponse(playerid, dialogid, response, listitem, const inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_INV_ITEM:
        {
            new slot = gInvDlgSlot[playerid];
            if(slot < 0 || slot >= INV_SLOTS || gPlayerInv[playerid][slot][0] < 1)
            {
                Inv_Show(playerid);
                return 1;
            }
            if(!response)
            {
                Inv_Reopen(playerid, slot);         // "Назад"
                return 1;
            }
            switch(listitem)
            {
                case 0: Inv_ShowItemDialog(playerid, slot);     // рядок з описом - просто показати знову
                case 1:
                {
                    Inv_UseItem(playerid, slot);
                    Inv_Reopen(playerid, slot);
                }
                case 2: Inv_ShowInfoDialog(playerid, slot);
                case 3:
                {
                    if(gPlayerInv[playerid][slot][1] > 1) Inv_ShowDrop(playerid, slot);
                    else
                    {
                        Inv_Drop(playerid, slot, 1);
                        Inv_Reopen(playerid, slot);
                    }
                }
            }
            return 1;
        }
        case DIALOG_INV_INFO:
        {
            Inv_Reopen(playerid, gInvDlgSlot[playerid]);
            return 1;
        }
        case DIALOG_INV_DROP:
        {
            new slot = gInvDlgSlot[playerid];
            if(slot < 0 || slot >= INV_SLOTS || gPlayerInv[playerid][slot][0] < 1)
            {
                Inv_Show(playerid);
                return 1;
            }
            if(!response)
            {
                Inv_Reopen(playerid, slot);
                return 1;
            }
            new amount = strval(inputtext);
            if(amount < 1 || amount > gPlayerInv[playerid][slot][1])
            {
                SendClientMessage(playerid, INV_CLR_ERR, "[Інвентар] Невірна кількість.");
                Inv_ShowDrop(playerid, slot);
                return 1;
            }
            Inv_Drop(playerid, slot, amount);
            Inv_Reopen(playerid, slot);
            return 1;
        }
    }
    return 0;
}

// ============================================================================
//  КОМАНДИ
// ============================================================================
CMD:inv(playerid, params[])
{
    Inv_Show(playerid);
    return 1;
}

// /cur - вмикає / вимикає курсор SelectTextDraw(playerid, 0xFFCC00FF)
CMD:cur(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    return Inv_CursorToggle(playerid);
}

CMD:cursor(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    return Inv_CursorToggle(playerid);
}

// Тест кирилиці для RCON-адміна: шрифти 0..3, кожен двома рядками (через FixTextDrawRus / сирий текст).
public Inv_TestEnd(playerid)
{
    if(!IsPlayerConnected(playerid)) return 1;
    for(new t = 0; t < 8; t++)
    {
        if(gInvTest[playerid][t] != INV_PTD_NONE)
        {
            PlayerTextDrawDestroy(playerid, gInvTest[playerid][t]);
            gInvTest[playerid][t] = INV_PTD_NONE;
        }
    }
    return 1;
}

CMD:tdtest(playerid, params[])
{
    if(!IsPlayerAdmin(playerid)) return 0;
    Inv_TestEnd(playerid);
    for(new f = 0; f < 4; f++)
    {
        new Float:y = 90.0 + float(f) * 44.0;
        gInvTest[playerid][f * 2] = Inv_MakePText(playerid, 20.0, y, "ІНВЕНТАР ДОПОМОГА НАЛАШТУВАННЯ БИЗНЕС", f, 0.3, 1.3, 0xFFFFFFFF, 1, 1);

        new PlayerText:raw = CreatePlayerTextDraw(playerid, 20.0, y + 20.0, "ІНВЕНТАР ДОПОМОГА НАЛАШТУВАННЯ БИЗНЕС");
        PlayerTextDrawFont(playerid, raw, f);
        PlayerTextDrawLetterSize(playerid, raw, 0.3, 1.3);
        PlayerTextDrawColor(playerid, raw, 0xAAAAAAFF);
        PlayerTextDrawSetProportional(playerid, raw, true);
        PlayerTextDrawSetOutline(playerid, raw, 1);
        PlayerTextDrawShow(playerid, raw);
        gInvTest[playerid][f * 2 + 1] = raw;
    }
    SendClientMessage(playerid, INV_CLR_INFO, "[TD-тест] Шрифти 0-3 зверху вниз: білий рядок - через FixTextDrawRus, сірий - без нього. Зникне за 12 с.");
    SetTimerEx("Inv_TestEnd", 12000, false, "d", playerid);
    return 1;
}

new pSpawnChoice[MAX_PLAYERS]; // 0 - вокзал/стандарт, 1 - дім, 2 - Адмін-зона, -1 - чекає вибору
new Float:gAZLift = AZ_LIFT_DEFAULT;
new gAZObj[64];
new gAZObjCount;
new Text3D:gAZLabel = Text3D:INVALID_3DTEXT_ID;
new bool:gAZFreeze[MAX_PLAYERS]; // true - гравець тимчасово заморожений після входу в Адмін-зону
new bool:gDied[MAX_PLAYERS];   // true - гравець загинув і має з'явитися в лікарні

#define REPORT_TEXT_LEN 256
#define REPORT_LIST_LEN 4096

enum E_REPORT
{
    bool:rActive,
    rText[REPORT_TEXT_LEN],
    rTime
}
new gReports[MAX_PLAYERS][E_REPORT];
new gReportList[MAX_PLAYERS][MAX_PLAYERS];
new gReportCount[MAX_PLAYERS];
new gReportTarget[MAX_PLAYERS];
new bool:gAdminSpectating[MAX_PLAYERS];
new gSpectateTarget[MAX_PLAYERS];
new Float:gSpectatePos[MAX_PLAYERS][4];
new gSpectateInterior[MAX_PLAYERS];
new gSpectateVW[MAX_PLAYERS];
new pBeforeReconSkin[MAX_PLAYERS];
new bool:gReconReturn[MAX_PLAYERS];


// Адмін-ранги 0..9
new const g_AdminRank[MAX_ADMIN_LEVEL + 1][] =
{
    "Немає",
    "Молодший модератор",
    "Модератор",
    "Старший Модератор",
    "Адміністратор",
    "Куратор",
    "Заступник Головного Адміністратора",
    "Головний Адміністратор",
    "Керівник проекту",
    "Власник"
};
new g_AdminVeh[MAX_PLAYERS];

// Оренда скутерів на вокзалі (динамічні скутери)
new g_PickStScooter;
new g_StScooter[MAX_PLAYERS];
new g_StScTimer[MAX_PLAYERS];
new g_StScTick[MAX_PLAYERS];
new bool:g_StScPend[MAX_PLAYERS];
new g_LastVeh[MAX_PLAYERS];

// Водій автобуса
new g_PickBusWear;
#define pBusVehicle g_BusVeh
new g_BusSlotVeh[BUS_SLOTS];
new const Float:g_BusSlotPos[BUS_SLOTS][4] =
{
    {1280.0, -1797.6, 13.5, 90.0},
    {1280.0, -1802.6, 13.5, 90.0},
    {1280.0, -1807.6, 13.5, 90.0},
    {1280.0, -1812.6, 13.5, 90.0}
};
new bool:g_BusSuit[MAX_PLAYERS];
new g_BusVeh[MAX_PLAYERS];
new g_BusRoute[MAX_PLAYERS];        // 0 - немає, 1 або 2
new g_BusPoint[MAX_PLAYERS];
new g_BusCount[MAX_PLAYERS];
new g_BusStopTimer[MAX_PLAYERS];
new g_BusLeaveTimer[MAX_PLAYERS];
new g_BusTick[MAX_PLAYERS];
new bool:g_BusPend[MAX_PLAYERS];
new pBusLap[MAX_PLAYERS];

// Маршрути автобуса: x, y, z (орієнтовні координати - підправте під свою мапу), тип точки: 0 - мітка руху, 1 - зупинка
new const Float:g_BusR1[BUS_R1_COUNT][3] =
{
    {1214.50, -1847.56, 13.16}, {1275.75, -1855.15, 13.16}, {1319.16, -1855.41, 13.16},
    {1387.49, -1873.87, 13.16}, {1444.45, -1874.56, 13.16}, {1499.26, -1875.24, 13.16},
    {1569.62, -1874.89, 13.16}, {1651.00, -1874.85, 13.16}, {1692.40, -1821.33, 13.16},
    {1747.99, -1823.42, 13.15}, {1806.03, -1835.08, 13.16}, {1818.39, -1877.65, 13.17},
    {1781.84, -1889.16, 13.16}, {1777.03, -1918.37, 13.16}, {1790.00, -1931.48, 13.16},
    {1803.31, -1915.68, 13.17}, {1815.94, -1890.42, 13.18}, {1824.27, -1833.58, 13.19},
    {1757.34, -1819.30, 13.16}, {1705.94, -1810.79, 13.14}, {1686.33, -1846.83, 13.16},
    {1581.16, -1870.59, 13.16}, {1501.85, -1870.26, 13.16}, {1446.64, -1869.69, 13.16},
    {1354.13, -1860.46, 13.16}, {1288.00, -1850.68, 13.16}, {1271.32, -1835.06, 13.16}
};
// 1 - зупинка (індекси 5, 14, 20, 26)
new const g_BusR1T[BUS_R1_COUNT] =
{
    0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1
};

new const Float:g_BusR2[BUS_R2_COUNT][3] =
{
    {1170.0, -1215.0, 17.5},
    {1285.0, -935.0, 34.5},
    {1010.0, -760.0, 50.0},
    {680.0, -520.0, 16.0},
    {245.0, -130.0, 2.0},
    {-180.0, 1040.0, 19.5},
    {-700.0, 1000.0, 12.0},
    {-1350.0, 650.0, 12.0},
    {-1750.0, 400.0, 7.0},
    {-1957.0, 280.0, 35.1}
};
new const g_BusR2T[BUS_R2_COUNT] = {0, 0, 1, 0, 1, 0, 0, 1, 0, 1};

// Пікапи квестів
new g_PickMayor, g_PickJob, g_PickNPC;
new g_PickMayorEnter, g_PickMayorExit;
new g_PickSchoolEnter, g_PickSchoolExit, g_PickTheory;
new g_LearnCar[LEARN_CAR_COUNT];
new gSchoolGate;
new gSchoolGateTimer;
new g_DriveStage[MAX_PLAYERS];
new g_DriveVehicle[MAX_PLAYERS];
new bool:g_QuestTour[MAX_PLAYERS];
new g_TheoryStage[MAX_PLAYERS];
new bool:g_AuthScene[MAX_PLAYERS];
new g_PickTramEnter, g_PickTramExit, g_PickTramWear;
new bool:g_TramSuit[MAX_PLAYERS];
new g_TramVeh[MAX_PLAYERS];
new g_TramNext[MAX_PLAYERS];
new g_TheoryErr[MAX_PLAYERS];
// Маршрут практики: 25 точок (останній - фініш із чорно-червоною сіткою)
new const Float:g_DriveCP[25][3] =
{
    {-2047.53, -81.82, 34.91},
    {-2007.46, -72.99, 34.91},
    {-2004.68, 24.94, 32.55},
    {-2003.90, 104.12, 27.28},
    {-2102.83, 113.07, 34.91},
    {-2153.59, 113.47, 34.91},
    {-2169.67, -67.79, 34.91},
    {-2266.90, -66.98, 34.91},
    {-2369.97, -67.63, 35.02},
    {-2273.16, -192.82, 34.91},
    {-2249.66, -85.31, 34.91},
    {-2249.17, 306.74, 34.90},
    {-2363.32, 491.73, 30.29},
    {-2491.46, 442.28, 27.72},
    {-2458.03, 411.35, 34.49},
    {-2493.23, 337.56, 32.99},
    {-2487.78, 339.05, 33.46},
    {-2366.91, 378.27, 34.70},
    {-2318.15, 408.87, 34.75},
    {-2255.17, 334.55, 34.41},
    {-2255.64, 163.31, 34.91},
    {-2260.03, -55.23, 34.91},
    {-2181.17, -73.43, 34.91},
    {-2056.03, -73.10, 34.91},
    {-2046.96, -80.20, 34.91}
};
// Навчальні авто на парковці автошколи (Сан-Фієрро), носом на виїзд
new const Float:g_LearnPos[LEARN_CAR_COUNT][4] =
{
    {-2063.86, -83.90, 34.90, 0.0},
    {-2067.78, -83.80, 34.90, 0.0},
    {-2072.22, -83.59, 34.90, 0.0},
    {-2076.85, -83.76, 34.92, 0.0}
};
new const g_LearnModel[LEARN_CAR_COUNT] = {426, 426, 426, 426};

// Пікапи фракційних будівель (індекс = ID фракції 1..4)
new g_PickEnter[FRAC_BUILDINGS + 1], g_PickExit[FRAC_BUILDINGS + 1], g_PickWear[FRAC_BUILDINGS + 1];
new g_PickStock[FRAC_BUILDINGS + 1];
new g_PickZsuEnter, g_PickZsuExit, g_PickZsuLocker, g_PickZsuStock, g_PickZsuMats;
new gZsuAmmo = 5000, gZsuMats = 5000, gZsuMeds = 5000;
new g_ZsuVeh[ZSU_TRUCKS], g_ZsuAmmo[ZSU_TRUCKS], g_ZsuMat[ZSU_TRUCKS], g_ZsuMed[ZSU_TRUCKS];
new Text3D:g_ZsuLabel[ZSU_TRUCKS];
new bool:gZsuLoading[MAX_PLAYERS], bool:gZsuCarry[MAX_PLAYERS], gZsuWarnTick[MAX_PLAYERS];
new const Float:g_ZsuVehPos[ZSU_TRUCKS][4] =      // x, y, z, кут
{
    {2564.11, -2413.34, 14.07, 315.0},
    {2559.52, -2410.47, 14.07, 315.0},
    {2555.05, -2406.09, 14.07, 315.0},
    {2551.32, -2401.93, 14.07, 315.0}
};
new const Float:g_ZsuRack[ZSU_RACKS][3] =
{
    {2782.08, -2427.57, 13.64}, {2781.62, -2423.96, 13.64}, {2782.24, -2412.05, 13.64}, {2782.15, -2410.33, 13.64},
    {2782.05, -2408.53, 13.64}, {2790.29, -2412.52, 13.64}, {2790.19, -2410.98, 13.64}, {2790.13, -2409.41, 13.64},
    {2790.27, -2408.20, 13.64}, {2790.43, -2423.07, 13.64}, {2790.43, -2424.87, 13.64}, {2790.28, -2426.16, 13.64},
    {2790.18, -2427.59, 13.64}, {2796.02, -2412.39, 13.63}, {2796.06, -2410.99, 13.63}, {2795.98, -2409.50, 13.63},
    {2795.90, -2407.88, 13.63}
};
// пропозиції продажу будинку між гравцями
new g_HouseDlg[MAX_PLAYERS];
new g_OfferSeller[MAX_PLAYERS], g_OfferSession[MAX_PLAYERS], g_OfferHouse[MAX_PLAYERS], g_OfferPrice[MAX_PLAYERS], g_OfferTime[MAX_PLAYERS];
forward OnZsuStockLoad();
forward ZsuCargoTick();
forward OnHousesSchema();
forward OnHousesLoad();
new const g_ZsuRank[MAX_RANK + 1][] =
{
    "-", "Солдат", "Старший солдат", "Молодший сержант", "Сержант", "Старший сержант",
    "Лейтенант", "Капітан", "Майор", "Полковник", "Генерал ЗСУ"
};
new bool:pFracDuty[MAX_PLAYERS];

// ===================== НОВІ РОБОТИ =====================
#define JOB_MECH            1
#define JOB_LUMB            2
#define JOB_COUR            3
#define JOB_POST            4
#define JOB_FACT            5
#define JOB_COUNT           5
#define JOB_OBJ_SLOT        MINE_ORE_SLOT
#define JOB_WORK_TIME       4000

#define POS_MECH_WEAR       219.54, -227.56, 1.77
#define POS_MECH_RENT       209.57, -243.30, 1.57
#define POS_LUMB_WEAR       1091.97, -347.53, 73.97
#define POS_LUMB_RENT       1047.09, -304.19, 73.99
#define POS_LUMB_DROP       1059.85, -345.45, 73.99
#define POS_COUR_WEAR       670.77, -1576.93, 14.30
#define POS_COUR_RENT       686.13, -1568.01, 14.24
#define POS_POST_WEAR       1971.06, -1284.12, 28.48
#define POS_POST_RENT       2010.96, -1281.92, 23.97
#define POS_POST_LOAD       2000.19, -1282.28, 23.97
#define POS_FAC_DOOR        -49.80, -269.36, 6.63
#define POS_FAC_IN          1302.51, -1.78, 1001.02
#define POS_FAC_OUT         1302.51, -3.50, 1001.02
#define POS_FAC_WEAR        1295.0, 2.0, 1001.02
#define POS_FAC_MACH        1270.32, -3.77, 1001.02
#define POS_FAC_STOCK       1284.05, -52.31, 1002.50
#define FAC_INT             18
#define FAC_VW              70

new const Float:gMechanicPoints[12][3] =
{
    {-525.0, -502.0, 25.5},    // Траса біля лісопилки
    {-1045.0, -1185.0, 129.2}, // Лісова дорога Mount Chiliad
    {-2105.0, -2455.0, 30.6},  // Село Angel Pine
    {-1540.0, -2735.0, 48.5},  // Лісовий міст Whetstone
    {-380.0, -1425.0, 25.7},   // Ферма в лісі Leafy Hollow
    {655.0, -545.0, 16.3},     // Село Dillimore
    {1365.0, 255.0, 19.5},     // Село Montgomery
    {2285.0, -50.0, 26.5},     // Село Palomino Creek
    {-85.0, -1175.0, 2.2},     // Траса Flint Intersection
    {-1845.0, 115.0, 15.1},    // Околиця Сан-Фієрро
    {-2425.0, -610.0, 132.5},  // Пагорби Missionary Hill
    {1125.0, -2035.0, 69.8}    // Оглядовий майданчик Verdant Bluffs
};
new const gBrokenModels[] = {401, 410, 436, 458, 475, 517, 529, 549};

new const Float:gLumberPoints[10][3] =
{
    {1045.87, -263.98, 72.99},
    {1051.58, -273.55, 73.82},
    {1040.48, -274.98, 73.62},
    {1076.42, -258.54, 75.03},
    {1076.59, -244.86, 75.08},
    {1087.94, -250.77, 75.00},
    {1094.81, -264.26, 74.80},
    {1103.66, -259.12, 73.84},
    {1109.60, -245.61, 72.85},
    {1097.59, -238.07, 73.71}
};
new const Float:gLumberDrop[3] = {POS_LUMB_DROP};

new const Float:gCourierPoints[5][3] =
{
    {1847.40, -1871.58, 13.57},
    {1832.44, -1842.42, 13.57},
    {1837.51, -1445.20, 13.56},
    {1929.24, -1776.36, 13.54},
    {681.70, -473.86, 16.53}
};
new const Float:gPostPoints[1][3]     = {{2000.19, -1282.28, 23.97}}; // ВСТАВИТИ ТОЧНІ КООРДИНАТИ
new const Float:gPostLoad[3]          = {POS_POST_LOAD};

new const Float:gJobWear[JOB_COUNT][3] = {{POS_MECH_WEAR}, {POS_LUMB_WEAR}, {POS_COUR_WEAR}, {POS_POST_WEAR}, {POS_FAC_WEAR}};
new const Float:gJobRent[JOB_COUNT][3] = {{POS_MECH_RENT}, {POS_LUMB_RENT}, {POS_COUR_RENT}, {POS_POST_RENT}, {0.0, 0.0, 0.0}};
new const gJobSkin[JOB_COUNT]  = {50, 132, 155, 255, 27};
new const gJobPrice[JOB_COUNT] = {300, 100, 50, 200, 0};
new const gJobPay[JOB_COUNT]   = {450, 170, 250, 300, 160};
new const gJobModel[JOB_COUNT] = {525, 0, 509, 482, 0};
new const gJobName[JOB_COUNT][]     = {"Автослюсар", "Лісопилка", "Кур'єр", "Пошта", "Завод"};
new const gJobRentName[JOB_COUNT][] = {"Оренда евакуатора", "Оренда сокири", "Оренда велосипеда", "Оренда фургона", ""};

new gJob[MAX_PLAYERS];          // 0 - не на зміні, інакше JOB_*
new gJobStage[MAX_PLAYERS];     // 0 - чекає, 1 - їде до точки, 2 - працює, 3 - несе, 4 - пошта: на склад
new gJobIdx[MAX_PLAYERS];
new gJobVeh[MAX_PLAYERS];
new gJobTimer[MAX_PLAYERS];
new gJobTick[MAX_PLAYERS];
new gJobPend[MAX_PLAYERS];
new bool:gJobRented[MAX_PLAYERS];
new gJobPick[JOB_COUNT], gJobPickRent[JOB_COUNT];
new gPickPostLoad, gPickFacDoor, gPickFacOut, gPickFacMach, gPickFacStock;
new gJobCar[MAX_PLAYERS];            // зламане авто автослюсаря
new gMechOfferer[MAX_PLAYERS];       // id автослюсаря + 1
new gMechOfferPrice[MAX_PLAYERS];
forward OnJobDone(playerid, session);

// Скутери
new g_Scooter[SCOOTER_COUNT];
new g_ScooterRenter[SCOOTER_COUNT];
new g_ScooterTimer[SCOOTER_COUNT];

// Фракції (ID 0..4)
new const g_FractionName[][] = {"Немає", "Обласна поліція", "СБУ", "НАБУ", "ДПСУ", "ЗСУ"};

// Будівлі фракцій: 1 - Обласна поліція, 2 - СБУ, 3 - НАБУ, 4 - ДПСУ (окремий VW для кожної)
new const Float:g_FracEnter[FRAC_BUILDINGS + 1][3] = {{0.0, 0.0, 0.0}, {POS_NPU}, {POS_SBU}, {POS_NABU}, {POS_DPSU}};
new const g_FracInt[FRAC_BUILDINGS + 1] = {0, 6, 3, 3, 3};
new const g_FracVW[MAX_FRACTION + 1]    = {0, 11, 12, 13, 14, 15};   // 5 = ЗСУ (ZSU_VW)
// точка появи всередині
new const Float:g_FracIn[FRAC_BUILDINGS + 1][3] =
{
    {0.0, 0.0, 0.0}, {246.78, 63.90, 1003.64}, {384.80, 173.80, 1008.38}, {384.80, 173.80, 1008.38}, {384.80, 173.80, 1008.38}
};
// пікап виходу
new const Float:g_FracOut[FRAC_BUILDINGS + 1][3] =
{
    {0.0, 0.0, 0.0}, {246.78, 62.30, 1003.64}, {389.80, 173.80, 1008.38}, {389.80, 173.80, 1008.38}, {389.80, 173.80, 1008.38}
};
// роздягальня (видача форми)
new const Float:g_FracWear[FRAC_BUILDINGS + 1][3] =
{
    {0.0, 0.0, 0.0}, {255.0, 77.0, 1003.64}, {362.0, 173.80, 1008.38}, {362.0, 173.80, 1008.38}, {362.0, 173.80, 1008.38}
};

// Рангова форма: поліція 9 - 283, 10 - 288; СБУ/НАБУ 8-9 - 165, 10 - 295
stock GetFracRankSkin(f, rank)
{
    switch(f)
    {
        case 1: // Обласна поліція
        {
            if(rank <= 4) return 280;
            if(rank <= 8) return 281;
            return (rank >= 10) ? 288 : 283;
        }
        case 2, 3: // СБУ, НАБУ
        {
            if(rank <= 7) return 286;
            return (rank >= 10) ? 295 : 165;
        }
        default: // ДПСУ (4), ЗСУ (5)
        {
            if(rank <= 4) return 287;
            if(rank <= 8) return 73;
            return 61;
        }
    }
    return 287;
}

// GPS-точки (порядок = порядок у діалозі /gps)
new const Float:g_GPS[][3] =
{
    {POS_STATION},
    {POS_MAYOR},
    {POS_SCHOOL},
    {POS_JOB},
    {POS_NPU},
    {POS_SBU},
    {POS_NABU},
    {POS_DPSU},
    {POS_TRUCK},
    {POS_BUS_WEAR},
    {POS_MINE_WEAR},
    {POS_MARKET},
    {670.77, -1576.93, 14.30},     // 12 Кур'єр
    {1091.97, -347.53, 73.97},     // 13 Лісопилка
    {-49.80, -269.36, 6.63},       // 14 Завод
    {219.54, -227.56, 1.77},       // 15 Автослюсар
    {1971.06, -1284.12, 28.48},    // 16 Пошта
    {POS_TRAM_ENTER},              // 17 Водій трамваю (депо)
    {POS_ZSU_WEAR}                 // 18 ЗСУ
};

new const g_GPSName[][] =
{
    "Вокзал Харків",
    "Мерія (паспорт)",
    "Автошкола (права)",
    "Робота вантажника",
    "Обласна поліція",
    "База СБУ",
    "База НАБУ",
    "База ДПСУ",
    "Водій фури (Далекобійник)",
    "Водій автобуса",
    "Шахтар (Кар'єр)",
    "Центральний ринок",
    "Кур'єр",
    "Лісопилка",
    "Завод",
    "Автослюсар",
    "Пошта",
    "Водій трамваю (депо)",
    "Збройні Сили України"
};

// Початкова квестова лінія: навчання, паспорт, автошкола
new const g_QuestTitle[][] =
{
    "Етап 1 з 6: Навчання на сервері",
    "Етап 2 з 6: Отримання паспорта",
    "Етап 3 з 6: Автошкола",
    "Етап 4 з 6: Вантажник",
    "Етап 5 з 6: Шахтар",
    "Етап 6 з 6: Далекобійник"
};

new const g_QuestDesc[][] =
{
    "Пройдіть екскурсію містом та дізнайтеся про сервер.",
    "Оформіть паспорт у будівлі Мерії.",
    "Складіть теоретичний і практичний іспит в автошколі.",
    "Перенесіть 20 мішків на складі, потім поверніться до квестового персонажа.",
    "Добудьте 50 руди в кар'єрі, потім поверніться до квестового персонажа.",
    "Розвезіть 5 вантажів на фурі, потім поверніться до квестового персонажа."
};

new const g_QuestMoney[] = {200, 400, 600, 0, 0, 30000};
new const g_QuestExp[]   = {2, 2, 2, 5, 5, 5};
new const g_QNeed[]      = {0, 0, 0, 20, 50, 5};
new const g_QuestGPS[]   = {0, 1, 2};

// ============================================================================
//  ШАХТАР: ДАНІ
// ============================================================================
new const Float:g_MinePos[MINE_POINTS][3] =
{
    {617.24, 844.69, -42.99},
    {626.48, 872.88, -42.96},
    {613.94, 872.71, -42.96},
    {632.90, 879.82, -42.96},
    {635.19, 878.44, -42.96}
};
new g_PickMine;
new g_MineStage[MAX_PLAYERS];   // 0 - не працює, 1 - йде до руди, 2 - копає, 3 - несе руду
new g_MineIdx[MAX_PLAYERS];
new g_MineTimer[MAX_PLAYERS];

// ============================================================================
//  БІЗНЕСИ ЦР: ДАНІ
// ============================================================================
enum E_BIZ
{
    bID,
    bName[48],
    bOwner[MAX_PLAYER_NAME + 1],
    bPrice,
    bBank,
    bDoorPick,
    bExitPick,
    bCashPick,
    Text3D:bLabel
}
new gBiz[BIZ_COUNT][E_BIZ];
new bool:gBizLoaded;

// ID у таблиці businesses: BIZ_DB_FIRST + індекс (11..70). Старі записи 11-20 зберігаються разом з власниками.
// тип магазину: 0 аксесуари, 1 одяг, 2 продукти/їжа, 3 аптека, 4 ювелірна, 5 сувеніри
new const g_BizShop[BIZ_COUNT] =
{
    0, 1, 2, 3, 4, 5, 2, 3, 1, 0,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 0, 0, 0, 0, 0, 4,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2
};
new const g_BizName[BIZ_COUNT][] =
{
    "Магазин аксесуарів",
    "Магазин одягу",
    "Продукти 24/7",
    "Аптека",
    "Ювелірна крамниця",
    "Сувенірна крамниця",
    "Продукти 24/7 №2",
    "Аптека №2",
    "Магазин одягу №2",
    "Магазин аксесуарів №2",
    "Продукти 24/7 - Робой Фуд",
    "Продукти 24/7 - Юніті",
    "Продукти 24/7 - Малголланд №1",
    "Продукти 24/7 - Малголланд №2",
    "Продукти 24/7 - Олд-Вентурас-Стрип",
    "Продукти 24/7 - Лас-Вентурас №1",
    "Продукти 24/7 - Лас-Вентурас №2",
    "Продукти 24/7 - Лас-Вентурас №3",
    "Продукти 24/7 - Лас-Вентурас №4",
    "Продукти 24/7 - Лас-Вентурас №5",
    "Продукти 24/7 - Лас-Вентурас №6",
    "Продукти 24/7 - Форт-Карсон",
    "Продукти 24/7 - Вітстоун",
    "Одяг Zip - Даунтаун ЛС",
    "Одяг Zip - Даунтаун СФ",
    "Одяг Zip - Лас-Вентурас Стрип",
    "Одяг Zip - Лас-Вентурас Редсендс",
    "Одяг Binco - Гантон",
    "Одяг Binco - Джуніпер-Гілл",
    "Одяг Binco - ЛВ Летовище",
    "Одяг Binco - ЛВ Редсендс",
    "Одяг Victim - Родео",
    "Одяг Victim - Даунтаун СФ",
    "Одяг Victim - Лас-Вентурас",
    "Аксесуари Pro-Laps - Родео",
    "Аксесуари Pro-Laps - Лас-Вентурас",
    "Аксесуари Sub Urban - Джефферсон",
    "Аксесуари Sub Urban - Гашбері",
    "Аксесуари Sub Urban - Лас-Вентурас",
    "Ювелірна Didier Sachs - Родео",
    "Burger Shot - Марина",
    "Burger Shot - Малголланд",
    "Burger Shot - Гарсія",
    "Burger Shot - Даунтаун СФ",
    "Burger Shot - Джуніпер-Холлоу",
    "Burger Shot - Олд-Вентурас-Стрип",
    "Burger Shot - Лас-Вентурас",
    "Cluckin' Bell - Віллофілд",
    "Cluckin' Bell - Маркет",
    "Cluckin' Bell - Даунтаун СФ",
    "Cluckin' Bell - Олд-Вентурас-Стрип",
    "Cluckin' Bell - Форт-Карсон",
    "Well Stacked Pizza - Айдлвуд",
    "Well Stacked Pizza - Сан-Фієрро",
    "Well Stacked Pizza - Лас-Вентурас",
    "Well Stacked Pizza - Монтгомері",
    "Well Stacked Pizza - Паломіно-Крік",
    "Well Stacked Pizza - Блуберрі",
    "Закусочна - Тьєрра-Робада",
    "Закусочна - Діліморе (стоянка)"
};
// двері (зовні): координати входів із ігрових файлів GTA SA (enex), Z = рівень землі + 1.0
new const Float:g_BizDoor[BIZ_COUNT][3] =
{
    {1154.73, -1440.15, 15.79},
    {1154.73, -1457.92, 15.79},
    {1158.49, -1473.53, 15.79},
    {1157.51, -1506.82, 15.79},
    {1144.19, -1521.24, 15.79},
    {1112.27, -1521.09, 15.79},
    {1099.52, -1507.11, 15.79},
    {1098.57, -1473.59, 15.79},
    {1102.41, -1458.08, 15.79},
    {1102.41, -1440.27, 15.79},
    {1352.31, -1758.30, 13.51},
    {1833.54, -1843.38, 13.56},
    {1315.49, -897.84, 39.57},
    {1000.33, -919.92, 42.24},
    {2452.47, 2065.15, 10.85},
    {2247.66, 2396.26, 10.82},
    {2546.71, 1972.28, 10.82},
    {2884.83, 2453.28, 11.06},
    {2194.38, 1991.02, 12.30},
    {2097.76, 2224.20, 11.06},
    {1937.25, 2307.17, 10.82},
    {-181.00, 1034.83, 19.83},
    {-1562.63, -2732.98, 48.74},
    {1456.77, -1138.02, 24.29},
    {-1883.20, 865.47, 35.26},
    {2572.07, 1904.83, 11.02},
    {2090.58, 2224.20, 11.06},
    {2244.47, -1665.36, 15.48},
    {-2375.32, 910.29, 45.46},
    {1657.01, 1733.33, 11.02},
    {2102.69, 2257.49, 11.06},
    {461.16, -1499.98, 31.17},
    {-1694.76, 951.60, 25.27},
    {2802.34, 2430.60, 11.06},
    {499.64, -1360.40, 16.43},
    {2825.74, 2407.44, 11.06},
    {2112.73, -1211.70, 23.96},
    {-2491.98, -29.11, 25.82},
    {2779.12, 2453.54, 11.06},
    {453.87, -1478.07, 30.96},
    {811.98, -1616.02, 13.62},
    {1199.13, -918.07, 43.32},
    {-2336.95, -166.65, 35.36},
    {-1912.27, 828.02, 35.56},
    {-2356.48, 1008.01, 50.90},
    {2366.74, 2071.02, 10.82},
    {1872.24, 2072.07, 10.82},
    {2397.83, -1898.65, 13.71},
    {928.52, -1352.77, 13.43},
    {-1815.84, 618.68, 35.30},
    {2393.18, 2041.66, 10.85},
    {172.73, 1176.68, 14.77},
    {2105.32, -1806.49, 13.69},
    {-1808.69, 945.86, 24.86},
    {2351.89, 2532.19, 10.82},
    {1367.27, 248.39, 19.62},
    {2333.43, 75.05, 26.73},
    {203.33, -202.53, 1.60},
    {-1941.72, 2379.54, 49.70},
    {681.58, -473.42, 16.59}
};

// інтер'єри (3 перевірені набори): заповнюються автоматично за типом магазину
new const g_KitInt[3] = {14, 15, 17};
new const Float:g_KitIn[3][3] =
{
    {204.33, -168.83, 1000.52},
    {207.73, -111.42, 1005.13},
    {-25.88, -185.86, 1003.54}
};
new const Float:g_KitExit[3][3] =
{
    {204.33, -166.50, 1000.52},
    {207.73, -108.50, 1005.13},
    {-25.88, -187.50, 1003.54}
};
new const Float:g_KitCash[3][3] =
{
    {207.00, -159.00, 1000.52},
    {207.00, -101.00, 1005.13},
    {-25.00, -179.00, 1003.54}
};
new g_BizInt[BIZ_COUNT];
new Float:g_BizIn[BIZ_COUNT][3];
new Float:g_BizExit[BIZ_COUNT][3];
new Float:g_BizCash[BIZ_COUNT][3];

stock Biz_InitKits()
{
    new kit;
    for(new b = 0; b < BIZ_COUNT; b++)
    {
        // одяг -> Binco (набір 1); продукти/аптека/сувеніри -> 24/7 (набір 2); решта -> набір 0
        switch(g_BizShop[b])
        {
            case 1: kit = 1;
            case 2, 3, 5: kit = 2;
            default: kit = 0;
        }
        g_BizInt[b] = g_KitInt[kit];
        for(new i = 0; i < 3; i++)
        {
            g_BizIn[b][i] = g_KitIn[kit][i];
            g_BizExit[b][i] = g_KitExit[kit][i];
            g_BizCash[b][i] = g_KitCash[kit][i];
        }
    }
    return 1;
}

enum
{
    GT_ATTACH,
    GT_SKIN,
    GT_HEAL,
    GT_CANISTER,
    GT_REPAIR,
    GT_PHONE,
    GT_RADIO,
    GT_GIFT,
    GT_WEAPON
}
enum E_GOOD
{
    gdShop,
    gdName[40],
    gdPrice,
    gdType,
    gdValue,        // модель / скін / HP / зброя
    gdSlot,
    gdBone,
    Float:gdOff[3],
    Float:gdRot[3],
    Float:gdScale
}
new const g_Goods[][E_GOOD] =
{
    {0, "Чорні окуляри", 5000, GT_ATTACH, 19006, 3, 2, {0.095, 0.035, 0.000}, {90.0, 90.0, 0.0}, 1.00},
    {0, "Кепка поліції (брендова)", 8000, GT_ATTACH, 18636, 4, 2, {0.150, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {0, "Золотий годинник", 12000, GT_ATTACH, 19042, 5, 5, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {0, "Рюкзак туриста", 15000, GT_ATTACH, 3026, 6, 1, {-0.150, -0.120, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {0, "Гітара на спину", 25000, GT_ATTACH, 19317, 6, 1, {0.050, -0.150, 0.000}, {0.0, 45.0, 0.0}, 1.00},
    {1, "Діловий костюм", 15000, GT_SKIN, 187, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {1, "Вуличний стиль", 10000, GT_SKIN, 29, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {1, "Спортивний костюм", 12000, GT_SKIN, 21, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {1, "Жіночий стильний образ", 15000, GT_SKIN, 192, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {1, "Елітний одяг", 30000, GT_SKIN, 294, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {2, "Хліб / Бургер (+30 HP)", 100, GT_HEAL, 30, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {2, "Вода / Кола (+20 HP)", 80, GT_HEAL, 20, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {2, "Аптечка (+100 HP)", 500, GT_HEAL, 100, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {2, "Каністра пального", 800, GT_CANISTER, 1, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {2, "Ремкомплект авто (/repair)", 1200, GT_REPAIR, 1, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {3, "Мала аптечка (+50 HP)", 300, GT_HEAL, 50, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {3, "Велика аптечка (+100 HP)", 600, GT_HEAL, 100, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {3, "Вітаміни (+40 HP)", 400, GT_HEAL, 40, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {3, "Бинт (+25 HP)", 200, GT_HEAL, 25, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {-1, "Смартфон", 3000, GT_PHONE, 1, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {-1, "Рація", 2500, GT_RADIO, 1, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {-1, "Навушники на голову", 7000, GT_ATTACH, 19421, 8, 2, {0.080, 0.000, 0.000}, {90.0, 90.0, 0.0}, 1.00},
    {-1, "Фотоапарат", 4000, GT_WEAPON, 43, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {4, "Срібний годинник", 10000, GT_ATTACH, 19040, 5, 5, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {4, "Золотий ланцюг / хрест", 20000, GT_ATTACH, 19054, 7, 1, {0.220, 0.140, 0.000}, {0.0, 0.0, 0.0}, 0.12},
    {4, "Елітні окуляри", 15000, GT_ATTACH, 19022, 3, 2, {0.095, 0.035, 0.000}, {90.0, 90.0, 0.0}, 1.00},
    {5, "Капелюх шерифа", 9000, GT_ATTACH, 19095, 4, 2, {0.160, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {5, "Маска", 12000, GT_ATTACH, 19036, 9, 2, {0.095, 0.035, 0.000}, {90.0, 90.0, 0.0}, 1.00},
    {5, "Букет квітів", 500, GT_WEAPON, 14, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00},
    {5, "Подарункова коробка", 1000, GT_GIFT, 1, 0, 0, {0.000, 0.000, 0.000}, {0.0, 0.0, 0.0}, 1.00}
};

new g_BizSel[MAX_PLAYERS];          // бізнес, діалог якого відкрито
new bool:g_PickBlock[MAX_PLAYERS];  // щоб діалог не відкривався знову, поки гравець стоїть на пікапі
new Float:g_PickBlockPos[MAX_PLAYERS][3];
new pAcc[MAX_PLAYERS][ACC_SLOTS];   // (індекс товару + 1), 0 - слот порожній
new pPhone[MAX_PLAYERS];
new pRadio[MAX_PLAYERS];
new pCanister[MAX_PLAYERS];
new pRepairKit[MAX_PLAYERS];
new pGift[MAX_PLAYERS];
new bool:pItemsLoaded[MAX_PLAYERS];
new pResidence[MAX_PLAYERS];       // прописка: 0 - не вказана, інакше індекс g_PassResidName + 1

forward OnMineDone(playerid, session);
forward OnBusinessesLoaded();
forward OnItemsLoaded(playerid, session);
forward PickBlockGuard();

// ============================================================================
//  ДАЛЕКОБІЙНИК: ДАНІ
// ============================================================================
new const Float:g_TruckDest[TRUCK_POINTS][3] =
{
    {656.31, -497.40, 16.33},
    {-13.94, -272.45, 5.42},
    {-22.51, -271.82, 5.42},
    {-2196.05, -2434.97, 30.62}
};
new g_PickTruckBase;
new g_TruckCargo[MAX_PLAYERS];      // 0 - продукти, 1 - будматеріали, 2 - паливо
new const g_TruckCargoName[3][] = {"Продукти", "Будівельні матеріали", "Паливо та запчастини"};
new const g_TruckCargoPay[3] = {3500, 4000, 4500};
new bool:g_TruckSuit[MAX_PLAYERS];
new g_TruckVeh[MAX_PLAYERS];
new g_TruckTrailer[MAX_PLAYERS];
new g_TruckStage[MAX_PLAYERS];      // 0 - без рейсу, 1 - їде за причепом, 2 - доставляє
new g_TruckPoint[MAX_PLAYERS];
new g_TruckLeft[MAX_PLAYERS];       // секунди до кінця рейсу
new g_TruckTimer[MAX_PLAYERS];

forward OnTruckTick(playerid, session);
forward OnTruckAttach(playerid, session, trailerid);

forward OnAccountCheck(playerid, session);
forward OnAccountRegistered(playerid, session);
forward DelayedKick(playerid, session);
forward OnScooterExpire(idx);
forward AdminTimer();
forward AdminStatsMinute();
forward OnAdminStatsLoaded(playerid, targetid);
forward DelayedBan(playerid, session, reason[]);
forward OnAZUnfreeze(playerid, session);
forward AZGuard();
forward SchoolExitCheck();
forward CloseSchoolGate();
forward OnStScooterExpire(playerid, session);
forward BusRestoreCheckpoint(playerid);
forward RespawnBusSlot(slot);
forward OnBusStopTick(playerid, session);
forward OnBusLeaveExpire(playerid, session);

// ============================================================================
//  ДОПОМІЖНІ ФУНКЦІЇ
// ============================================================================
stock ResetPlayerData(playerid)
{
    pInfo[playerid][pID] = 0;
    pInfo[playerid][pPass][0] = EOS;
    pInfo[playerid][pSalt][0] = EOS;
    pInfo[playerid][pTempPass][0] = EOS;
    pSkinSelectMode[playerid] = false;
    pSkinIdx[playerid] = 0;
    for(new t = 0; t < 3; t++) pSkinTD[playerid][t] = INVALID_PLAYER_TEXT_DRAW;
    pInfo[playerid][pGender] = GENDER_MALE;
    pInfo[playerid][pAge] = 0;
    pInfo[playerid][pSkin] = SKIN_MALE;
    pInfo[playerid][pMoney] = 0;
    pInfo[playerid][pLevel] = START_LEVEL;
    pInfo[playerid][pExp] = 0;
    pInfo[playerid][pPassport] = 0;
    pInfo[playerid][pLicense] = 0;
    pInfo[playerid][pFraction] = 0;
    pInfo[playerid][pRank] = 1;
    pInfo[playerid][pQuest] = 0;
    pInfo[playerid][pAdmin] = 0;
    pInfo[playerid][pHouse] = NO_HOUSE;
    gZsuLoading[playerid] = false;
    gZsuCarry[playerid] = false;
    gZsuWarnTick[playerid] = 0;
    g_HouseDlg[playerid] = NO_HOUSE;
    g_OfferSeller[playerid] = INVALID_PLAYER_ID;
    pSpawnChoice[playerid] = 0;
    gDied[playerid] = false;
    gAZFreeze[playerid] = false;
    pInfo[playerid][pMuteTime] = 0;
    pInfo[playerid][pJailTime] = 0;
    pInfo[playerid][pAttempts] = 0;
    pInfo[playerid][pPickTick] = 0;
    pInfo[playerid][pPendScooter] = -1;
    pInfo[playerid][pCargo] = 0;
    g_CargoDone[playerid] = 0;
    g_TramSuit[playerid] = false;
    g_TramVeh[playerid] = 0;
    g_TramNext[playerid] = 0;
    g_AuthScene[playerid] = false;
    pInfo[playerid][pWorking] = false;
    pInfo[playerid][pHasAccount] = false;
    pInfo[playerid][pLogged] = false;
    gReportTarget[playerid] = INVALID_PLAYER_ID;
    gReportCount[playerid] = 0;
    gAdminSpectating[playerid] = false;
    gSpectateTarget[playerid] = INVALID_PLAYER_ID;
    gReconReturn[playerid] = false;
    pFracDuty[playerid] = false;
    g_DriveStage[playerid] = 0;
    g_DriveVehicle[playerid] = INVALID_VEHICLE_ID;
    g_QuestTour[playerid] = false;
    pInfo[playerid][pQuestProg] = 0;
    pInfo[playerid][pQuestStarted] = false;
    g_TheoryStage[playerid] = 0;
    g_TheoryErr[playerid] = 0;
    g_StScooter[playerid] = 0;
    g_StScTimer[playerid] = 0;
    g_StScTick[playerid] = 0;
    g_StScPend[playerid] = false;
    g_LastVeh[playerid] = 0;
    pBusLap[playerid] = 0;
    g_BusSuit[playerid] = false;
    g_BusVeh[playerid] = 0;
    g_BusRoute[playerid] = 0;
    g_BusPoint[playerid] = 0;
    g_BusCount[playerid] = 0;
    g_BusStopTimer[playerid] = 0;
    g_BusLeaveTimer[playerid] = 0;
    g_BusTick[playerid] = 0;
    g_BusPend[playerid] = false;
    g_TruckSuit[playerid] = false;
    g_TruckVeh[playerid] = 0;
    g_TruckTrailer[playerid] = 0;
    g_TruckStage[playerid] = 0;
    g_TruckPoint[playerid] = 0;
    g_TruckLeft[playerid] = 0;
    g_TruckTimer[playerid] = 0;
    g_MineStage[playerid] = 0;
    g_MineIdx[playerid] = 0;
    g_MineTimer[playerid] = 0;
    g_BizSel[playerid] = -1;
    g_PickBlock[playerid] = false;
    for(new i = 0; i < ACC_SLOTS; i++) pAcc[playerid][i] = 0;
    pPhone[playerid] = 0;
    pRadio[playerid] = 0;
    pCanister[playerid] = 0;
    pRepairKit[playerid] = 0;
    pGift[playerid] = 0;
    pItemsLoaded[playerid] = false;
    pResidence[playerid] = 0;
    return 1;
}

stock KickDelayed(playerid)
{
    SetTimerEx("DelayedKick", 400, false, "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public DelayedKick(playerid, session)
{
    if(IsPlayerConnected(playerid) && pInfo[playerid][pSession] == session) Kick(playerid);
    return 1;
}

stock GenerateSalt(salt[])
{
    for(new i = 0; i < 16; i++)
    {
        new r = random(62);
        if(r < 10) salt[i] = '0' + r;
        else if(r < 36) salt[i] = 'A' + (r - 10);
        else salt[i] = 'a' + (r - 36);
    }
    salt[16] = EOS;
    return 1;
}

stock GetGenderName(gender, dest[], len)
{
    if(gender == GENDER_FEMALE) format(dest, len, "Жіноча");
    else format(dest, len, "Чоловіча");
    return 1;
}

stock YesNo(value, dest[], len)
{
    if(value) format(dest, len, "Так");
    else format(dest, len, "Ні");
    return 1;
}

stock bool:IsNumericString(const str[])
{
    if(str[0] == EOS) return false;
    for(new i = 0; str[i] != EOS; i++)
    {
        if(str[i] < '0' || str[i] > '9') return false;
    }
    return true;
}

stock SavePlayer(playerid)
{
    if(!pInfo[playerid][pLogged] || pInfo[playerid][pID] <= 0) return 0;

    new query[1024];
    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `accounts` SET `gender` = %d, `age` = %d, `skin` = %d, `money` = %d, `level` = %d, `exp` = %d, `passport` = %d, `license` = %d, `fraction` = %d, `fraction_rank` = %d, `quest` = %d, `quest_started` = %d, `quest_prog` = %d, `admin` = %d, `mute_time` = %d, `jail_time` = %d WHERE `id` = %d LIMIT 1",
        pInfo[playerid][pGender], pInfo[playerid][pAge], pInfo[playerid][pSkin],
        pInfo[playerid][pMoney], pInfo[playerid][pLevel], pInfo[playerid][pExp], pInfo[playerid][pPassport],
        pInfo[playerid][pLicense], pInfo[playerid][pFraction], pInfo[playerid][pRank],
        pInfo[playerid][pQuest], pInfo[playerid][pQuestStarted] ? 1 : 0, pInfo[playerid][pQuestProg], pInfo[playerid][pAdmin], pInfo[playerid][pMuteTime], pInfo[playerid][pJailTime],
        pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock AddMoney(playerid, amount)
{
    pInfo[playerid][pMoney] += amount;
    GivePlayerMoney(playerid, amount);
    return 1;
}

// Червоний чекпоінт на точку з g_GPS
stock SetGPS(playerid, idx)
{
    if(idx < 0 || idx >= sizeof g_GPS) return 0;

    new msg[128];
    DisablePlayerCheckpoint(playerid);
    SetPlayerCheckpoint(playerid, g_GPS[idx][0], g_GPS[idx][1], g_GPS[idx][2], 4.0);

    format(msg, sizeof msg, "[GPS] Маршрут прокладено: {FFFFFF}%s{FFD700}. Червоний чекпоінт позначено на мапі.", g_GPSName[idx]);
    SendClientMessage(playerid, COLOR_YELLOW, msg);
    return 1;
}

// Торговий ларьок із кульками біля оренди скутерів
stock CreateStationDecor()
{
    CreateObject(1340, 1766.49, -1907.20, 13.55, 0.0, 0.0, 0.0);
    for(new k = 0; k < 10; k++)
        CreateObject(19059 + (k % 5), 1764.69 + float(k) * 0.4, -1907.20, 15.20 + float(k % 2) * 0.35, 0.0, 0.0, 0.0);
    return 1;
}

// Новорічна ялинка з кульками та подарунками на площі перед Мерією
stock CreateXmasSquare()
{
    CreateObject(XMAS_TREE_MODEL, XMAS_X, XMAS_Y, XMAS_Z, 0.0, 0.0, 0.0);
    for(new i = 0; i < 30; i++)
    {
        new level = i % 5;
        new Float:r = 2.6 - float(level) * 0.45, Float:a = float(i) * 47.0;
        CreateObject(19059 + ((i / 5 + level) % 5), XMAS_X + r * floatsin(a, degrees), XMAS_Y + r * floatcos(a, degrees),
            XMAS_Z + 1.2 + float(level) * 1.1, 0.0, 0.0, 0.0);
    }
    for(new g = 0; g < 10; g++)
    {
        new Float:a = float(g) * 36.0;
        CreateObject(19054 + (g % 5), XMAS_X + 3.5 * floatsin(a, degrees), XMAS_Y + 3.5 * floatcos(a, degrees),
            XMAS_Z, 0.0, 0.0, a);
    }
    return 1;
}

// Пікап з іконкою i + 3D-напис
stock CreatePoint(const text[], Float:x, Float:y, Float:z)
{
    Create3DTextLabel(text, COLOR_YELLOW, x, y, z + 0.9, 18.0, 0, 0);
    return CreatePickup(1239, 1, x, y, z, 0);
}

// Головне меню /gps
stock ShowGPSMenu(playerid)
{
    ShowPlayerDialog(playerid, DIALOG_GPS, DIALOG_STYLE_LIST, "GPS-навігатор | "SERVER_NAME,
        "[1] Важливі місця\n[2] Роботи для новачків\n[3] Роботи\n[4] Фракції", "Обрати", "Закрити");
    return 1;
}

stock GetCivilSkin(playerid)
{
    return pInfo[playerid][pSkin];
}

stock ShowFracDutyDialog(playerid, f)
{
    if(pInfo[playerid][pFraction] != f)
    {
        new msg[96];
        format(msg, sizeof msg, "[Фракція] Ви не є співробітником: %s.", g_FractionName[f]);
        return SendClientMessage(playerid, COLOR_RED, msg);
    }
    if(pInfo[playerid][pWorking]) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Спершу завершіть зміну вантажника (/quitjob).");
    if(g_BusSuit[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Спершу завершіть зміну водія автобуса (/busend).");

    if(g_MineStage[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Спершу завершіть зміну шахтаря (/quitjob).");
    if(g_TruckSuit[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Спершу завершіть зміну далекобійника (/quitjob).");

    if(gJob[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Спершу завершіть роботу (/quitjob).");

    if(!pFracDuty[playerid])
        ShowPlayerDialog(playerid, DIALOG_FRAC_DUTY, DIALOG_STYLE_MSGBOX, "Роздягальня",
            "{FFFFFF}Бажаєте розпочати робочу зміну та одягнути службову форму?", "Одягнути", "Скасувати");
    else
        ShowPlayerDialog(playerid, DIALOG_FRAC_DUTY, DIALOG_STYLE_MSGBOX, "Роздягальня",
            "{FFFFFF}Бажаєте завершити робочу зміну та зняти службову форму?", "Зняти", "Скасувати");
    return 1;
}

// Застосування вибору з діалогу (без видачі зброї та броні)
stock FractionDuty(playerid, f)
{
    if(pInfo[playerid][pFraction] != f) return 1;
    if(pInfo[playerid][pWorking] || g_BusSuit[playerid] || g_MineStage[playerid] || g_TruckSuit[playerid] || gJob[playerid]) return 1;

    if(pFracDuty[playerid])
    {
        pFracDuty[playerid] = false;
        ResetPlayerWeapons(playerid);
        SetPlayerArmour(playerid, 0.0);
        SetPlayerSkin(playerid, GetCivilSkin(playerid));
        return SendClientMessage(playerid, COLOR_GREEN, "[Фракція] Службу завершено. Форму та спорядження здано.");
    }
    pFracDuty[playerid] = true;
    SetPlayerSkin(playerid, GetFracRankSkin(f, pInfo[playerid][pRank]));
    return SendClientMessage(playerid, COLOR_GREEN, "[Фракція] Службу розпочато. Спорядження можна взяти на складі.");
}

stock ShowFracStock(playerid, f)
{
    if(pInfo[playerid][pFraction] != f)
    {
        new msg[96];
        format(msg, sizeof msg, "[Склад] Ви не є співробітником: %s.", g_FractionName[f]);
        return SendClientMessage(playerid, COLOR_RED, msg);
    }
    if(!pFracDuty[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Склад] Спочатку одягніть службову форму у роздягальні!");

    ShowPlayerDialog(playerid, DIALOG_FRAC_STOCK, DIALOG_STYLE_LIST, "Склад спорядження",
        "Бронежилет (100%)\nГумовий кийок (Дубинка)\nПістолет Desert Eagle (150 набоїв)\nШтурмова гвинтівка M4 (300 набоїв)\nВзяти повний комплект спорядження",
        "Взяти", "Закрити");
    return 1;
}

// Звільнення з фракції (/uninvite, /unleader, /setleader 0)
stock FractionRemove(targetid)
{
    new query[160], vw = GetPlayerVirtualWorld(targetid);

    if(pFracDuty[targetid])
    {
        pFracDuty[targetid] = false;
        ResetPlayerWeapons(targetid);
        SetPlayerArmour(targetid, 0.0);
        SetPlayerSkin(targetid, GetCivilSkin(targetid));
    }
    pInfo[targetid][pFraction] = 0;
    pInfo[targetid][pRank] = 0;

    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `accounts` SET `fraction` = 0, `fraction_rank` = 0 WHERE `id` = %d LIMIT 1", pInfo[targetid][pID]);
    mysql_tquery(g_SQL, query);

    // Якщо стояв усередині будівлі фракції - виводимо на вулицю
    ZsuStopLoad(targetid);
    if(vw == ZSU_VW && GetPlayerInterior(targetid) == ZSU_INT)
    {
        SetPlayerInterior(targetid, 0);
        SetPlayerVirtualWorld(targetid, 0);
        SetPlayerPos(targetid, POS_ZSU_WEAR);
    }
    for(new b = 1; b <= FRAC_BUILDINGS; b++)
    {
        if(vw == g_FracVW[b] && GetPlayerInterior(targetid) == g_FracInt[b])
        {
            SetPlayerInterior(targetid, 0);
            SetPlayerVirtualWorld(targetid, 0);
            SetPlayerPos(targetid, g_FracEnter[b][0], g_FracEnter[b][1], g_FracEnter[b][2]);
            break;
        }
    }
    return 1;
}

// Пікапи будівель фракцій. Повертає 1, якщо пікап належить будівлі фракції
stock FractionPickup(playerid, pickupid)
{
    new f = 0, kind = 0;
    for(new i = 1; i <= FRAC_BUILDINGS; i++)
    {
        if(pickupid == g_PickEnter[i]) { f = i; kind = 1; break; }
        if(pickupid == g_PickExit[i])  { f = i; kind = 2; break; }
        if(pickupid == g_PickWear[i])  { f = i; kind = 3; break; }
        if(pickupid == g_PickStock[i]) { f = i; kind = 4; break; }
    }
    if(!kind) return 0;
    if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - pInfo[playerid][pPickTick] < 1500) return 1;
    pInfo[playerid][pPickTick] = GetTickCount();

    switch(kind)
    {
        case 1:
        {
            SetPlayerInterior(playerid, g_FracInt[f]);
            SetPlayerVirtualWorld(playerid, g_FracVW[f]);
            SetPlayerPos(playerid, g_FracIn[f][0], g_FracIn[f][1], g_FracIn[f][2]);
            SetCameraBehindPlayer(playerid);
        }
        case 2:
        {
            SetPlayerInterior(playerid, 0);
            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerPos(playerid, g_FracEnter[f][0], g_FracEnter[f][1], g_FracEnter[f][2]);
            SetCameraBehindPlayer(playerid);
            pInfo[playerid][pPickTick] = GetTickCount() + 6000;   // щоб не увійти назад одразу
        }
        case 3: ShowFracDutyDialog(playerid, f);
        case 4: ShowFracStock(playerid, f);
    }
    return 1;
}

// Спавн співробітника всередині своєї будівлі
stock FractionSpawn(playerid)
{
    new f = pInfo[playerid][pFraction];
    if(f < 1 || f > MAX_FRACTION) return 0;
    if(f == FRAC_ZSU)
    {
        SetPlayerInterior(playerid, ZSU_INT);
        SetPlayerVirtualWorld(playerid, ZSU_VW);
        SetPlayerPos(playerid, POS_ZSU_IN);
        return 1;
    }

    SetPlayerInterior(playerid, g_FracInt[f]);
    SetPlayerVirtualWorld(playerid, g_FracVW[f]);
    SetPlayerPos(playerid, g_FracIn[f][0], g_FracIn[f][1], g_FracIn[f][2]);
    SetPlayerFacingAngle(playerid, 90.0);
    return 1;
}

// Завершення поточного етапу квесту: нагорода + перехід далі
stock QuestAdd(playerid, st)
{
    // Прогрес рахується тільки після натискання "Почати"
    if(!pInfo[playerid][pQuestStarted] || pInfo[playerid][pQuest] != st || pInfo[playerid][pQuestProg] >= g_QNeed[st]) return 0;
    pInfo[playerid][pQuestProg]++;
    if(pInfo[playerid][pQuestProg] >= g_QNeed[st])
        SendClientMessage(playerid, COLOR_YELLOW, "[Квест] Завдання виконано! Поверніться до квестового персонажа (мітка: /quest).");
    SavePlayer(playerid);
    return 1;
}

stock QuestComplete(playerid)
{
    new st = pInfo[playerid][pQuest], msg[144];
    if(st < 0 || st > 5) return 0;

    AddMoney(playerid, g_QuestMoney[st]);
    pInfo[playerid][pExp] += g_QuestExp[st];
    pInfo[playerid][pQuest] = st + 1;
    pInfo[playerid][pQuestProg] = 0;
    pInfo[playerid][pQuestStarted] = false;

    format(msg, sizeof msg, "[Квест] Етап %d з 6 виконано! Нагорода: {FFFFFF}%d грн{33CC33} та {FFFFFF}%d досвіду{33CC33}.",
        st + 1, g_QuestMoney[st], g_QuestExp[st]);
    SendClientMessage(playerid, COLOR_GREEN, msg);

    if(st == 5)
    {
        SendClientMessage(playerid, COLOR_GREEN, "[Квест] Вітаємо! Ви виконали всі початкові місії на "SERVER_NAME"!");
    }
    SavePlayer(playerid);
    return 1;
}

stock GetScooterIndex(vehicleid)
{
    for(new i = 0; i < SCOOTER_COUNT; i++)
    {
        if(g_Scooter[i] == vehicleid) return i;
    }
    return -1;
}

// Звільнення скутера (таймер знімається). recreate = true: видалити і створити заново
stock FreeScooter(idx, bool:recreate)
{
    if(g_ScooterTimer[idx])
    {
        KillTimer(g_ScooterTimer[idx]);
        g_ScooterTimer[idx] = 0;
    }
    g_ScooterRenter[idx] = INVALID_PLAYER_ID;

    if(recreate)
    {
        DestroyVehicle(g_Scooter[idx]);
        g_Scooter[idx] = CreateVehicle(SCOOTER_MODEL, g_ScooterPos[idx][0], g_ScooterPos[idx][1], g_ScooterPos[idx][2], g_ScooterPos[idx][3], 1, 1, 300);
    }
    else SetVehicleToRespawn(g_Scooter[idx]);
    return 1;
}

// Завершення оренди: скутер повертається на вокзал
stock ReleaseScooter(playerid)
{
    for(new i = 0; i < SCOOTER_COUNT; i++)
    {
        if(g_ScooterRenter[i] != playerid) continue;

        FreeScooter(i, false);
        SendClientMessage(playerid, COLOR_GREY, "[Оренда] Оренду скутера завершено. Скутер повернуто на вокзал.");
    }
    return 1;
}

// Минуло 3 хвилини після виходу зі скутера: скутер видаляється, оренда обнуляється
public OnScooterExpire(idx)
{
    new renter = g_ScooterRenter[idx];
    g_ScooterTimer[idx] = 0;
    if(renter == INVALID_PLAYER_ID) return 1;

    FreeScooter(idx, true);
    if(IsPlayerConnected(renter)) SendClientMessage(renter, COLOR_RED, "[Оренда] Час минув. Оренду скутера скасовано, скутер повернуто на вокзал.");
    return 1;
}

// Робоча форма вантажника (форма автослюсаря, скін 50) / повернення основного скіна з БД
stock SetWorkShift(playerid, bool:on)
{
    if(on && gJob[playerid]) JobStop(playerid);
    if(on && g_BusSuit[playerid]) BusFinishShift(playerid);
    if(on && g_MineStage[playerid]) MineStop(playerid);
    if(on && g_TruckSuit[playerid]) TruckStop(playerid);
    pInfo[playerid][pWorking] = on;
    if(on && g_TramSuit[playerid]) TramStop(playerid);
    if(on)
    {
        SetPlayerSkin(playerid, 50); // форма автослюсаря
        StartCargo(playerid);
    }
    else
    {
        SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
        StopCargo(playerid);
    }
    return 1;
}

// Червоний чекпоінт поточного етапу: 1 - взяти мішок, 2 - здати мішок
stock CargoCheckpoint(playerid)
{
    DisablePlayerCheckpoint(playerid);
    if(pInfo[playerid][pCargo] == 1)
        SetPlayerCheckpoint(playerid, POS_BAG, CARGO_RADIUS);
    else if(pInfo[playerid][pCargo] == 2)
        SetPlayerCheckpoint(playerid, POS_UNLOAD, CARGO_RADIUS);
    return 1;
}

// Початок кола: мітка на місці видачі мішків
stock StartCargo(playerid)
{
    pInfo[playerid][pCargo] = 1;
    CargoCheckpoint(playerid);
    SendClientMessage(playerid, COLOR_YELLOW, "[Склад] Підійдіть до червоної мітки, щоб взяти мішок.");
    return 1;
}

// Кінець зміни / смерть / вихід: прибрати мітку, мішок і анімацію
stock StopCargo(playerid)
{
    if(pInfo[playerid][pCargo])
    {
        DisablePlayerCheckpoint(playerid);
        RemovePlayerAttachedObject(playerid, CARGO_SLOT);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        pInfo[playerid][pCargo] = 0;
    }
    return 1;
}


// ============================================================================
//  ВОДІЙ ТРАМВАЮ (депо у Сан-Фієрро, Interior 3, VW 80)
// ============================================================================
#define TRAM_MODEL          449
#define TRAM_SKIN           255
#define TRAM_PAY            200
#define TRAM_VW             80
#define TRAM_STOP_RADIUS    12.0
#define TRAM_SPAWN          -2265.0, 541.0, 35.0
#define TRAM_SPAWN_A        0.0      // напрям рейок біля депо (змініть, якщо трамвай стоїть упоперек)
#define TRAM_STOP_COUNT     6

// Кільцевий маршрут СФ: зупинки орієнтовні - підставте точні координати своїх рейок
new const Float:g_TramStop[TRAM_STOP_COUNT][3] =
{
    {-2265.0,  541.0, 35.0},
    {-2265.0,  690.0, 49.0},
    {-1990.0,  740.0, 45.5},
    {-1800.0,  610.0, 35.1},
    {-1990.0,  420.0, 35.1},
    {-2200.0,  440.0, 35.0}
};
new const g_TramStopName[TRAM_STOP_COUNT][] =
{
    "Депо", "Кінгс", "Китайський квартал", "Фінансовий район", "Центр", "Каптон Гайтс"
};

stock TramSetCheckpoint(playerid)
{
    new i = g_TramNext[playerid];
    DisablePlayerCheckpoint(playerid);
    SetPlayerCheckpoint(playerid, g_TramStop[i][0], g_TramStop[i][1], g_TramStop[i][2], TRAM_STOP_RADIUS);
    return 1;
}

stock TramStop(playerid)
{
    if(!g_TramSuit[playerid] && !g_TramVeh[playerid]) return 0;
    if(g_TramVeh[playerid])
    {
        DestroyVehicle(g_TramVeh[playerid]);
        g_TramVeh[playerid] = 0;
    }
    if(g_TramSuit[playerid])
    {
        g_TramSuit[playerid] = false;
        DisablePlayerCheckpoint(playerid);
        if(pInfo[playerid][pLogged]) SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
    }
    g_TramNext[playerid] = 0;
    return 1;
}

stock TramStart(playerid)
{
    if(pInfo[playerid][pWorking] || g_BusSuit[playerid] || g_MineStage[playerid] || g_TruckSuit[playerid] || gJob[playerid] || pFracDuty[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Депо] Спершу завершіть поточну роботу або службу.");
    if(!pInfo[playerid][pLicense])
        return SendClientMessage(playerid, COLOR_RED, "[Депо] Для роботи водієм трамваю потрібні водійські права.");

    g_TramSuit[playerid] = true;
    g_TramNext[playerid] = 1;
    SetPlayerSkin(playerid, TRAM_SKIN);

    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, POS_TRAM_ENTER);
    g_TramVeh[playerid] = CreateVehicle(TRAM_MODEL, TRAM_SPAWN, TRAM_SPAWN_A, 1, 1, -1);
    if(g_TramVeh[playerid] == INVALID_VEHICLE_ID)
    {
        g_TramVeh[playerid] = 0;
        TramStop(playerid);
        return SendClientMessage(playerid, COLOR_RED, "[Депо] Не вдалося виписати трамвай, спробуйте пізніше.");
    }
    PutPlayerInVehicle(playerid, g_TramVeh[playerid], 0);
    TramSetCheckpoint(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "[Депо] Вам видано форму та трамвай. Їдьте за червоними мітками, на кожній зупинці оплата $200.");
    return 1;
}

// Прибуття на зупинку: повертає true, якщо чекпоінт належав трамваю
stock TramCheckpoint(playerid)
{
    if(!g_TramSuit[playerid] || GetPlayerVehicleID(playerid) != g_TramVeh[playerid]) return false;
    new i = g_TramNext[playerid], msg[128];
    AddMoney(playerid, TRAM_PAY);
    format(msg, sizeof msg, "[Трамвай] Зупинка «%s». Оплата: {FFFFFF}+$%d{33CC33}.", g_TramStopName[i], TRAM_PAY);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    g_TramNext[playerid] = (i + 1) % TRAM_STOP_COUNT;
    TramSetCheckpoint(playerid);
    return true;
}

// ============================================================================
//  ОРЕНДА СКУТЕРІВ НА ВОКЗАЛІ
// ============================================================================
stock ReleaseStScooter(playerid)
{
    if(g_StScTimer[playerid])
    {
        KillTimer(g_StScTimer[playerid]);
        g_StScTimer[playerid] = 0;
    }
    if(g_StScooter[playerid])
    {
        DestroyVehicle(g_StScooter[playerid]);
        g_StScooter[playerid] = 0;
    }
    g_StScPend[playerid] = false;
    return 1;
}

// Власник орендованого скутера / автобуса за ID транспорту
stock RentalOwner(vehicleid)
{
    if(vehicleid <= 0 || vehicleid == INVALID_VEHICLE_ID) return INVALID_PLAYER_ID;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i)) continue;
        if(g_StScooter[i] == vehicleid || g_BusVeh[i] == vehicleid || g_TruckVeh[i] == vehicleid || gJobVeh[i] == vehicleid) return i;
    }
    return INVALID_PLAYER_ID;
}

stock RentalVehicleDied(vehicleid)
{
    new own = RentalOwner(vehicleid);
    if(own == INVALID_PLAYER_ID) return 0;

    if(gJobVeh[own] == vehicleid)
    {
        JobStop(own);
        SendClientMessage(own, COLOR_RED, "[Робота] Орендований транспорт знищено. Зміну скасовано.");
        return 1;
    }
    if(g_TruckVeh[own] == vehicleid)
    {
        TruckClear(own);
        SendClientMessage(own, COLOR_RED, "[Далекобійник] Фуру знищено. Рейс та оренду скасовано.");
        return 1;
    }
    if(g_StScooter[own] == vehicleid)
    {
        ReleaseStScooter(own);
        SendClientMessage(own, COLOR_RED, "[Оренда] Скутер знищено. Оренду скасовано.");
    }
    else
    {
        BusClear(own, true);
        SendClientMessage(own, COLOR_RED, "[Автобус] Автобус знищено. Оренду скасовано.");
    }
    return 1;
}

// Гравець вийшов з водійського місця
stock RentalLeft(playerid)
{
    new veh = g_LastVeh[playerid];
    if(!veh) return 0;

    if(veh == g_StScooter[playerid] && !g_StScTimer[playerid])
    {
        g_StScTimer[playerid] = SetTimerEx("OnStScooterExpire", ST_SC_TIME, false, "dd", playerid, pInfo[playerid][pSession]);
        SendClientMessage(playerid, COLOR_YELLOW, "[Оренда] Ви вийшли зі скутера. Якщо не сядете назад протягом 3 хвилин, скутер буде видалено.");
    }
    else if(veh == g_BusVeh[playerid] && !g_BusLeaveTimer[playerid])
    {
        g_BusLeaveTimer[playerid] = SetTimerEx("OnBusLeaveExpire", BUS_LEAVE_TIME, false, "dd", playerid, pInfo[playerid][pSession]);
        SendClientMessage(playerid, COLOR_YELLOW, "[Автобус] Ви вийшли з автобуса. Поверніться за кермо протягом 2 хвилин, інакше оренду буде скасовано.");
        DisablePlayerCheckpoint(playerid);
        DisablePlayerRaceCheckpoint(playerid);
    }
    return 1;
}

// Гравець сів за кермо
stock RentalBack(playerid)
{
    new veh = GetPlayerVehicleID(playerid);
    g_LastVeh[playerid] = veh;
    if(!veh) return 0;

    if(veh == g_StScooter[playerid] && g_StScTimer[playerid])
    {
        KillTimer(g_StScTimer[playerid]);
        g_StScTimer[playerid] = 0;
        SendClientMessage(playerid, COLOR_GREEN, "[Оренда] Ви повернулися на скутер. Оренду продовжено.");
    }
    else if(veh == g_BusVeh[playerid] && g_BusLeaveTimer[playerid])
    {
        KillTimer(g_BusLeaveTimer[playerid]);
        g_BusLeaveTimer[playerid] = 0;
        SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Ви повернулися в автобус. Оренду продовжено.");
        BusRestoreCheckpoint(playerid);
    }
    return 1;
}

public OnStScooterExpire(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    g_StScTimer[playerid] = 0;
    if(!g_StScooter[playerid]) return 1;

    ReleaseStScooter(playerid);
    SendClientMessage(playerid, COLOR_RED, "[Оренда] Час минув. Оренду скутера скасовано, скутер видалено.");
    return 1;
}

stock StScooterPickup(playerid, pickupid)
{
    if(pickupid != g_PickStScooter) return 0;
    if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - g_StScTick[playerid] < 3000) return 1;
    g_StScTick[playerid] = GetTickCount();

    if(g_StScooter[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Оренда] У вас вже є орендований скутер.");

    g_StScPend[playerid] = true;
    ShowPlayerDialog(playerid, DIALOG_STSCOOTER, DIALOG_STYLE_MSGBOX, "Оренда скутерів",
        "{FFFFFF}Орендувати скутер за 50 грн?", "Орендувати", "Відмова");
    return 1;
}

// ============================================================================
//  РОБОТА ВОДІЯ АВТОБУСА
// ============================================================================
stock BusPoint(route, idx, &Float:x, &Float:y, &Float:z)
{
    if(route == 1)
    {
        x = g_BusR1[idx][0]; y = g_BusR1[idx][1]; z = g_BusR1[idx][2];
        return g_BusR1T[idx];
    }
    x = g_BusR2[idx][0]; y = g_BusR2[idx][1]; z = g_BusR2[idx][2];
    return g_BusR2T[idx];
}

stock BusPointCount(route)
{
    return (route == 1) ? BUS_R1_COUNT : BUS_R2_COUNT;
}

stock BusStopTimerKill(playerid)
{
    if(g_BusStopTimer[playerid])
    {
        KillTimer(g_BusStopTimer[playerid]);
        g_BusStopTimer[playerid] = 0;
    }
    g_BusCount[playerid] = 0;
    return 1;
}

// Повне скидання маршруту / оренди автобуса
stock BusClear(playerid, bool:destroyVeh)
{
    BusStopTimerKill(playerid);
    if(g_BusLeaveTimer[playerid])
    {
        KillTimer(g_BusLeaveTimer[playerid]);
        g_BusLeaveTimer[playerid] = 0;
    }
    DisablePlayerCheckpoint(playerid);
    DisablePlayerRaceCheckpoint(playerid);
    pBusLap[playerid] = 0;
    g_BusRoute[playerid] = 0;
    g_BusPoint[playerid] = 0;
    g_BusPend[playerid] = false;
    if(destroyVeh && g_BusVeh[playerid])
    {
        DestroyVehicle(g_BusVeh[playerid]);
        g_BusVeh[playerid] = 0;
    }
    return 1;
}

// Завершення зміни: повернення автобуса та основного скіна
stock BusFinishShift(playerid)
{
    BusClear(playerid, true);
    if(g_BusSuit[playerid])
    {
        g_BusSuit[playerid] = false;
        SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
    }
    return 1;
}

public OnBusLeaveExpire(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    g_BusLeaveTimer[playerid] = 0;
    if(!g_BusVeh[playerid]) return 1;

    BusClear(playerid, true);
    SendClientMessage(playerid, COLOR_RED, "[Автобус] Час минув. Оренду автобуса скасовано, автобус повернуто на автостанцію.");
    return 1;
}

stock ShowBusRouteDialog(playerid)
{
    ShowPlayerDialog(playerid, DIALOG_BUS_ROUTE, DIALOG_STYLE_LIST, "Водій автобуса | Вибір маршруту",
        "Маршрут №1: Лос-Сантос — Вокзал\nМаршрут №2: Лос-Сантос — Сан-Фієрро", "Обрати", "Скасувати");
    return 1;
}

stock BusSetCheckpoint(playerid)
{
    new Float:x, Float:y, Float:z, t, msg[128];
    t = BusPoint(g_BusRoute[playerid], g_BusPoint[playerid], x, y, z);

    DisablePlayerCheckpoint(playerid);
    DisablePlayerRaceCheckpoint(playerid);

    if(g_BusRoute[playerid] == 1)
    {
        if(t) SetPlayerRaceCheckpoint(playerid, 1, x, y, z, 0.0, 0.0, 0.0, 4.5);
        else
        {
            new Float:nx, Float:ny, Float:nz;
            BusPoint(1, g_BusPoint[playerid] + 1, nx, ny, nz);
            SetPlayerRaceCheckpoint(playerid, 0, x, y, z, nx, ny, nz, 4.5);
        }
    }
    else SetPlayerCheckpoint(playerid, x, y, z, t ? 6.0 : 9.0);

    if(t)
    {
        format(msg, sizeof msg, "[Автобус] Наступна зупинка позначена на мапі (точка %d з %d).",
            g_BusPoint[playerid] + 1, BusPointCount(g_BusRoute[playerid]));
        SendClientMessage(playerid, COLOR_YELLOW, msg);
    }
    return 1;
}

public BusRestoreCheckpoint(playerid)
{
    if(g_BusRoute[playerid] > 0) BusSetCheckpoint(playerid);
    return 1;
}

stock BusStartRoute(playerid, route)
{
    BusStopTimerKill(playerid);
    g_BusRoute[playerid] = route;
    g_BusPoint[playerid] = 0;
    pBusLap[playerid] = 1;

    new msg[128];
    format(msg, sizeof msg, "[Автобус] Маршрут №%d розпочато. Їдьте за червоними мітками, на зупинках зачекайте %d секунд.", route, BUS_STOP_SECONDS);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    return BusSetCheckpoint(playerid);
}

stock BusNext(playerid)
{
    g_BusPoint[playerid]++;
    if(g_BusPoint[playerid] >= BusPointCount(g_BusRoute[playerid]))
    {
        new msg[128];
        if(g_BusRoute[playerid] == 1 && pBusLap[playerid] < 2)
        {
            pBusLap[playerid] = 2;
            g_BusPoint[playerid] = 0;
            SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Коло 1/2 завершено! Почалось друге коло.");
            return BusSetCheckpoint(playerid);
        }

        new bonus = (g_BusRoute[playerid] == 1) ? PAY_BUS_R1_BONUS : PAY_BUS_BONUS;
        AddMoney(playerid, bonus);
        SavePlayer(playerid);
        DisablePlayerCheckpoint(playerid);
        DisablePlayerRaceCheckpoint(playerid);
        g_BusRoute[playerid] = 0;
        g_BusPoint[playerid] = 0;
        pBusLap[playerid] = 0;
        format(msg, sizeof msg, "[Автобус] Маршрут завершено! Премія: {FFFFFF}$%d{33CC33}. Оберіть маршрут, щоб почати нове коло.", bonus);
        SendClientMessage(playerid, COLOR_GREEN, msg);
        return ShowBusRouteDialog(playerid);
    }
    return BusSetCheckpoint(playerid);
}

stock BusStopBegin(playerid)
{
    if(g_BusStopTimer[playerid]) return 1;
    g_BusCount[playerid] = BUS_STOP_SECONDS;
    g_BusStopTimer[playerid] = SetTimerEx("OnBusStopTick", 1000, true, "dd", playerid, pInfo[playerid][pSession]);
    SendClientMessage(playerid, COLOR_YELLOW, "[Автобус] Зупинка! Зачекайте 10 секунд для посадки пасажирів...");
    return 1;
}

stock DriveSetCheckpoint(playerid)
{
    new i = g_DriveStage[playerid] - 1;
    DisablePlayerCheckpoint(playerid);
    DisablePlayerRaceCheckpoint(playerid);
    if(i >= sizeof g_DriveCP - 1)
        SetPlayerRaceCheckpoint(playerid, 1, g_DriveCP[i][0], g_DriveCP[i][1], g_DriveCP[i][2], 0.0, 0.0, 0.0, DRIVE_CP_SIZE);
    else
        SetPlayerRaceCheckpoint(playerid, 0, g_DriveCP[i][0], g_DriveCP[i][1], g_DriveCP[i][2],
            g_DriveCP[i + 1][0], g_DriveCP[i + 1][1], g_DriveCP[i + 1][2], DRIVE_CP_SIZE);
    return 1;
}

stock DriveStop(playerid)
{
    if(g_DriveStage[playerid] <= 0) return 0;
    DisablePlayerRaceCheckpoint(playerid);
    g_DriveStage[playerid] = 0;
    g_DriveVehicle[playerid] = INVALID_VEHICLE_ID;
    return 1;
}

stock DriveCheckpoint(playerid)
{
    new schoolveh = g_DriveVehicle[playerid];
    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != schoolveh)
    {
        DriveStop(playerid);
        SendClientMessage(playerid, COLOR_RED, "[Автошкола] Іспит перервано: керуйте навчальним автомобілем.");
        return 1;
    }

    g_DriveStage[playerid]++;
    if(g_DriveStage[playerid] > sizeof g_DriveCP)
    {
        DriveStop(playerid);
        RemovePlayerFromVehicle(playerid);
        SetPlayerInterior(playerid, 3);
        SetPlayerVirtualWorld(playerid, 11);
        SetPlayerPos(playerid, -2029.85, -116.50, 1035.17);
        pInfo[playerid][pLicense] = 1;
        SendClientMessage(playerid, COLOR_GREEN, "[Автошкола] Вітаємо! Іспит успішно складено, ви отримали водійські права!");
        SyncDocuments(playerid);
        if(pInfo[playerid][pQuest] == 2 && pInfo[playerid][pQuestStarted]) QuestComplete(playerid);
        else SavePlayer(playerid);
        return 1;
    }
    return DriveSetCheckpoint(playerid);
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
    if(g_DriveStage[playerid] > 0) return DriveCheckpoint(playerid);
    if(g_BusRoute[playerid] != 1) return 1;
    BusCheckpoint(playerid);
    return 1;
}

// Повертає 1, якщо чекпоінт оброблено як точку маршруту
stock BusCheckpoint(playerid)
{
    if(!g_BusRoute[playerid]) return 0;

    new Float:x, Float:y, Float:z, t;
    t = BusPoint(g_BusRoute[playerid], g_BusPoint[playerid], x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z)) return 0;

    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != g_BusVeh[playerid])
    {
        SendClientMessage(playerid, COLOR_RED, "[Автобус] Сядьте за кермо свого автобуса.");
        return 1;
    }

    if(!t)
    {
        if(g_BusRoute[playerid] == 1)
        {
            AddMoney(playerid, PAY_BUS_POINT);
            GameTextForPlayer(playerid, "~g~+$25", 1000, 3);
        }
        return BusNext(playerid);
    }
    DisablePlayerRaceCheckpoint(playerid);
    return BusStopBegin(playerid);
}

public OnBusStopTick(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;

    new veh = g_BusVeh[playerid];
    if(!g_BusRoute[playerid] || !veh || GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != veh)
    {
        BusStopTimerKill(playerid);
        SendClientMessage(playerid, COLOR_RED, "[Автобус] Ви залишили автобус. Посадку скасовано.");
        return 1;
    }

    new Float:x, Float:y, Float:z;
    BusPoint(g_BusRoute[playerid], g_BusPoint[playerid], x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 7.0, x, y, z))
    {
        BusStopTimerKill(playerid);
        BusSetCheckpoint(playerid);
        SendClientMessage(playerid, COLOR_RED, "[Автобус] Ви від'їхали із зупинки. Заїдьте на мітку знову.");
        return 1;
    }

    new Float:vx, Float:vy, Float:vz, Float:speed, str[32];
    GetVehicleVelocity(veh, vx, vy, vz);
    speed = floatsqroot(vx * vx + vy * vy + vz * vz) * 180.0;
    if(speed > 5.0)
    {
        g_BusCount[playerid] = BUS_STOP_SECONDS;
        GameTextForPlayer(playerid, "~r~STOP!", 1000, 3);
        return 1;
    }

    if(g_BusCount[playerid] > 0)
    {
        format(str, sizeof str, "~g~%d", g_BusCount[playerid]);
        GameTextForPlayer(playerid, str, 1000, 3);
        g_BusCount[playerid]--;
        return 1;
    }

    // Час вийшов: виплата і наступна мітка
    BusStopTimerKill(playerid);
    AddMoney(playerid, PAY_BUS_STOP);
    SavePlayer(playerid);
    new msg[96];
    format(msg, sizeof msg, "[Автобус] Пасажирів прийнято. Виплата за зупинку: {FFFFFF}$%d{33CC33}.", PAY_BUS_STOP);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    return BusNext(playerid);
}

stock BusSlotByVeh(vehid)
{
    if(vehid <= 0 || vehid == INVALID_VEHICLE_ID) return -1;
    for(new s = 0; s < BUS_SLOTS; s++)
        if(g_BusSlotVeh[s] == vehid) return s;
    return -1;
}

stock BusSpawnSlot(slot)
{
    new veh = CreateVehicle(BUS_MODEL, g_BusSlotPos[slot][0], g_BusSlotPos[slot][1], g_BusSlotPos[slot][2], g_BusSlotPos[slot][3], 1, 1, 120);
    if(veh == INVALID_VEHICLE_ID) return 0;
    g_BusSlotVeh[slot] = veh;
    return 1;
}

public RespawnBusSlot(slot)
{
    if(slot < 0 || slot >= BUS_SLOTS || g_BusSlotVeh[slot]) return 1;
    BusSpawnSlot(slot);
    return 1;
}

stock BusWearToggle(playerid)
{
    if(pInfo[playerid][pWorking])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу завершіть зміну вантажника (/quitjob).");
    if(pFracDuty[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу завершіть службу у фракції.");
    if(g_MineStage[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу завершіть зміну шахтаря (/quitjob).");
    if(g_TruckSuit[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу завершіть зміну далекобійника (/quitjob).");

    if(gJob[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу завершіть іншу роботу (/quitjob).");

    if(g_BusSuit[playerid])
        return ShowPlayerDialog(playerid, DIALOG_BUS_WEAR, DIALOG_STYLE_MSGBOX, "Роздягальня",
            "Бажаєте завершити роботу та зняти форму?", "Завершити", "Скасувати");
    return ShowPlayerDialog(playerid, DIALOG_BUS_WEAR, DIALOG_STYLE_MSGBOX, "Роздягальня",
        "Бажаєте одягнути форму водія автобуса та розпочати роботу?", "Одягнути", "Скасувати");
}

stock BusPickup(playerid, pickupid)
{
    if(pickupid != g_PickBusWear) return 0;
    if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - g_BusTick[playerid] < 3000) return 1;
    g_BusTick[playerid] = GetTickCount();
    return BusWearToggle(playerid);
}

// Повна екскурсія сервером: 6 етапів по 8 секунд (48 сек), камера високо в повітрі
forward QuestTourStep(playerid, session, step);

stock QuestTourShow(playerid, stage)
{
    switch(stage)
    {
        case 1: // Вокзал
        {
            InterpolateCameraPos(playerid, 1715.0, -1940.0, 45.0, 1765.0, -1895.0, 30.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, 1765.0, -1895.0, 14.0, 1765.0, -1895.0, 14.0, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 1/6] Вокзал. Вітаємо на Ukraine Unity! Тут ви починаєте свою історію з нуля.");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 1/6] Беріть сюжетні завдання в /quest, орендуйте скутер на вокзалі та прокладайте маршрут через /gps.");
        }
        case 2: // Мерія
        {
            InterpolateCameraPos(playerid, 1480.0, -1665.0, 50.0, 1481.0, -1730.0, 32.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, 1481.0, -1772.0, 22.0, 1481.0, -1772.0, 22.0, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 2/6] Мерія. Тут оформлюється паспорт громадянина України, без якого неможливо влаштуватися на роботу.");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 2/6] Вкажіть вік, прописку та підпишіть анкету. Оформлення паспорта коштує $200.");
        }
        case 3: // Автошкола
        {
            InterpolateCameraPos(playerid, 1130.0, -1350.0, 45.0, 1160.0, -1330.0, 30.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, 1172.0, -1323.0, 15.4, 1172.0, -1323.0, 15.4, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 3/6] Автошкола. Тут складається іспит на водійські права: 20 питань з ПДР та практичний заїзд.");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 3/6] У теорії можна припуститися не більше двох помилок. Права потрібні для більшості робіт.");
        }
        case 4: // Роботи
        {
            InterpolateCameraPos(playerid, 2130.0, -2220.0, 45.0, 2170.0, -2255.0, 30.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, 2180.0, -2265.0, 14.0, 2180.0, -2265.0, 14.0, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 4/6] Роботи: Вантажник, Шахта, Лісопилка, Завод, Автобус, Фура, Пошта, Кур'єр та Автослюсар.");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 4/6] Працюйте, підвищуйте рівень та збільшуйте дохід. Маршрут до роботи можна прокласти через /gps.");
        }
        case 5: // Центральний ринок і будинки
        {
            InterpolateCameraPos(playerid, 1110.0, -1420.0, 45.0, 1145.0, -1450.0, 32.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, 1153.68, -1458.12, 15.79, 1153.68, -1458.12, 15.79, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 5/6] Центральний ринок і будинки. Тут працюють магазини та бізнеси міста.");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 5/6] Купуйте товари в магазинах, відкривайте власний бізнес або придбайте будинок.");
        }
        case 6: // Фракції
        {
            InterpolateCameraPos(playerid, -1920.0, 250.0, 55.0, -1950.0, 290.0, 40.0, 8000, CAMERA_MOVE);
            InterpolateCameraLookAt(playerid, -1957.0, 298.5, 35.5, -1957.0, 298.5, 35.5, 8000, CAMERA_MOVE);
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 6/6] Державні фракції: НПУ, СБУ, НАБУ та ДПСУ. Вступайте до лав захисників порядку!");
            SendClientMessage(playerid, COLOR_YELLOW, "[Екскурсія 6/6] Екскурсію завершено! Скористайтеся /menu для статистики та /gps для навігації.");
        }
    }
    return 1;
}

stock StartQuestTour(playerid)
{
    if(pInfo[playerid][pQuest] != 0 || g_QuestTour[playerid]) return 0;

    g_QuestTour[playerid] = true;
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    TogglePlayerControllable(playerid, false);
    QuestTourShow(playerid, 1);
    SetTimerEx("QuestTourStep", 8000, false, "ddd", playerid, pInfo[playerid][pSession], 1);
    return 1;
}

public QuestTourStep(playerid, session, step)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session || !g_QuestTour[playerid]) return 1;

    if(step <= 5)
    {
        QuestTourShow(playerid, step + 1);
        SetTimerEx("QuestTourStep", 8000, false, "ddd", playerid, session, step + 1);
        return 1;
    }

    g_QuestTour[playerid] = false;
    SetCameraBehindPlayer(playerid);
    TogglePlayerControllable(playerid, true);
    if(pInfo[playerid][pQuest] == 0 && pInfo[playerid][pQuestStarted]) QuestComplete(playerid);
    return 1;
}

// Мітка на квестового персонажа
stock QuestMarkNPC(playerid)
{
    DisablePlayerCheckpoint(playerid);
    SetPlayerCheckpoint(playerid, POS_NPC, 4.0);
    return 1;
}

// GPS-мітка локації поточного завдання (індекс = пункт у g_GPS)
stock QuestShowGPS(playerid)
{
    new st = pInfo[playerid][pQuest], idx = -1;
    if(st < 0 || st >= 6) return 0;

    switch(st)
    {
        case 1: idx = 1;   // Мерія
        case 2: idx = 2;   // Автошкола
        case 3: idx = 3;   // Вантажник
        case 4: idx = 10;  // Шахта
        case 5: idx = 8;   // Фура
    }
    // Завдання виконано / екскурсія: мітка на квестового персонажа
    if(st >= 3 && pInfo[playerid][pQuestProg] >= g_QNeed[st]) idx = -1;

    if(idx == -1)
    {
        QuestMarkNPC(playerid);
        SendClientMessage(playerid, COLOR_YELLOW, "[GPS] Мітку на квестового персонажа позначено на мапі.");
        return 1;
    }
    return SetGPS(playerid, idx);
}

// Меню сюжетних квестів (/quest, ALT біля квестового персонажа)
stock ShowQuestDialog(playerid)
{
    new st = pInfo[playerid][pQuest], str[192], title[96], msg[200];
    if(g_QuestTour[playerid]) return 1;

    if(st >= 6)
    {
        ShowPlayerDialog(playerid, DIALOG_QUEST, DIALOG_STYLE_MSGBOX, "Квести | "SERVER_NAME,
            "{33CC33}Усі початкові місії виконано!\n\n{FFFFFF}Ви завершили навчання, оформили паспорт та отримали водійські права.",
            "Закрити", "");
        return 1;
    }

    format(msg, sizeof msg, "[Квест] %s", g_QuestDesc[st]);
    SendClientMessage(playerid, COLOR_YELLOW, msg);
    if(pInfo[playerid][pQuestStarted] && st >= 3)
    {
        format(msg, sizeof msg, "[Квест] Прогрес: %d / %d. Нагорода: %d грн та %d досвіду.",
            pInfo[playerid][pQuestProg], g_QNeed[st], g_QuestMoney[st], g_QuestExp[st]);
        SendClientMessage(playerid, COLOR_YELLOW, msg);
    }

    format(title, sizeof title, "%s", g_QuestTitle[st]);
    if(!pInfo[playerid][pQuestStarted])
        format(str, sizeof str, "1. Почати завдання\n2. Показати на карті (GPS)");
    else
        format(str, sizeof str, "1. Здати виконане завдання\n2. Показати на карті (GPS)\n3. Відмінити завдання");

    ShowPlayerDialog(playerid, DIALOG_QUEST, DIALOG_STYLE_LIST, title, str, "Обрати", "Закрити");
    return 1;
}

// ============================================================================
//  АДМІН-СИСТЕМА (рівні 0..9)
// ============================================================================
stock IsOwnerName(playerid)
{
    new name[MAX_PLAYER_NAME + 1];
    GetPlayerName(playerid, name, sizeof name);
    return (strcmp(name, OWNER_NAME, true) == 0);
}

stock SaveAdmin(playerid)
{
    if(pInfo[playerid][pID] <= 0) return 0;

    new query[192];
    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `accounts` SET `admin` = %d, `mute_time` = %d, `jail_time` = %d WHERE `id` = %d LIMIT 1",
        pInfo[playerid][pAdmin], pInfo[playerid][pMuteTime], pInfo[playerid][pJailTime], pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

// Yrii_Sokolov завжди Власник (9) - перевіряється при вході та реєстрації
stock CheckOwner(playerid)
{
    if(!IsOwnerName(playerid)) return 0;

    if(pInfo[playerid][pAdmin] != MAX_ADMIN_LEVEL)
    {
        pInfo[playerid][pAdmin] = MAX_ADMIN_LEVEL;
        SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Вам автоматично встановлено посаду: Власник.");
    }
    SaveAdmin(playerid);
    return 1;
}

// Повідомлення всім адміністраторам рівня minlvl+. Повертає кількість отримувачів
stock SendAdmins(minlvl, color, const msg[])
{
    new count = 0;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged] || pInfo[i][pAdmin] < minlvl) continue;
        SendClientMessage(i, color, msg);
        count++;
    }
    return count;
}

stock NeedAdmin(playerid, lvl)
{
    if(pInfo[playerid][pAdmin] >= lvl) return 1;
    SendClientMessage(playerid, COLOR_RED, "[Адмін] У вас немає доступу до цієї команди.");
    return 0;
}

// Наступне слово з рядка параметрів
stock NextToken(const src[], &pos, dest[], len)
{
    new i = 0;
    while(src[pos] == ' ') pos++;
    while(src[pos] != EOS && src[pos] != ' ')
    {
        if(i < len - 1) dest[i++] = src[pos];
        pos++;
    }
    dest[i] = EOS;
    return i;
}

// Решта рядка параметрів (текст / причина)
stock GetRest(const src[], pos, dest[], len)
{
    while(src[pos] == ' ') pos++;
    dest[0] = EOS;
    strmid(dest, src, pos, strlen(src), len);
    return strlen(dest);
}

stock GetTargetID(playerid, const token[])
{
    if(!IsNumericString(token) || strlen(token) > 4)
    {
        SendClientMessage(playerid, COLOR_RED, "[Адмін] Невірний ID гравця.");
        return INVALID_PLAYER_ID;
    }
    new id = strval(token);
    if(id < 0 || id >= MAX_PLAYERS || !IsPlayerConnected(id) || !pInfo[id][pLogged])
    {
        SendClientMessage(playerid, COLOR_RED, "[Адмін] Гравця з таким ID немає онлайн або він не авторизований.");
        return INVALID_PLAYER_ID;
    }
    return id;
}

stock ShowReportInput(playerid, const error[] = "")
{
    new body[320];
    format(body, sizeof body, "%sВведіть текст скарги або запитання:", error);
    ShowPlayerDialog(playerid, DIALOG_REPORT_INPUT, DIALOG_STYLE_INPUT,
        "Репорт", body, "Надіслати", "Скасувати");
    return 1;
}

stock SubmitReport(playerid, const reportText[])
{
    if(gReports[playerid][rActive])
        return SendClientMessage(playerid, COLOR_RED, "[Репорт] У вас уже є активний репорт.");
    if(strlen(reportText) < 3)
        return ShowReportInput(playerid, "{FF4040}Мінімальна довжина тексту — 3 символи.\n");

    format(gReports[playerid][rText], REPORT_TEXT_LEN, "%s", reportText);
    gReports[playerid][rActive] = true;
    gReports[playerid][rTime] = gettime();

    new name[MAX_PLAYER_NAME + 1], msg[320];
    GetPlayerName(playerid, name, sizeof name);
    format(msg, sizeof msg, "[Репорт] %s[%d]: %s (Переглянути: /reports)",
        name, playerid, gReports[playerid][rText]);
    SendAdmins(1, COLOR_ORANGE, msg);
    SendClientMessage(playerid, COLOR_GREEN, "[Репорт] Ваше звернення додано до черги.");
    return 1;
}

stock ShowReports(playerid)
{
    new list[REPORT_LIST_LEN], name[MAX_PLAYER_NAME + 1], line[320];
    new count = 0;
    list[0] = EOS;

    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !gReports[i][rActive]) continue;
        GetPlayerName(i, name, sizeof name);
        format(line, sizeof line, "[%d] %s: %s\n", i, name, gReports[i][rText]);
        if(strlen(list) + strlen(line) >= sizeof list) break;
        strcat(list, line, sizeof list);
        gReportList[playerid][count++] = i;
    }
    gReportCount[playerid] = count;

    if(!count)
        return ShowPlayerDialog(playerid, DIALOG_REPORT_LIST, DIALOG_STYLE_MSGBOX,
            "Активні репорти", "Активних репортів немає.", "Закрити", "");

    ShowPlayerDialog(playerid, DIALOG_REPORT_LIST, DIALOG_STYLE_LIST,
        "Активні репорти", list, "Обрати", "Закрити");
    return 1;
}

stock ShowReportActions(playerid, targetid)
{
    gReportTarget[playerid] = targetid;
    ShowPlayerDialog(playerid, DIALOG_REPORT_ACTION, DIALOG_STYLE_LIST,
        "Дії з репортом",
        "Відповісти і зайти в рекон (/sp)\nВідповісти в ПП (/pm)\nПерейти в рекон (/re)\nЗакрити репорт",
        "Обрати", "Назад");
    return 1;
}

stock CloseReport(targetid)
{
    if(targetid < 0 || targetid >= MAX_PLAYERS) return 0;
    gReports[targetid][rActive] = false;
    gReports[targetid][rText][0] = EOS;
    gReports[targetid][rTime] = 0;
    return 1;
}

stock AddAdminReportStat(playerid)
{
    if(pInfo[playerid][pID] <= 0) return 0;
    new query[256];
    mysql_format(g_SQL, query, sizeof query,
        "INSERT INTO admin_stats (account_id, stat_date, reports) VALUES (%d, CURDATE(), 1) ON DUPLICATE KEY UPDATE reports = reports + 1",
        pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock StartAdminSpectate(playerid, targetid)
{
    if(playerid == targetid)
        return SendClientMessage(playerid, COLOR_RED, "[Рекон] Не можна стежити за собою.");

    if(!gAdminSpectating[playerid])
    {
        GetPlayerPos(playerid, gSpectatePos[playerid][0], gSpectatePos[playerid][1], gSpectatePos[playerid][2]);
        GetPlayerFacingAngle(playerid, gSpectatePos[playerid][3]);
        gSpectateInterior[playerid] = GetPlayerInterior(playerid);
        gSpectateVW[playerid] = GetPlayerVirtualWorld(playerid);
        pBeforeReconSkin[playerid] = GetPlayerSkin(playerid);
        gAdminSpectating[playerid] = true;
        TogglePlayerSpectating(playerid, true);
    }
    gSpectateTarget[playerid] = targetid;

    SetPlayerInterior(playerid, GetPlayerInterior(targetid));
    SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(targetid));
    if(IsPlayerInAnyVehicle(targetid))
        PlayerSpectateVehicle(playerid, GetPlayerVehicleID(targetid));
    else
        PlayerSpectatePlayer(playerid, targetid);

    SendClientMessage(playerid, COLOR_GREEN, "[Рекон] Ви почали стеження за гравцем. Для виходу: /reoff");
    return 1;
}

stock StopAdminSpectate(playerid)
{
    if(!gAdminSpectating[playerid])
        return SendClientMessage(playerid, COLOR_GREY, "[Рекон] Ви не перебуваєте в режимі стеження.");

    gAdminSpectating[playerid] = false;
    gSpectateTarget[playerid] = INVALID_PLAYER_ID;
    gReconReturn[playerid] = true;
    TogglePlayerSpectating(playerid, false);
    SendClientMessage(playerid, COLOR_GREEN, "[Рекон] Ви завершили стеження.");
    return 1;
}

// Покарання: не себе і не адміністратора такого ж або вищого рівня (Yrii_Sokolov захищений рівнем 9)
stock CanPunish(playerid, target)
{
    if(playerid == target)
    {
        SendClientMessage(playerid, COLOR_RED, "[Адмін] Цю команду не можна застосувати до себе.");
        return 0;
    }
    if(pInfo[target][pAdmin] >= pInfo[playerid][pAdmin])
    {
        SendClientMessage(playerid, COLOR_RED, "[Адмін] Не можна застосувати команду до адміністратора такого ж або вищого рівня.");
        return 0;
    }
    return 1;
}

stock TeleportPlayer(playerid, Float:x, Float:y, Float:z, interior, vw)
{
    SetPlayerInterior(playerid, interior);
    SetPlayerVirtualWorld(playerid, vw);
    if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
    {
        new veh = GetPlayerVehicleID(playerid);
        LinkVehicleToInterior(veh, interior);
        SetVehicleVirtualWorld(veh, vw);
        SetVehiclePos(veh, x, y, z);
    }
    else SetPlayerPos(playerid, x, y, z);
    return 1;
}

// Відправити гравця в камеру (Int 6, VW = playerid + 100)
stock JailPlayer(playerid)
{
    TruckStop(playerid);
    if(g_MineStage[playerid]) MineStop(playerid);
    if(g_BusSuit[playerid]) BusFinishShift(playerid);
    if(pInfo[playerid][pWorking]) SetWorkShift(playerid, false);
    if(pFracDuty[playerid])
    {
        pFracDuty[playerid] = false;
        ResetPlayerWeapons(playerid);
        SetPlayerArmour(playerid, 0.0);
        SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
    }
    DisablePlayerCheckpoint(playerid);
    if(IsPlayerInAnyVehicle(playerid)) RemovePlayerFromVehicle(playerid);

    SetPlayerInterior(playerid, JAIL_INT);
    SetPlayerVirtualWorld(playerid, playerid + 100);
    SetPlayerPos(playerid, JAIL_X, JAIL_Y, JAIL_Z);
    SetCameraBehindPlayer(playerid);
    return 1;
}

stock UnjailPlayer(playerid)
{
    pInfo[playerid][pJailTime] = 0;
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "[В'язниця] Вас звільнено з в'язниці.");
    return 1;
}

// Щохвилинний облік онлайну адміністрації
public AdminStatsMinute()
{
    new query[256];
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged] || pInfo[i][pAdmin] < 1 || pInfo[i][pID] <= 0) continue;
        mysql_format(g_SQL, query, sizeof query,
            "INSERT INTO admin_stats (account_id, stat_date, online_mins) VALUES (%d, CURDATE(), 1) ON DUPLICATE KEY UPDATE online_mins = online_mins + 1",
            pInfo[i][pID]);
        mysql_tquery(g_SQL, query);
    }
    return 1;
}

// Загальний 1-секундний таймер: зняття муту та в'язниці
public AdminTimer()
{
    static tick;
    new bool:doSave = false;

    tick++;
    if(tick >= 60)
    {
        tick = 0;
        doSave = true;
    }

    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged]) continue;

        new changed = 0;
        if(pInfo[i][pMuteTime] > 0)
        {
            pInfo[i][pMuteTime]--;
            if(pInfo[i][pMuteTime] <= 0)
            {
                pInfo[i][pMuteTime] = 0;
                changed = 1;
                SendClientMessage(i, COLOR_GREEN, "[Мут] Термін блокування чату завершено. Ви знову можете писати в чат.");
            }
        }
        if(pInfo[i][pJailTime] > 0)
        {
            pInfo[i][pJailTime]--;
            if(pInfo[i][pJailTime] <= 0)
            {
                changed = 1;
                UnjailPlayer(i);
            }
        }
        if(changed || (doSave && (pInfo[i][pMuteTime] > 0 || pInfo[i][pJailTime] > 0))) SaveAdmin(i);
    }
    return 1;
}

public DelayedBan(playerid, session, reason[])
{
    if(IsPlayerConnected(playerid) && pInfo[playerid][pSession] == session) BanEx(playerid, reason);
    return 1;
}

// ============================================================================
//  ДІАЛОГИ АВТОРИЗАЦІЇ
// ============================================================================
// Екран входу як на Advance: вечірній центр Лос-Сантосу з висоти, темне вікно "Реєстрація",
// зелені примітки, одна кнопка "Далі" і логотип UKRAINE UNITY праворуч угорі.
// Камеру (позиція / точка погляду) підганяйте цими шістьма числами:
#define AUTH_CAM_X      1590.0
#define AUTH_CAM_Y      -1640.0
#define AUTH_CAM_Z      75.0
#define AUTH_LOOK_X     1481.0
#define AUTH_LOOK_Y     -1771.0
#define AUTH_LOOK_Z     60.0
// Час і погода на екрані входу (після входу повертаються до звичайних)
#define AUTH_HOUR       18
#define AUTH_MIN        0
#define AUTH_WEATHER    1
#define GAME_HOUR       12
#define GAME_WEATHER    10
#define AUTH_MUSIC_URL  "http://ВАШ_ХОСТ/gulyayu_pid_doshchem.mp3"

stock ClearAuthorizationScene(playerid)
{
    if(g_AuthScene[playerid])
    {
        g_AuthScene[playerid] = false;
        StopAudioStreamForPlayer(playerid);
        HideAuthLogo(playerid);
        SetPlayerTime(playerid, GAME_HOUR, 0);
        SetPlayerWeather(playerid, GAME_WEATHER);
    }
    return 1;
}

stock SetAuthorizationScene(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, 1544.0, -1700.0, 13.6);     // біля камери, щоб довантажилась карта
    SetPlayerCameraPos(playerid, AUTH_CAM_X, AUTH_CAM_Y, AUTH_CAM_Z);
    SetPlayerCameraLookAt(playerid, AUTH_LOOK_X, AUTH_LOOK_Y, AUTH_LOOK_Z);

    if(!g_AuthScene[playerid])
    {
        g_AuthScene[playerid] = true;
        SetPlayerTime(playerid, AUTH_HOUR, AUTH_MIN);
        SetPlayerWeather(playerid, AUTH_WEATHER);
        ShowAuthLogo(playerid);
        PlayAudioStreamForPlayer(playerid, AUTH_MUSIC_URL);
    }
    return 1;
}

stock ShowRegisterDialog(playerid, const error[] = "")
{
    new str[768];
    format(str, sizeof str,
        "{FFFFFF}Ласкаво просимо на сервер {FFD700}"SERVER_NAME"{FFFFFF}\nЩоб почати гру, вам необхідно пройти реєстрацію\n\nВведіть пароль для вашого акаунта\nВін запитуватиметься щоразу, коли ви заходите на сервер\n\n{66FF33}Примітки:\n  - Пароль може складатися з українських та латинських символів\n  - Пароль чутливий до регістру\n  - Довжина пароля від %d до %d символів{FFFFFF}\n\n%s",
        PASS_MIN, PASS_MAX, error);
    ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, "{4FC3F7}Реєстрація", str, "Далі", "");
    SetAuthorizationScene(playerid);
    return 1;
}

stock ShowGenderDialog(playerid)
{
    ShowPlayerDialog(playerid, DIALOG_GENDER, DIALOG_STYLE_LIST,
        "Оберіть стать персонажа",
        "1. Чоловіча стать\n2. Жіноча стать", "Далі", "Назад");
    return 1;
}

// ============================================================================
//  ВІЗУАЛЬНИЙ ВИБІР СКІНА (гардеробна, кнопки << ACCEPT >>)
// ============================================================================
// Створює 3 кнопки для гравця. Спочатку чистить старі, щоб не було дублів/витоків.
stock SkinSelectCreateTD(playerid)
{
    SkinSelectDestroyTD(playerid);

    new const Float:px[3] = {210.0, 320.0, 430.0};
    new const Float:pw[3] = {80.0, 110.0, 80.0};
    new const txt[3][] = {"<<", "]", ">>"};
    for(new i = 0; i < 3; i++)
    {
        new PlayerText:td = CreatePlayerTextDraw(playerid, px[i], 415.0, txt[i]);
        pSkinTD[playerid][i] = td;
        PlayerTextDrawAlignment(playerid, td, 2);
        PlayerTextDrawFont(playerid, td, 2);
        PlayerTextDrawLetterSize(playerid, td, 0.45, 2.0);
        PlayerTextDrawTextSize(playerid, td, pw[i], 18.0); // при центруванні X = ширина боксу/зони натискання
        PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        PlayerTextDrawSetOutline(playerid, td, 1);
        PlayerTextDrawSetProportional(playerid, td, true);
        PlayerTextDrawUseBox(playerid, td, true);
        PlayerTextDrawBoxColor(playerid, td, (i == 1) ? 0xE62E2DCC : 0x000000AA);
        PlayerTextDrawSetSelectable(playerid, td, true);
        PlayerTextDrawShow(playerid, td);
    }
    return 1;
}

// Безпечно видаляє кнопки (можна викликати скільки завгодно разів).
stock SkinSelectDestroyTD(playerid)
{
    for(new i = 0; i < 3; i++)
    {
        if(pSkinTD[playerid][i] == INVALID_PLAYER_TEXT_DRAW) continue;
        PlayerTextDrawDestroy(playerid, pSkinTD[playerid][i]);
        pSkinTD[playerid][i] = INVALID_PLAYER_TEXT_DRAW;
    }
    return 1;
}

stock SkinSelectApply(playerid)
{
    new skin;
    if(pInfo[playerid][pGender] == GENDER_FEMALE) skin = gSkinFemale[pSkinIdx[playerid]];
    else skin = gSkinMale[pSkinIdx[playerid]];
    SetPlayerSkin(playerid, skin);
    return skin;
}

stock SkinSelectStart(playerid)
{
    pSkinSelectMode[playerid] = true;
    pSkinIdx[playerid] = 0;

    SetPlayerInterior(playerid, 15);
    SetPlayerVirtualWorld(playerid, playerid + 500);
    SetPlayerPos(playerid, 207.73, -100.50, 1005.25);
    SetPlayerFacingAngle(playerid, 180.0);
    TogglePlayerControllable(playerid, 0);
    SetPlayerCameraPos(playerid, 207.73, -103.80, 1005.80);
    SetPlayerCameraLookAt(playerid, 207.73, -100.50, 1005.35);

    SkinSelectApply(playerid);
    SkinSelectCreateTD(playerid);
    SelectTextDraw(playerid, 0xE62E2DFF);
    return 1;
}

stock SkinSelectFinish(playerid)
{
    new skin = SkinSelectApply(playerid);
    pSkinSelectMode[playerid] = false;
    SkinSelectDestroyTD(playerid);
    CancelSelectTextDraw(playerid);
    TogglePlayerControllable(playerid, 1);

    // Виходимо з гардеробної: світ 0, інтер'єр 0, вокзал
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);

    // Запис у pInfo[pSkin] (якщо pAdmin == 0) та INSERT INTO accounts; спавн - в OnAccountRegistered
    return RegisterPlayer(playerid, pInfo[playerid][pGender], skin);
}

stock ShowLoginDialog(playerid, const error[] = "")
{
    new name[MAX_PLAYER_NAME + 1], str[512];
    GetPlayerName(playerid, name, sizeof name);

    format(str, sizeof str,
        "{FFFFFF}З поверненням на сервер {FFD700}"SERVER_NAME"{FFFFFF}\nНікнейм {66FF33}%s{FFFFFF} уже зареєстрований\n\nВведіть пароль від вашого акаунта\n\n%s",
        name, error);
    ShowPlayerDialog(playerid, DIALOG_LOGIN, DIALOG_STYLE_PASSWORD, "{4FC3F7}Авторизація", str, "Увійти", "");
    SetAuthorizationScene(playerid);
    return 1;
}

// ============================================================================
//  РЕЄСТРАЦІЯ / ВХІД
// ============================================================================
stock RegisterPlayer(playerid, gender, skin)
{
    if(pInfo[playerid][pTempPass][0] == EOS || pInfo[playerid][pHasAccount]) return 0;

    new hash[65], salt[17], name[MAX_PLAYER_NAME + 1], ip[16], query[512];

    GenerateSalt(salt);
    SHA256_PassHash(pInfo[playerid][pTempPass], salt, hash, sizeof hash);
    pInfo[playerid][pTempPass][0] = EOS;

    format(pInfo[playerid][pPass], 65, "%s", hash);
    format(pInfo[playerid][pSalt], 17, "%s", salt);
    pInfo[playerid][pGender] = gender;
    if(pInfo[playerid][pAdmin] == 0) pInfo[playerid][pSkin] = skin;
    pInfo[playerid][pMoney] = START_MONEY;
    pInfo[playerid][pLevel] = START_LEVEL;
    pInfo[playerid][pHasAccount] = true;

    GetPlayerName(playerid, name, sizeof name);
    GetPlayerIp(playerid, ip, sizeof ip);

    mysql_format(g_SQL, query, sizeof query,
        "INSERT INTO `accounts` (`name`, `password`, `salt`, `gender`, `age`, `skin`, `money`, `level`, `reg_ip`, `last_ip`, `last_login`) VALUES ('%e', '%s', '%s', %d, 0, %d, %d, %d, '%e', '%e', NOW())",
        name, hash, salt, gender, pInfo[playerid][pSkin], START_MONEY, START_LEVEL, ip, ip);
    mysql_tquery(g_SQL, query, "OnAccountRegistered", "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public OnAccountRegistered(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;

    new id = cache_insert_id();
    if(id <= 0)
    {
        SendClientMessage(playerid, COLOR_RED, "[Помилка] Не вдалося створити акаунт. Спробуйте зайти пізніше.");
        return KickDelayed(playerid);
    }

    pInfo[playerid][pID] = id;
    pInfo[playerid][pLogged] = true;

    new name[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, name, sizeof name);
    format(msg, sizeof msg, "[Реєстрація] Акаунт {FFFFFF}%s{33CC33} успішно створено! Ласкаво просимо до "SERVER_NAME"!", name);
    SendClientMessage(playerid, COLOR_GREEN, msg);

    CheckOwner(playerid);
    SpawnAuthorized(playerid);
    return 1;
}

public OnAccountCheck(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;

    new rows;
    cache_get_row_count(rows);
    if(rows > 0)
    {
        cache_get_value_name_int(0, "id", pInfo[playerid][pID]);
        cache_get_value_name(0, "password", pInfo[playerid][pPass], 65);
        cache_get_value_name(0, "salt", pInfo[playerid][pSalt], 17);
        cache_get_value_name_int(0, "gender", pInfo[playerid][pGender]);
        cache_get_value_name_int(0, "age", pInfo[playerid][pAge]);
        cache_get_value_name_int(0, "skin", pInfo[playerid][pSkin]);
        if(pInfo[playerid][pSkin] <= 0 || pInfo[playerid][pSkin] > 311)
            pInfo[playerid][pSkin] = (pInfo[playerid][pGender] == GENDER_FEMALE) ? SKIN_FEMALE : SKIN_MALE;
        cache_get_value_name_int(0, "money", pInfo[playerid][pMoney]);
        cache_get_value_name_int(0, "level", pInfo[playerid][pLevel]);
        cache_get_value_name_int(0, "exp", pInfo[playerid][pExp]);
        cache_get_value_name_int(0, "passport", pInfo[playerid][pPassport]);
        cache_get_value_name_int(0, "license", pInfo[playerid][pLicense]);
        cache_get_value_name_int(0, "fraction", pInfo[playerid][pFraction]);
        cache_get_value_name_int(0, "fraction_rank", pInfo[playerid][pRank]);
        cache_get_value_name_int(0, "quest", pInfo[playerid][pQuest]);
        new qstarted = 0;
        cache_get_value_name_int(0, "quest_started", qstarted);
        pInfo[playerid][pQuestStarted] = (qstarted != 0);
        cache_get_value_name_int(0, "quest_prog", pInfo[playerid][pQuestProg]);
        cache_get_value_name_int(0, "admin", pInfo[playerid][pAdmin]);
        cache_get_value_name_int(0, "mute_time", pInfo[playerid][pMuteTime]);
        cache_get_value_name_int(0, "jail_time", pInfo[playerid][pJailTime]);

        // Захист від некоректних значень у БД
        if(pInfo[playerid][pFraction] < 0 || pInfo[playerid][pFraction] > MAX_FRACTION) pInfo[playerid][pFraction] = 0;
        if(pInfo[playerid][pRank] < 1) pInfo[playerid][pRank] = 1;
        if(pInfo[playerid][pRank] > MAX_RANK) pInfo[playerid][pRank] = MAX_RANK;
        if(pInfo[playerid][pQuest] < 0) pInfo[playerid][pQuest] = 0;
        if(pInfo[playerid][pQuest] > 6) pInfo[playerid][pQuest] = 6;
        if(pInfo[playerid][pQuestProg] < 0) pInfo[playerid][pQuestProg] = 0;
        if(pInfo[playerid][pQuest] >= 6)
        {
            pInfo[playerid][pQuestStarted] = false;
            pInfo[playerid][pQuestProg] = 0;
        }
        else if(pInfo[playerid][pQuestProg] > g_QNeed[pInfo[playerid][pQuest]])
            pInfo[playerid][pQuestProg] = g_QNeed[pInfo[playerid][pQuest]];
        if(pInfo[playerid][pAdmin] < 0 || pInfo[playerid][pAdmin] > MAX_ADMIN_LEVEL) pInfo[playerid][pAdmin] = 0;
        if(pInfo[playerid][pMuteTime] < 0) pInfo[playerid][pMuteTime] = 0;
        if(pInfo[playerid][pJailTime] < 0) pInfo[playerid][pJailTime] = 0;

        pInfo[playerid][pHasAccount] = true;
        ShowLoginDialog(playerid);
    }
    else
    {
        pInfo[playerid][pHasAccount] = false;
        ShowRegisterDialog(playerid);
    }
    return 1;
}

stock LoginSuccess(playerid)
{
    new name[MAX_PLAYER_NAME + 1], ip[16], msg[144], query[256];
    GetPlayerName(playerid, name, sizeof name);
    GetPlayerIp(playerid, ip, sizeof ip);

    pInfo[playerid][pLogged] = true;
    pInfo[playerid][pAttempts] = 0;

    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `accounts` SET `last_login` = NOW(), `last_ip` = '%e' WHERE `id` = %d LIMIT 1",
        ip, pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query);

    format(msg, sizeof msg, "[Вхід] З поверненням, {FFFFFF}%s{33CC33}! Ви успішно авторизувалися.", name);
    SendClientMessage(playerid, COLOR_GREEN, msg);

    CheckOwner(playerid);
    if(pInfo[playerid][pAdmin] > 0)
    {
        format(msg, sizeof msg, "[Адмін] Ваш ранг: {FFFFFF}%s{33CC33} (рівень %d).", g_AdminRank[pInfo[playerid][pAdmin]], pInfo[playerid][pAdmin]);
        SendClientMessage(playerid, COLOR_GREEN, msg);
    }

    SpawnAuthorized(playerid);
    return 1;
}

// ============================================================================
//  АДМІН-ЗОНА
// ============================================================================
stock CreateAdminZone()
{
    // Прибираємо стару версію (при зміні висоти)
    for(new i = 0; i < gAZObjCount; i++) DestroyObject(gAZObj[i]);
    gAZObjCount = 0;
    if(gAZLabel != Text3D:INVALID_3DTEXT_ID) Delete3DTextLabel(gAZLabel);

#if AZ_BUILD_OBJECTS
    // Платформа
    for(new Float:px = -AZ_HALF; px <= AZ_HALF; px += 4.0)
        for(new Float:py = -AZ_HALF; py <= AZ_HALF; py += 4.0)
            if(gAZObjCount < sizeof gAZObj)
                gAZObj[gAZObjCount++] = CreateObject(19377, AZ_X + px, AZ_Y + py, AZ_Z - 1.1 + gAZLift, 0.0, 0.0, 0.0);

    // Огорожа по периметру
    for(new Float:f = -AZ_HALF; f <= AZ_HALF; f += AZ_FENCE_STEP)
    {
        if(gAZObjCount + 4 > sizeof gAZObj) break;
        gAZObj[gAZObjCount++] = CreateObject(987, AZ_X + f, AZ_Y - AZ_HALF, AZ_FENCE_Z, 0.0, 0.0, 0.0);
        gAZObj[gAZObjCount++] = CreateObject(987, AZ_X + f, AZ_Y + AZ_HALF, AZ_FENCE_Z, 0.0, 0.0, 0.0);
        gAZObj[gAZObjCount++] = CreateObject(987, AZ_X - AZ_HALF, AZ_Y + f, AZ_FENCE_Z, 0.0, 0.0, 90.0);
        gAZObj[gAZObjCount++] = CreateObject(987, AZ_X + AZ_HALF, AZ_Y + f, AZ_FENCE_Z, 0.0, 0.0, 90.0);
    }

#endif

    return 1;
}

// Страховка: повертає нагору лише того, хто реально провалився далеко вниз (z нижче даху на 15 м).
// Сходити на справжній дах або вилізти з платформи можна вільно.
public AZGuard()
{
    new Float:x, Float:y, Float:z;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged] || pInfo[i][pAdmin] < 1 || gAZFreeze[i]) continue;
        if(GetPlayerInterior(i) != 0) continue;
        GetPlayerPos(i, x, y, z);
        if(floatabs(x - AZ_X) > AZ_HALF + 2.0 || floatabs(y - AZ_Y) > AZ_HALF + 2.0) continue;
        if(z < AZ_Z - 15.0 && z > AZ_Z - 150.0)
            SetPlayerPos(i, AZ_X, AZ_Y, AZ_Z + gAZLift + 1.0);
    }
    return 1;
}

// ============================================================================
//  ЛІКАРНЯ
// ============================================================================
stock HospitalSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, HOSP_X, HOSP_Y, HOSP_Z);
    SetPlayerFacingAngle(playerid, HOSP_A);
    SetPlayerHealth(playerid, 100.0);
    SetPlayerArmour(playerid, 0.0);
    SendClientMessage(playerid, COLOR_YELLOW, "[Лікарня] Вас доставили до лікарні Всіх Святих. Медики надали допомогу, ви повністю одужали.");
    return 1;
}

// ============================================================================
//  ВИБІР МІСЦЯ СПАВНУ
// ============================================================================
stock ShowSpawnDialog(playerid)
{
    new list[160];
    format(list, sizeof list, "1. Вокзал (Стандартний спавн)");
    if(pInfo[playerid][pHouse] != NO_HOUSE) strcat(list, "\n2. Мій дім");
    if(pInfo[playerid][pAdmin] >= 1) strcat(list, "\nАдмін-зона");
    ShowPlayerDialog(playerid, DIALOG_SPAWN, DIALOG_STYLE_LIST, "Вибір місця спавну", list, "Обрати", "Вокзал");
    return 1;
}

// Телепорт в Адмін-зону: заморожуємо на 3 с, щоб встигла завантажитись колізія і гравець не провалився
stock AZTeleport(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, AZ_X, AZ_Y, AZ_Z + gAZLift + 1.0);
    SetCameraBehindPlayer(playerid);
    gAZFreeze[playerid] = true;
    TogglePlayerControllable(playerid, false);
    SetTimerEx("OnAZUnfreeze", 3000, false, "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public OnAZUnfreeze(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    gAZFreeze[playerid] = false;
    TogglePlayerControllable(playerid, true);
    return 1;
}

// Повертає 1, якщо гравця поставлено в дім / Адмін-зону
stock ApplySpawnChoice(playerid)
{
    if(pSpawnChoice[playerid] == 1 && pInfo[playerid][pHouse] != NO_HOUSE && House_QueueSpawn(playerid))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Ви з'явилися у своєму будинку.");
        return 1;
    }
    if(pSpawnChoice[playerid] == 2 && pInfo[playerid][pAdmin] >= 1)
    {
        AZTeleport(playerid);
        SendClientMessage(playerid, COLOR_YELLOW, "[Адмін-зона] Ви з'явилися в Адмін-зоні на даху хмарочоса.");
        return 1;
    }
    return 0;
}

stock SpawnAuthorized(playerid)
{
    LoadItems(playerid);
    pInfo[playerid][pHouse] = FindPlayerHouse(playerid);
    if(pInfo[playerid][pAdmin] >= 1)
    {
        pSpawnChoice[playerid] = -1;
        return ShowSpawnDialog(playerid);
    }
    // власник будинку одразу з'являється вдома
    pSpawnChoice[playerid] = (pInfo[playerid][pHouse] != NO_HOUSE) ? 1 : 0;
    return DoSpawn(playerid);
}

stock DoSpawn(playerid)
{
    SetSpawnInfo(playerid, NO_TEAM, pInfo[playerid][pSkin],
        SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);
    SpawnPlayer(playerid);
    return 1;
}

// ============================================================================
//  БЛОКУВАННЯ ПОВТОРНОГО СПРАЦЮВАННЯ ПІКАПІВ
// ============================================================================
stock BlockPickup(playerid, Float:x, Float:y, Float:z)
{
    g_PickBlock[playerid] = true;
    g_PickBlockPos[playerid][0] = x;
    g_PickBlockPos[playerid][1] = y;
    g_PickBlockPos[playerid][2] = z;
    return 1;
}

stock bool:IsPickBlocked(playerid, Float:x, Float:y, Float:z)
{
    return g_PickBlock[playerid] && g_PickBlockPos[playerid][0] == x
        && g_PickBlockPos[playerid][1] == y && g_PickBlockPos[playerid][2] == z;
}

public PickBlockGuard()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!g_PickBlock[i] || !IsPlayerConnected(i)) continue;
        if(!IsPlayerInRangeOfPoint(i, 1.8, g_PickBlockPos[i][0], g_PickBlockPos[i][1], g_PickBlockPos[i][2]))
            g_PickBlock[i] = false;
    }
    return 1;
}

// ============================================================================
//  РОБОТА ШАХТАРЯ
// ============================================================================
stock MineSetCheckpoint(playerid)
{
    DisablePlayerCheckpoint(playerid);
    new i = g_MineIdx[playerid];
    if(g_MineStage[playerid] == 1)
        SetPlayerCheckpoint(playerid, g_MinePos[i][0], g_MinePos[i][1], g_MinePos[i][2], 1.5);
    else if(g_MineStage[playerid] == 3)
        SetPlayerCheckpoint(playerid, POS_MINE_SELL, 1.5);
    return 1;
}

stock MineGivePick(playerid)
{
    SetPlayerAttachedObject(playerid, MINE_PICK_SLOT, MINE_PICK_MODEL, 6, 0.08, 0.03, 0.0, 0.0, -90.0, 0.0, 1.0, 1.0, 1.0);
    return 1;
}

stock MineNextPoint(playerid)
{
    g_MineStage[playerid] = 1;
    g_MineIdx[playerid] = random(MINE_POINTS);
    MineGivePick(playerid);
    MineSetCheckpoint(playerid);
    return SendClientMessage(playerid, COLOR_YELLOW, "[Кар'єр] Ідіть до червоної мітки, щоб добувати руду.");
}

stock MineStart(playerid)
{
    SetPlayerSkin(playerid, MINE_SKIN);
    ApplyAnimation(playerid, "BASEBALL", "null", 4.1, false, false, false, false, 0); // підвантаження бібліотеки
    SendClientMessage(playerid, COLOR_GREEN, "[Кар'єр] Зміну розпочато. Вам видано форму та кірку. Завершити: /quitjob.");
    return MineNextPoint(playerid);
}

stock MineStop(playerid)
{
    if(!g_MineStage[playerid]) return 0;
    if(g_MineTimer[playerid])
    {
        KillTimer(g_MineTimer[playerid]);
        g_MineTimer[playerid] = 0;
    }
    if(g_MineStage[playerid] == 2)
    {
        TogglePlayerControllable(playerid, true);
        ClearAnimations(playerid);
    }
    g_MineStage[playerid] = 0;
    DisablePlayerCheckpoint(playerid);
    RemovePlayerAttachedObject(playerid, MINE_PICK_SLOT);
    RemovePlayerAttachedObject(playerid, MINE_ORE_SLOT);
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
    return 1;
}

// Повертає 1, якщо чекпоінт належить роботі шахтаря
stock MineCheckpoint(playerid)
{
    new i = g_MineIdx[playerid];
    if(g_MineStage[playerid] == 1 && IsPlayerInRangeOfPoint(playerid, 3.0, g_MinePos[i][0], g_MinePos[i][1], g_MinePos[i][2]))
    {
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return 1;
        DisablePlayerCheckpoint(playerid);
        g_MineStage[playerid] = 2;
        TogglePlayerControllable(playerid, false);
        ApplyAnimation(playerid, "BASEBALL", "Bat_4", 4.1, true, false, false, false, 0);
        GameTextForPlayer(playerid, "~y~...", MINE_TIME, 3);
        g_MineTimer[playerid] = SetTimerEx("OnMineDone", MINE_TIME, false, "dd", playerid, pInfo[playerid][pSession]);
        return 1;
    }
    if(g_MineStage[playerid] == 3 && IsPlayerInRangeOfPoint(playerid, 3.0, POS_MINE_SELL))
    {
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return 1;
        RemovePlayerAttachedObject(playerid, MINE_ORE_SLOT);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        AddMoney(playerid, MINE_PAY);
        SavePlayer(playerid);
        SendClientMessage(playerid, COLOR_GREEN, "[Кар'єр] Руду здано. Виплата: {FFFFFF}+$180{33CC33}.");
        MineNextPoint(playerid);
        return 1;
    }
    return 0;
}

public OnMineDone(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    g_MineTimer[playerid] = 0;
    if(g_MineStage[playerid] != 2) return 1;

    TogglePlayerControllable(playerid, true);
    ClearAnimations(playerid);
    RemovePlayerAttachedObject(playerid, MINE_PICK_SLOT);
    SetPlayerAttachedObject(playerid, MINE_ORE_SLOT, MINE_ORE_MODEL, 6, 0.05, 0.15, -0.20, 0.0, 0.0, 0.0, 0.45, 0.45, 0.45);
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
    g_MineStage[playerid] = 3;
    QuestAdd(playerid, 4);
    MineSetCheckpoint(playerid);
    return SendClientMessage(playerid, COLOR_YELLOW, "[Кар'єр] Руду добуто. Віднесіть її до точки здачі.");
}

stock MinePickup(playerid, pickupid)
{
    if(pickupid != g_PickMine) return 0;
    if(IsPlayerInAnyVehicle(playerid) || IsPickBlocked(playerid, POS_MINE_WEAR)) return 1;
    BlockPickup(playerid, POS_MINE_WEAR);

    if(g_MineStage[playerid])
        ShowPlayerDialog(playerid, DIALOG_MINE, DIALOG_STYLE_MSGBOX, "Кар'єр | Роздягальня",
            "{FFFFFF}Завершити зміну шахтаря та переодягнутися?", "Завершити", "Скасувати");
    else
        ShowPlayerDialog(playerid, DIALOG_MINE, DIALOG_STYLE_MSGBOX, "Кар'єр | Роздягальня",
            "{FFFFFF}Почати зміну шахтаря?\n\nОплата: {33CC33}$180{FFFFFF} за кожну здану руду.", "Почати", "Скасувати");
    return 1;
}

stock MineDialog(playerid, response)
{
    if(!response || !IsPlayerInRangeOfPoint(playerid, 4.0, POS_MINE_WEAR)) return 1;
    if(g_MineStage[playerid])
    {
        MineStop(playerid);
        return SendClientMessage(playerid, COLOR_GREEN, "[Кар'єр] Зміну завершено. Ви повернули свій одяг.");
    }
    if(pInfo[playerid][pWorking] || g_BusSuit[playerid] || pFracDuty[playerid] || g_TruckSuit[playerid] || gJob[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Кар'єр] Спершу завершіть іншу роботу або службу.");
    return MineStart(playerid);
}

// ============================================================================
//  БІЗНЕСИ: ЗАВАНТАЖЕННЯ ТА ВІЗУАЛ
// ============================================================================
stock FormatSum(amount, dest[], len)
{
    if(amount >= 1000000) format(dest, len, "%d %03d %03d", amount / 1000000, (amount / 1000) % 1000, amount % 1000);
    else if(amount >= 1000) format(dest, len, "%d %03d", amount / 1000, amount % 1000);
    else format(dest, len, "%d", amount);
    return 1;
}

stock bool:IsBizFree(b)
{
    return !strcmp(gBiz[b][bOwner], "None", false);
}

stock bool:IsBizOwner(playerid, b)
{
    new name[MAX_PLAYER_NAME + 1];
    GetPlayerName(playerid, name, sizeof name);
    return !IsBizFree(b) && !strcmp(gBiz[b][bOwner], name, false);
}

stock BizRefreshLabel(b)
{
    new text[192], sum[16];
    if(IsBizFree(b))
    {
        FormatSum(gBiz[b][bPrice], sum, sizeof sum);
        format(text, sizeof text, "{FFD700}%s\n{33CC33}Продається: %s грн\n{FFFFFF}Станьте на пікап", gBiz[b][bName], sum);
    }
    else format(text, sizeof text, "{FFD700}%s\n{FFFFFF}Власник: {33CC33}%s\n{FFFFFF}Станьте на пікап", gBiz[b][bName], gBiz[b][bOwner]);
    Update3DTextLabelText(gBiz[b][bLabel], COLOR_WHITE, text);
    // Піктограма будинку: зелена - вільний, інша - куплений
    DestroyPickup(gBiz[b][bDoorPick]);
    gBiz[b][bDoorPick] = CreatePickup(IsBizFree(b) ? BIZ_PICK_FREE : BIZ_PICK_BUSY, 1, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2], 0);
    return 1;
}

stock CreateMarketAndMine()
{
    Biz_InitKits();
    g_PickMine = CreatePickup(1275, 1, POS_MINE_WEAR, 0);
    Create3DTextLabel("{FFD700}Кар'єр\n{FFFFFF}Роздягальня шахтаря", COLOR_WHITE, 587.35, 875.47, -41.59, 18.0, 0, 0);
    Create3DTextLabel("{FFD700}Здача руди", COLOR_WHITE, 648.57, 864.33, -41.53, 15.0, 0, 0);

    for(new b = 0; b < BIZ_COUNT; b++)
    {
        new vw = BIZ_VW + b;
        gBiz[b][bID] = BIZ_DB_FIRST + b;
        format(gBiz[b][bName], 48, "%s", g_BizName[b]);
        format(gBiz[b][bOwner], MAX_PLAYER_NAME + 1, "None");
        gBiz[b][bPrice] = BIZ_PRICE;
        gBiz[b][bBank] = 0;

        gBiz[b][bDoorPick] = CreatePickup(BIZ_PICK_FREE, 1, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2], 0);
        gBiz[b][bLabel] = Create3DTextLabel(" ", COLOR_WHITE, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2] + 0.9, 18.0, 0, 0);
        gBiz[b][bExitPick] = CreatePickup(1318, 1, g_BizExit[b][0], g_BizExit[b][1], g_BizExit[b][2], vw);
        Create3DTextLabel("Вихід", COLOR_YELLOW, g_BizExit[b][0], g_BizExit[b][1], g_BizExit[b][2] + 0.8, 8.0, vw, 0);
        gBiz[b][bCashPick] = CreatePickup(1274, 1, g_BizCash[b][0], g_BizCash[b][1], g_BizCash[b][2], vw);
        Create3DTextLabel("{33CC33}Каса\n{FFFFFF}Товари", COLOR_WHITE, g_BizCash[b][0], g_BizCash[b][1], g_BizCash[b][2] + 0.8, 12.0, vw, 0);
        BizRefreshLabel(b);
    }
    SetTimer("PickBlockGuard", 500, true);
    return 1;
}

stock LoadBusinesses()
{
    mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `businesses` (`id` INT NOT NULL PRIMARY KEY, `name` VARCHAR(48) NOT NULL, `owner` VARCHAR(24) NOT NULL DEFAULT 'None', `price` INT NOT NULL DEFAULT 1000000, `bank` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=cp1251");
    // Старі бізнеси (ID 1-7): власникам повертається 1 000 000 грн + каса, записи видаляються
    mysql_tquery(g_SQL, "UPDATE `accounts` a JOIN `businesses` b ON a.`name` = b.`owner` SET a.`money` = a.`money` + b.`price` + b.`bank` WHERE b.`id` < 11 AND b.`owner` <> 'None'");
    mysql_tquery(g_SQL, "DELETE FROM `businesses` WHERE `id` < 11");
    new query[256];
    for(new b = 0; b < BIZ_COUNT; b++)
    {
        mysql_format(g_SQL, query, sizeof query,
            "INSERT IGNORE INTO `businesses` (`id`, `name`, `owner`, `price`, `bank`) VALUES (%d, '%e', 'None', %d, 0)",
            BIZ_DB_FIRST + b, g_BizName[b], BIZ_PRICE);
        mysql_tquery(g_SQL, query);
    }
    mysql_format(g_SQL, query, sizeof query, "SELECT `id`, `name`, `owner`, `price`, `bank` FROM `businesses` WHERE `id` BETWEEN %d AND %d", BIZ_DB_FIRST, BIZ_DB_FIRST + BIZ_COUNT - 1);
    mysql_tquery(g_SQL, query, "OnBusinessesLoaded");

    // Колонки для куплених речей (повторний запуск лише запише безпечну помилку в лог)
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `phone` INT NOT NULL DEFAULT 0, ADD COLUMN `radio` INT NOT NULL DEFAULT 0, ADD COLUMN `canister` INT NOT NULL DEFAULT 0, ADD COLUMN `repairkit` INT NOT NULL DEFAULT 0, ADD COLUMN `gift` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `acc3` INT NOT NULL DEFAULT 0, ADD COLUMN `acc4` INT NOT NULL DEFAULT 0, ADD COLUMN `acc5` INT NOT NULL DEFAULT 0, ADD COLUMN `acc6` INT NOT NULL DEFAULT 0, ADD COLUMN `acc7` INT NOT NULL DEFAULT 0, ADD COLUMN `acc8` INT NOT NULL DEFAULT 0, ADD COLUMN `acc9` INT NOT NULL DEFAULT 0");
    return 1;
}

public OnBusinessesLoaded()
{
    new rows, id, b, found;
    cache_get_row_count(rows);
    for(new i = 0; i < rows; i++)
    {
        cache_get_value_name_int(i, "id", id);
        b = -1;
        b = id - BIZ_DB_FIRST;
        if(b < 0 || b >= BIZ_COUNT) b = -1;
        if(b == -1) continue;
        found++;
        cache_get_value_name(i, "name", gBiz[b][bName], 48);
        cache_get_value_name(i, "owner", gBiz[b][bOwner], MAX_PLAYER_NAME + 1);
        cache_get_value_name_int(i, "price", gBiz[b][bPrice]);
        cache_get_value_name_int(i, "bank", gBiz[b][bBank]);
        BizRefreshLabel(b);
    }
    gBizLoaded = (found == BIZ_COUNT);
    printf("[Бізнеси] Завантажено: %d", rows);
    return 1;
}

stock SaveBusiness(b)
{
    new query[192];
    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `businesses` SET `owner` = '%e', `bank` = %d WHERE `id` = %d LIMIT 1",
        gBiz[b][bOwner], gBiz[b][bBank], gBiz[b][bID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

// ============================================================================
//  РЕЧІ ТА АКСЕСУАРИ ГРАВЦЯ
// ============================================================================
stock LoadItems(playerid)
{
    new query[256];
    mysql_format(g_SQL, query, sizeof query,
        "SELECT `phone`, `radio`, `canister`, `repairkit`, `gift`, `acc3`, `acc4`, `acc5`, `acc6`, `acc7`, `acc8`, `acc9`, `residence` FROM `accounts` WHERE `id` = %d LIMIT 1",
        pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query, "OnItemsLoaded", "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public OnItemsLoaded(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    new rows, column[8];
    cache_get_row_count(rows);
    if(!rows) return 1;

    cache_get_value_name_int(0, "phone", pPhone[playerid]);
    cache_get_value_name_int(0, "radio", pRadio[playerid]);
    cache_get_value_name_int(0, "canister", pCanister[playerid]);
    cache_get_value_name_int(0, "repairkit", pRepairKit[playerid]);
    cache_get_value_name_int(0, "gift", pGift[playerid]);
    for(new i = 0; i < ACC_SLOTS; i++)
    {
        format(column, sizeof column, "acc%d", ACC_FIRST_SLOT + i);
        cache_get_value_name_int(0, column, pAcc[playerid][i]);
        if(pAcc[playerid][i] < 0 || pAcc[playerid][i] > sizeof g_Goods) pAcc[playerid][i] = 0;
    }
    cache_get_value_name_int(0, "residence", pResidence[playerid]);
    if(pResidence[playerid] < 0 || pResidence[playerid] > 4) pResidence[playerid] = 0;
    pItemsLoaded[playerid] = true;
    ApplyAccessories(playerid);
    MigrateAccessories(playerid);
    return 1;
}

// Аксесуари, куплені до оновлення (acc3..acc9), переносяться в інвентар і лишаються одягненими
stock MigrateAccessories(playerid)
{
    if(!pItemsLoaded[playerid] || !Inv_IsReady(playerid)) return 0;
    new bool:changed = false;
    for(new i = 0; i < ACC_SLOTS; i++)
    {
        new g = pAcc[playerid][i] - 1;
        if(g < 0 || g >= sizeof g_Goods || g_Goods[g][gdType] != GT_ATTACH) continue;
        new item = Inv_ItemByModel(g_Goods[g][gdValue]);
        if(!item) continue;
        if(!GetPlayerItemAmount(playerid, item) && !GivePlayerItem(playerid, item, 1)) continue;
        RemovePlayerAttachedObject(playerid, g_Goods[g][gdSlot]);
        pAcc[playerid][i] = 0;
        changed = true;

        for(new s = 0; s < INV_SLOTS; s++)
        {
            if(gPlayerInv[playerid][s][0] != item) continue;
            if(gInvWorn[playerid][gInvAccEq[Inv_AccIndex(item)]] == 0) Inv_Equip(playerid, s);
            break;
        }
    }
    if(changed) SaveItems(playerid);
    Inv_ApplyWorn(playerid);
    return 1;
}

// Паспорт і права в інвентарі відповідають даним акаунта
stock SyncDocuments(playerid)
{
    if(!Inv_IsReady(playerid)) return 0;
    if(pInfo[playerid][pPassport] && !GetPlayerItemAmount(playerid, INV_ITEM_PASSPORT))
        GivePlayerItem(playerid, INV_ITEM_PASSPORT, 1);
    else if(!pInfo[playerid][pPassport])
        TakePlayerItem(playerid, INV_ITEM_PASSPORT, GetPlayerItemAmount(playerid, INV_ITEM_PASSPORT));

    if(pInfo[playerid][pLicense] && !GetPlayerItemAmount(playerid, INV_ITEM_LICENSE))
        GivePlayerItem(playerid, INV_ITEM_LICENSE, 1);
    else if(!pInfo[playerid][pLicense])
        TakePlayerItem(playerid, INV_ITEM_LICENSE, GetPlayerItemAmount(playerid, INV_ITEM_LICENSE));
    return 1;
}

forward OnPlayerInventoryReady(playerid);
public OnPlayerInventoryReady(playerid)
{
    SyncDocuments(playerid);
    MigrateAccessories(playerid);
    return 1;
}

stock SaveItems(playerid)
{
    if(!pItemsLoaded[playerid]) return 0;
    new query[512];
    mysql_format(g_SQL, query, sizeof query,
        "UPDATE `accounts` SET `phone` = %d, `radio` = %d, `canister` = %d, `repairkit` = %d, `gift` = %d, `acc3` = %d, `acc4` = %d, `acc5` = %d, `acc6` = %d, `acc7` = %d, `acc8` = %d, `acc9` = %d WHERE `id` = %d LIMIT 1",
        pPhone[playerid], pRadio[playerid], pCanister[playerid], pRepairKit[playerid], pGift[playerid],
        pAcc[playerid][0], pAcc[playerid][1], pAcc[playerid][2], pAcc[playerid][3], pAcc[playerid][4],
        pAcc[playerid][5], pAcc[playerid][6], pInfo[playerid][pID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock AttachGood(playerid, g)
{
    SetPlayerAttachedObject(playerid, g_Goods[g][gdSlot], g_Goods[g][gdValue], g_Goods[g][gdBone],
        g_Goods[g][gdOff][0], g_Goods[g][gdOff][1], g_Goods[g][gdOff][2],
        g_Goods[g][gdRot][0], g_Goods[g][gdRot][1], g_Goods[g][gdRot][2],
        g_Goods[g][gdScale], g_Goods[g][gdScale], g_Goods[g][gdScale]);
    return 1;
}

stock ApplyAccessories(playerid)
{
    for(new i = 0; i < ACC_SLOTS; i++)
    {
        new g = pAcc[playerid][i] - 1;
        if(g >= 0 && g < sizeof g_Goods && g_Goods[g][gdType] == GT_ATTACH) AttachGood(playerid, g);
    }
    return 1;
}

// ============================================================================
//  БІЗНЕСИ: ПІКАПИ, МЕНЮ, ПОКУПКИ
// ============================================================================
stock ShowBizDoor(playerid, b)
{
    new list[128], sum[16];
    format(list, sizeof list, "Увійти всередину");
    if(IsBizFree(b))
    {
        FormatSum(gBiz[b][bPrice], sum, sizeof sum);
        format(list, sizeof list, "Увійти всередину\n{33CC33}Купити бізнес за %s грн", sum);
    }
    g_BizSel[playerid] = b;
    ShowPlayerDialog(playerid, DIALOG_BIZ_DOOR, DIALOG_STYLE_LIST, gBiz[b][bName], list, "Обрати", "Закрити");
    return 1;
}

stock ShowBizShop(playerid, b)
{
    new list[768], line[96], sum[16];
    for(new g = 0; g < sizeof g_Goods; g++)
    {
        if(g_Goods[g][gdShop] != g_BizShop[b]) continue;
        FormatSum(g_Goods[g][gdPrice], sum, sizeof sum);
        format(line, sizeof line, "%s - {33CC33}%s грн\n", g_Goods[g][gdName], sum);
        strcat(list, line);
    }
    if(IsBizOwner(playerid, b)) strcat(list, "{FFD700}Керування бізнесом");
    g_BizSel[playerid] = b;
    ShowPlayerDialog(playerid, DIALOG_BIZ_SHOP, DIALOG_STYLE_LIST, gBiz[b][bName], list, "Купити", "Закрити");
    return 1;
}

stock ShowBizManage(playerid, b)
{
    new list[192], bank[16], price[16];
    FormatSum(gBiz[b][bBank], bank, sizeof bank);
    FormatSum(BIZ_SELL_PRICE, price, sizeof price);
    format(list, sizeof list, "Зняти гроші з каси (%s грн)\nПродати бізнес державі за %s грн", bank, price);
    g_BizSel[playerid] = b;
    ShowPlayerDialog(playerid, DIALOG_BIZ_MANAGE, DIALOG_STYLE_LIST, "Керування бізнесом", list, "Обрати", "Назад");
    return 1;
}

stock BizPickup(playerid, pickupid)
{
    for(new b = 0; b < BIZ_COUNT; b++)
    {
        new kind = 0;
        if(pickupid == gBiz[b][bDoorPick]) kind = 1;
        else if(pickupid == gBiz[b][bExitPick]) kind = 2;
        else if(pickupid == gBiz[b][bCashPick]) kind = 3;
        if(!kind) continue;

        if(IsPlayerInAnyVehicle(playerid) || GetTickCount() - pInfo[playerid][pPickTick] < 1500) return 1;

        if(kind == 1)
        {
            if(IsPickBlocked(playerid, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2])) return 1;
            if(!gBizLoaded) return SendClientMessage(playerid, COLOR_RED, "[Бізнес] Дані ще завантажуються з бази.");
            BlockPickup(playerid, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2]);
            ShowBizDoor(playerid, b);
        }
        else if(kind == 2)
        {
            pInfo[playerid][pPickTick] = GetTickCount();
            BlockPickup(playerid, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2]);
            SetPlayerInterior(playerid, 0);
            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerPos(playerid, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2]);
            SetCameraBehindPlayer(playerid);
        }
        else
        {
            if(IsPickBlocked(playerid, g_BizCash[b][0], g_BizCash[b][1], g_BizCash[b][2])) return 1;
            BlockPickup(playerid, g_BizCash[b][0], g_BizCash[b][1], g_BizCash[b][2]);
            ShowBizShop(playerid, b);
        }
        return 1;
    }
    return 0;
}

stock BizBuyGood(playerid, b, g)
{
    new price = g_Goods[g][gdPrice], type = g_Goods[g][gdType], value = g_Goods[g][gdValue];
    new Float:hp, msg[144];

    if(pInfo[playerid][pMoney] < price)
        return SendClientMessage(playerid, COLOR_RED, "[Магазин] Недостатньо коштів.");
    if(!pItemsLoaded[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Магазин] Ваші речі ще завантажуються, спробуйте за мить.");

    switch(type)
    {
        case GT_ATTACH:
        {
            new item = Inv_ItemByModel(value);
            if(!item) return SendClientMessage(playerid, COLOR_RED, "[Магазин] Цей товар тимчасово недоступний.");
            if(GetPlayerItemAmount(playerid, item))
                return SendClientMessage(playerid, COLOR_RED, "[Магазин] У вас вже є цей аксесуар.");
            if(!GivePlayerItem(playerid, item, 1)) return 1;    // не видано - гроші не знімаються
            SendClientMessage(playerid, COLOR_YELLOW, "[Магазин] Щоб одягнути аксесуар, відкрийте /inv і натисніть на нього.");
        }
        case GT_SKIN:
        {
            if(pInfo[playerid][pWorking] || g_MineStage[playerid] || g_BusSuit[playerid] || pFracDuty[playerid] || g_TruckSuit[playerid])
                return SendClientMessage(playerid, COLOR_RED, "[Магазин] Спершу завершіть роботу або службу.");
            if(pInfo[playerid][pSkin] == value) return SendClientMessage(playerid, COLOR_RED, "[Магазин] Ви вже носите цей одяг.");
            pInfo[playerid][pSkin] = value;
            SetPlayerSkin(playerid, value);
            ApplyAccessories(playerid);
            Inv_ApplyWorn(playerid);
        }
        case GT_HEAL:
        {
            GetPlayerHealth(playerid, hp);
            if(hp >= 100.0) return SendClientMessage(playerid, COLOR_RED, "[Магазин] Ваше здоров'я вже повне.");
            hp += float(value);
            if(hp > 100.0) hp = 100.0;
            SetPlayerHealth(playerid, hp);
        }
        case GT_CANISTER:
        {
            if(pCanister[playerid] >= CANISTER_MAX) return SendClientMessage(playerid, COLOR_RED, "[Магазин] Більше каністр не вміститься.");
            pCanister[playerid]++;
        }
        case GT_REPAIR:
        {
            if(pRepairKit[playerid] >= CANISTER_MAX) return SendClientMessage(playerid, COLOR_RED, "[Магазин] Більше ремкомплектів не вміститься.");
            pRepairKit[playerid]++;
        }
        case GT_PHONE:
        {
            if(pPhone[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Магазин] У вас вже є смартфон.");
            pPhone[playerid] = 1;
        }
        case GT_RADIO:
        {
            if(pRadio[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Магазин] У вас вже є рація.");
            pRadio[playerid] = 1;
        }
        case GT_GIFT: pGift[playerid]++;
        case GT_WEAPON:
        {
            if(value == 43) GivePlayerWeapon(playerid, WEAPON_CAMERA, 36);
            else GivePlayerWeapon(playerid, WEAPON_FLOWER, 1);
        }
    }

    AddMoney(playerid, -price);
    if(gBiz[b][bBank] <= MAX_TOTAL_MONEY - price) gBiz[b][bBank] += price;
    SaveBusiness(b);
    SavePlayer(playerid);
    SaveItems(playerid);

    format(msg, sizeof msg, "[Магазин] Куплено: {FFFFFF}%s{33CC33} за {FFFFFF}%d грн{33CC33}.", g_Goods[g][gdName], price);
    return SendClientMessage(playerid, COLOR_GREEN, msg);
}

stock BizDialog(playerid, dialogid, response, listitem)
{
    new b = g_BizSel[playerid];
    if(b < 0 || b >= BIZ_COUNT || !gBizLoaded) return 1;

    // Біля дверей чи біля каси саме цього бізнесу
    if(dialogid == DIALOG_BIZ_DOOR || dialogid == DIALOG_BIZ_BUY)
    {
        if(GetPlayerVirtualWorld(playerid) != 0 || !IsPlayerInRangeOfPoint(playerid, 5.0, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2])) return 1;
    }
    else if(GetPlayerVirtualWorld(playerid) != BIZ_VW + b || !IsPlayerInRangeOfPoint(playerid, 6.0, g_BizCash[b][0], g_BizCash[b][1], g_BizCash[b][2])) return 1;

    new msg[192], sum[16];
    switch(dialogid)
    {
        case DIALOG_BIZ_DOOR:
        {
            if(!response) return 1;
            if(listitem == 0)
            {
                pInfo[playerid][pPickTick] = GetTickCount();
                SetPlayerInterior(playerid, g_BizInt[b]);
                SetPlayerVirtualWorld(playerid, BIZ_VW + b);
                SetPlayerPos(playerid, g_BizIn[b][0], g_BizIn[b][1], g_BizIn[b][2]);
                SetCameraBehindPlayer(playerid);
                return 1;
            }
            if(listitem == 1 && IsBizFree(b))
            {
                FormatSum(gBiz[b][bPrice], sum, sizeof sum);
                format(msg, sizeof msg, "{FFFFFF}Купити бізнес {FFD700}%s{FFFFFF} за {33CC33}%s грн{FFFFFF}?", gBiz[b][bName], sum);
                ShowPlayerDialog(playerid, DIALOG_BIZ_BUY, DIALOG_STYLE_MSGBOX, "Купівля бізнесу", msg, "Купити", "Скасувати");
            }
            return 1;
        }
        case DIALOG_BIZ_BUY:
        {
            if(!response) return 1;
            if(!IsBizFree(b)) return SendClientMessage(playerid, COLOR_RED, "[Бізнес] Цей бізнес вже куплений.");
            if(pInfo[playerid][pMoney] < gBiz[b][bPrice]) return SendClientMessage(playerid, COLOR_RED, "[Бізнес] Недостатньо коштів.");

            AddMoney(playerid, -gBiz[b][bPrice]);
            GetPlayerName(playerid, gBiz[b][bOwner], MAX_PLAYER_NAME + 1);
            gBiz[b][bBank] = 0;
            SaveBusiness(b);
            SavePlayer(playerid);
            BizRefreshLabel(b);
            return SendClientMessage(playerid, COLOR_GREEN, "[Бізнес] Вітаємо з покупкою! Керування бізнесом - на касі всередині.");
        }
        case DIALOG_BIZ_SHOP:
        {
            if(!response) return 1;
            new n = 0;
            for(new g = 0; g < sizeof g_Goods; g++)
            {
                if(g_Goods[g][gdShop] != g_BizShop[b]) continue;
                if(n == listitem)
                {
                    BizBuyGood(playerid, b, g);
                    return ShowBizShop(playerid, b);
                }
                n++;
            }
            if(listitem == n && IsBizOwner(playerid, b)) return ShowBizManage(playerid, b);
            return 1;
        }
        case DIALOG_BIZ_MANAGE:
        {
            if(!response) return ShowBizShop(playerid, b);
            if(!IsBizOwner(playerid, b)) return 1;
            if(listitem == 0)
            {
                new amount = gBiz[b][bBank];
                if(amount > MAX_TOTAL_MONEY - pInfo[playerid][pMoney]) amount = MAX_TOTAL_MONEY - pInfo[playerid][pMoney];
                if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "[Бізнес] Знімати нічого.");
                gBiz[b][bBank] -= amount;
                AddMoney(playerid, amount);
                SaveBusiness(b);
                SavePlayer(playerid);
                format(msg, sizeof msg, "[Бізнес] З каси знято {FFFFFF}%d грн{33CC33}.", amount);
                return SendClientMessage(playerid, COLOR_GREEN, msg);
            }
            ShowPlayerDialog(playerid, DIALOG_BIZ_SELL, DIALOG_STYLE_MSGBOX, "Продаж бізнесу",
                "{FFFFFF}Продати бізнес державі за {33CC33}500 000 грн{FFFFFF}?\nЗалишок у касі теж буде видано вам.", "Продати", "Скасувати");
            return 1;
        }
        case DIALOG_BIZ_SELL:
        {
            if(!response || !IsBizOwner(playerid, b)) return 1;
            if(gBiz[b][bBank] > MAX_TOTAL_MONEY - BIZ_SELL_PRICE - pInfo[playerid][pMoney])
                return SendClientMessage(playerid, COLOR_RED, "[Бізнес] Перевищено ліміт готівки.");

            new total = BIZ_SELL_PRICE + gBiz[b][bBank];
            AddMoney(playerid, total);
            format(gBiz[b][bOwner], MAX_PLAYER_NAME + 1, "None");
            gBiz[b][bBank] = 0;
            SaveBusiness(b);
            SavePlayer(playerid);
            BizRefreshLabel(b);
            format(msg, sizeof msg, "[Бізнес] Бізнес продано державі. Отримано {FFFFFF}%d грн{33CC33}.", total);
            return SendClientMessage(playerid, COLOR_GREEN, msg);
        }
    }
    return 1;
}

// ============================================================================
//  РОБОТА ДАЛЕКОБІЙНИКА
// ============================================================================
stock TruckSetCheckpoint(playerid)
{
    if(!g_TruckStage[playerid]) return 0;
    DisablePlayerCheckpoint(playerid);
    if(g_TruckStage[playerid] == 1) SetPlayerCheckpoint(playerid, POS_TRUCK_BASE, 7.0);
    else
    {
        new i = g_TruckPoint[playerid];
        SetPlayerCheckpoint(playerid, g_TruckDest[i][0], g_TruckDest[i][1], g_TruckDest[i][2], 8.0);
    }
    return 1;
}

// Зупиняє таймер і видаляє причіп
stock TruckDropCargo(playerid)
{
    if(g_TruckTimer[playerid])
    {
        KillTimer(g_TruckTimer[playerid]);
        g_TruckTimer[playerid] = 0;
    }
    if(g_TruckTrailer[playerid])
    {
        DestroyVehicle(g_TruckTrailer[playerid]);
        g_TruckTrailer[playerid] = 0;
    }
    g_TruckLeft[playerid] = 0;
    return 1;
}

// Повне скасування оренди: фура, причіп, таймер, мітка
stock TruckClear(playerid)
{
    TruckDropCargo(playerid);
    if(g_TruckStage[playerid]) DisablePlayerCheckpoint(playerid);
    g_TruckStage[playerid] = 0;
    g_TruckSuit[playerid] = false;      // оренду завершено - зміна теж
    if(g_TruckVeh[playerid])
    {
        DestroyVehicle(g_TruckVeh[playerid]);
        g_TruckVeh[playerid] = 0;
    }
    return 1;
}

// Завершення зміни: повертає звичайний скін
stock TruckStop(playerid)
{
    if(!g_TruckSuit[playerid]) return 0;
    TruckClear(playerid);
    return 1;
}

// Рейс скасовано, фура лишається: можна їхати за новим причепом
stock TruckFailTrip(playerid, const reason[])
{
    TruckDropCargo(playerid);
    g_TruckStage[playerid] = 1;
    TruckSetCheckpoint(playerid);
    return SendClientMessage(playerid, COLOR_RED, reason);
}

stock TruckTrailerDied(vehicleid)
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || g_TruckTrailer[i] != vehicleid || vehicleid <= 0) continue;
        TruckFailTrip(i, "[Далекобійник] Причіп знищено. Рейс скасовано, поверніться за новим.");
        return 1;
    }
    return 0;
}

stock bool:IsInOwnTruck(playerid)
{
    return g_TruckVeh[playerid] && GetPlayerState(playerid) == PLAYER_STATE_DRIVER
        && GetPlayerVehicleID(playerid) == g_TruckVeh[playerid];
}

// Чи немає жодного транспорту в радіусі radius метрів від точки
stock bool:IsTruckSpotFree(Float:x, Float:y, Float:z, Float:radius)
{
    for(new v = 1; v <= MAX_VEHICLES; v++)
    {
        if(GetVehicleModel(v) == 0) continue;
        if(GetVehicleDistanceFromPoint(v, x, y, z) < radius) return false;
    }
    return true;
}

stock ShowTruckCargo(playerid)
{
    return ShowPlayerDialog(playerid, DIALOG_TRUCK_CARGO, DIALOG_STYLE_LIST, "Вибір вантажу",
        "1. Продукти ($3500)\n2. Будівельні матеріали ($4000)\n3. Паливо та запчастини ($4500)", "Обрати", "Скасувати");
}

stock TruckRent(playerid)
{
    if(g_TruckVeh[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] У вас вже є орендована фура.");
    if(pInfo[playerid][pWorking] || g_MineStage[playerid] || g_BusSuit[playerid] || pFracDuty[playerid] || gJob[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Спершу завершіть іншу роботу або службу.");
    if(!pInfo[playerid][pLicense])
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Для оренди фури потрібні водійські права.");
    if(pInfo[playerid][pMoney] < PRICE_TRUCK)
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Недостатньо коштів. Оренда коштує 2000 грн.");
    if(!IsTruckSpotFree(TRUCK_SPAWN_X, TRUCK_SPAWN_Y, TRUCK_SPAWN_Z, TRUCK_FREE_RADIUS))
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Місце видачі зайняте, зачекайте.");

    new veh = CreateVehicle(TRUCK_MODEL, TRUCK_SPAWN_X, TRUCK_SPAWN_Y, TRUCK_SPAWN_Z + TRUCK_SPAWN_LIFT, TRUCK_SPAWN_A, 1, 1, -1);
    if(veh == INVALID_VEHICLE_ID || veh == 0)
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Не вдалося створити фуру.");

    AddMoney(playerid, -PRICE_TRUCK);
    SavePlayer(playerid);
    g_TruckSuit[playerid] = true;
    g_TruckVeh[playerid] = veh;
    g_TruckStage[playerid] = 1;
    PutPlayerInVehicle(playerid, veh, 0);
    SendClientMessage(playerid, COLOR_GREEN, "[Далекобійник] Фуру орендовано. Оберіть вантаж (повторно: /cargo). Завершити: /quitjob.");
    return ShowTruckCargo(playerid);
}

CMD:cargo(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    if(g_TruckStage[playerid] != 1 || !IsInOwnTruck(playerid) || !IsPlayerInRangeOfPoint(playerid, 20.0, POS_TRUCK_BASE))
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Вантаж обирають на базі, за кермом своєї фури без причепа.");
    return ShowTruckCargo(playerid);
}

stock TruckTakeTrailer(playerid)
{
    new Float:x, Float:y, Float:z, Float:a;
    GetVehiclePos(g_TruckVeh[playerid], x, y, z);
    GetVehicleZAngle(g_TruckVeh[playerid], a);

    // Причіп з'являється строго позаду тягача з підйомом по Z
    new trailer = CreateVehicle(TRAILER_MODEL, x - TRUCK_TRAILER_DIST * floatsin(-a, degrees), y - TRUCK_TRAILER_DIST * floatcos(-a, degrees), z + TRUCK_TRAILER_LIFT, a, 1, 1, -1);
    if(trailer == INVALID_VEHICLE_ID || trailer == 0)
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Не вдалося створити причіп. Спробуйте ще раз: /cargo");

    g_TruckTrailer[playerid] = trailer;
    g_TruckStage[playerid] = 2;
    g_TruckPoint[playerid] = random(TRUCK_POINTS);
    g_TruckLeft[playerid] = TRUCK_TIME;
    // Зчеплення - не в тому ж кадрі, а через короткий таймер, щоб фізика не підкидала фуру
    SetTimerEx("OnTruckAttach", TRUCK_ATTACH_DELAY, false, "ddd", playerid, pInfo[playerid][pSession], trailer);
    // Страхувальна повторна спроба (спрацює лише якщо причіп ще не зчеплено)
    SetTimerEx("OnTruckAttach", 800, false, "ddd", playerid, pInfo[playerid][pSession], trailer);
    g_TruckTimer[playerid] = SetTimerEx("OnTruckTick", 1000, true, "dd", playerid, pInfo[playerid][pSession]);
    TruckSetCheckpoint(playerid);
    GameTextForPlayer(playerid, "~y~10:00", 3000, 4);
    return SendClientMessage(playerid, COLOR_GREEN, "[Далекобійник] Причіп завантажено. У вас 10 хвилин, щоб доставити вантаж на червону мітку.");
}

public OnTruckAttach(playerid, session, trailerid)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    if(g_TruckStage[playerid] != 2 || g_TruckTrailer[playerid] != trailerid) return 1;
    new vehid = g_TruckVeh[playerid];
    if(!vehid) return 1;
    if(IsTrailerAttachedToVehicle(vehid) && GetVehicleTrailer(vehid) == trailerid) return 1;
    AttachTrailerToVehicle(trailerid, vehid);
    return 1;
}

stock bool:IsOwnTrailerAttached(playerid)
{
    new vehid = g_TruckVeh[playerid];
    return IsTrailerAttachedToVehicle(vehid) && GetVehicleTrailer(vehid) == g_TruckTrailer[playerid];
}

stock TruckDeliver(playerid)
{
    TruckDropCargo(playerid);
    AddMoney(playerid, g_TruckCargoPay[g_TruckCargo[playerid]]);
    QuestAdd(playerid, 5);
    SavePlayer(playerid);
    g_TruckStage[playerid] = 1;
    TruckSetCheckpoint(playerid);
    new msg[144];
    format(msg, sizeof msg, "[Далекобійник] %s доставлено! Виплата: {FFFFFF}$%d{33CC33}. Поверніться на базу за новим причепом.",
        g_TruckCargoName[g_TruckCargo[playerid]], g_TruckCargoPay[g_TruckCargo[playerid]]);
    return SendClientMessage(playerid, COLOR_GREEN, msg);
}

public OnTruckTick(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    if(g_TruckStage[playerid] != 2) return 1;

    g_TruckLeft[playerid]--;
    if(g_TruckLeft[playerid] <= 0)
        return TruckFailTrip(playerid, "[Далекобійник] 10 хвилин минуло. Рейс скасовано, причіп видалено.");

    // Причіп підчепили назад, уже стоячи на мітці доставки
    new i = g_TruckPoint[playerid];
    if(IsInOwnTruck(playerid) && IsPlayerInRangeOfPoint(playerid, 8.0, g_TruckDest[i][0], g_TruckDest[i][1], g_TruckDest[i][2])
        && IsOwnTrailerAttached(playerid))
        return TruckDeliver(playerid);

    new left = g_TruckLeft[playerid], str[96];
    if(left % 60 == 0)
    {
        format(str, sizeof str, "[Далекобійник] Залишилось часу на доставку: {FFFFFF}%d хв.", left / 60);
        SendClientMessage(playerid, COLOR_YELLOW, str);
    }
    if(left % 60 == 0 || left <= 10)
    {
        format(str, sizeof str, "~y~%02d:%02d", left / 60, left % 60);
        GameTextForPlayer(playerid, str, (left <= 10) ? 1100 : 3000, 4);
    }
    return 1;
}

// Повертає 1, якщо чекпоінт належить роботі далекобійника
stock TruckCheckpoint(playerid)
{
    if(g_TruckStage[playerid] == 1)
    {
        if(!IsPlayerInRangeOfPoint(playerid, 10.0, POS_TRUCK_BASE)) return 0;
        if(!IsInOwnTruck(playerid))
            return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Під'їдьте сюди на своїй фурі.");
        ShowTruckCargo(playerid);
        return 1;
    }
    new i = g_TruckPoint[playerid];
    if(!IsPlayerInRangeOfPoint(playerid, 11.0, g_TruckDest[i][0], g_TruckDest[i][1], g_TruckDest[i][2])) return 0;
    if(!IsInOwnTruck(playerid))
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Доставте вантаж за кермом своєї фури.");
    if(!IsOwnTrailerAttached(playerid))
        return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Причіп відчепився! Підчепіть його назад.");
    TruckDeliver(playerid);
    return 1;
}

stock TruckPickup(playerid, pickupid)
{
    if(pickupid != g_PickTruckBase) return 0;
    if(IsPickBlocked(playerid, POS_TRUCK_BASE)) return 1;
    BlockPickup(playerid, POS_TRUCK_BASE);
    if(g_TruckVeh[playerid])
    {
        if(g_TruckStage[playerid] == 1 && IsInOwnTruck(playerid)) ShowTruckCargo(playerid);
        return 1;
    }
    if(IsPlayerInAnyVehicle(playerid)) return 1;
    ShowPlayerDialog(playerid, DIALOG_TRUCK, DIALOG_STYLE_MSGBOX, "База Далекобійників",
        "{FFFFFF}Бажаєте орендувати фуру за 2000 грн?", "Орендувати", "Скасувати");
    return 1;
}

stock TruckDialog(playerid, response)
{
    if(!response || !IsPlayerInRangeOfPoint(playerid, 4.0, POS_TRUCK_BASE)) return 1;
    return TruckRent(playerid);
}

stock TruckCargoDialog(playerid, response, listitem)
{
    if(!response || listitem < 0 || listitem > 2) return 1;
    if(g_TruckStage[playerid] != 1 || !IsInOwnTruck(playerid) || !IsPlayerInRangeOfPoint(playerid, 20.0, POS_TRUCK_BASE)) return 1;
    g_TruckCargo[playerid] = listitem;
    return TruckTakeTrailer(playerid);
}

stock CreateTruckJob()
{
    g_PickTruckBase = CreatePickup(1239, 1, POS_TRUCK_BASE, 0);
    Create3DTextLabel("{FFCC00}База Далекобійників\n{FFFFFF}Оренда фури та вибір вантажу", COLOR_WHITE, -483.00, -512.29, 26.42, 20.0, 0, 0);
    return 1;
}

// ============================================================================
//  НОВІ РОБОТИ: Автослюсар, Лісопилка, Кур'єр, Пошта, Завод
// ============================================================================
stock MechSpawnCar(playerid, Float:x, Float:y, Float:z)
{
    if(gJobCar[playerid])
    {
        DestroyVehicle(gJobCar[playerid]);
        gJobCar[playerid] = 0;
    }
    new veh = CreateVehicle(gBrokenModels[random(sizeof gBrokenModels)], x, y, z, float(random(360)), -1, -1, -1);
    if(veh == INVALID_VEHICLE_ID || veh == 0) return 0;
    SetVehicleHealth(veh, 350.0);                       // дим
    SetVehicleParamsEx(veh, false, false, false, true, false, false, false); // двері зачинені
    gJobCar[playerid] = veh;
    return 1;
}

// Виклики автослюсаря стартують ТІЛЬКИ коли він за кермом свого орендованого евакуатора
stock MechTryStart(playerid)
{
    if(gJob[playerid] != JOB_MECH || gJobStage[playerid] != 0 || gJobCar[playerid]) return 0;
    if(!gJobVeh[playerid] || GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return 0;
    if(GetPlayerVehicleID(playerid) != gJobVeh[playerid]) return 0;
    SendClientMessage(playerid, COLOR_YELLOW, "[Автослюсар] Надійшов виклик! Їдьте до червоної мітки на евакуаторі.");
    return JobNextPoint(playerid);
}

stock CourierTakePizza(playerid)
{
    SetPlayerAttachedObject(playerid, JOB_OBJ_SLOT, 1582, 6, 0.05, 0.35, -0.22, 0.0, 90.0, 0.0, 1.0, 1.0, 1.0);
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
    gJobStage[playerid] = 3;
    JobSetCheckpoint(playerid);
    SendClientMessage(playerid, COLOR_YELLOW, "[Кур'єр] Ви взяли піцу. Віднесіть її пішки до дверей (червона мітка).");
    return 1;
}

stock CourierDismount(playerid)
{
    if(gJob[playerid] != JOB_COUR || gJobStage[playerid] != 1) return 0;
    new i = gJobIdx[playerid];
    if(!IsPlayerInRangeOfPoint(playerid, 29.0, gCourierPoints[i][0], gCourierPoints[i][1], gCourierPoints[i][2])) return 0;
    return CourierTakePizza(playerid);
}

stock MechOffer(playerid, const params[])
{
    new pos, tok[8], tp[8];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tp, sizeof tp);
    if(!tok[0] || !tp[0] || !IsNumericString(tok) || !IsNumericString(tp) || strlen(tok) > 4 || strlen(tp) > 5)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /repair [id] [ціна 100-2000]");
    if(gJob[playerid] != JOB_MECH)
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Команда доступна автослюсарям у робочій формі.");
    if(gJobStage[playerid] == 2)
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Дочекайтесь завершення поточного ремонту.");

    new target = strval(tok), price = strval(tp);
    if(target < 0 || target >= MAX_PLAYERS || !IsPlayerConnected(target) || !pInfo[target][pLogged])
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Гравця з таким ID немає онлайн.");
    if(target == playerid)
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Не можна запропонувати ремонт самому собі.");
    if(price < 100 || price > 2000)
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Ціна має бути від 100 до 2000 грн.");

    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    if(!IsPlayerInRangeOfPoint(target, 8.0, x, y, z))
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Гравець надто далеко.");
    if(!GetPlayerVehicleID(target))
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Гравець має бути в авто.");

    new name[MAX_PLAYER_NAME], str[196];
    GetPlayerName(playerid, name, sizeof name);
    gMechOfferer[target] = playerid + 1;
    gMechOfferPrice[target] = price;
    format(str, sizeof str, "{FFFFFF}Автослюсар {FFCC00}%s{FFFFFF} пропонує полагодити ваше авто.\nВартість: {33CC33}%d грн{FFFFFF}.\n\nПогодитись?", name, price);
    ShowPlayerDialog(target, DIALOG_MECH_OFFER, DIALOG_STYLE_MSGBOX, "Автослюсар | Ремонт авто", str, "Так", "Ні");
    return SendClientMessage(playerid, COLOR_GREEN, "[Ремонт] Пропозицію надіслано гравцю.");
}

stock MechOfferDialog(playerid, response)
{
    new m = gMechOfferer[playerid] - 1, price = gMechOfferPrice[playerid];
    gMechOfferer[playerid] = 0;
    if(!response || m < 0) return 1;
    if(!IsPlayerConnected(m) || gJob[m] != JOB_MECH)
        return SendClientMessage(playerid, COLOR_GREY, "[Ремонт] Автослюсар вже недоступний.");

    new veh = GetPlayerVehicleID(playerid), Float:x, Float:y, Float:z, msg[96];
    GetPlayerPos(m, x, y, z);
    if(!veh || !IsPlayerInRangeOfPoint(playerid, 10.0, x, y, z))
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Автослюсар задалеко або ви не в авто.");
    if(pInfo[playerid][pMoney] < price)
        return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Недостатньо коштів.");

    AddMoney(playerid, -price);
    AddMoney(m, price);
    SavePlayer(playerid);
    SavePlayer(m);
    RepairVehicle(veh);
    format(msg, sizeof msg, "[Ремонт] Авто полагоджено. Списано {FFFFFF}%d грн{33CC33}.", price);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    format(msg, sizeof msg, "[Ремонт] Клієнт заплатив {FFFFFF}+%d грн{33CC33}.", price);
    SendClientMessage(m, COLOR_GREEN, msg);
    return 1;
}

stock JobAxe(playerid, bool:give)
{
    new w[13], a[13];
    for(new s = 0; s < 13; s++) GetPlayerWeaponData(playerid, s, w[s], a[s]);
    ResetPlayerWeapons(playerid);
    for(new s = 0; s < 13; s++)
        if(w[s] && w[s] != 9 && a[s] > 0) GivePlayerWeapon(playerid, w[s], a[s]);
    if(give) GivePlayerWeapon(playerid, 9, 1);
    return 1;
}

stock bool:JobTarget(playerid, &Float:x, &Float:y, &Float:z, &Float:r)
{
    new i = gJobIdx[playerid];
    r = 5.0;
    switch(gJobStage[playerid])
    {
        case 1:
        {
            switch(gJob[playerid])
            {
                case JOB_MECH:
                {
                    x = gMechanicPoints[i][0]; y = gMechanicPoints[i][1]; z = gMechanicPoints[i][2]; r = 6.0;
                }
                case JOB_LUMB: { x = gLumberPoints[i][0]; y = gLumberPoints[i][1]; z = gLumberPoints[i][2]; r = 1.5; }
                case JOB_COUR: { x = gCourierPoints[i][0]; y = gCourierPoints[i][1]; z = gCourierPoints[i][2]; r = 25.0; }
                case JOB_POST: { x = gPostPoints[i][0]; y = gPostPoints[i][1]; z = gPostPoints[i][2]; }
                default: return false;
            }
        }
        case 3:
        {
            switch(gJob[playerid])
            {
                case JOB_LUMB: { x = gLumberDrop[0]; y = gLumberDrop[1]; z = gLumberDrop[2]; r = 2.0; }
                case JOB_COUR: { x = gCourierPoints[i][0]; y = gCourierPoints[i][1]; z = gCourierPoints[i][2]; r = 1.5; }
                default: return false;
            }
        }
        case 4:
        {
            if(gJob[playerid] != JOB_POST) return false;
            x = gPostLoad[0]; y = gPostLoad[1]; z = gPostLoad[2];
        }
        default: return false;
    }
    return true;
}

stock JobSetCheckpoint(playerid)
{
    if(!gJob[playerid]) return 0;
    new Float:x, Float:y, Float:z, Float:r;
    DisablePlayerCheckpoint(playerid);
    if(!JobTarget(playerid, x, y, z, r)) return 0;
    SetPlayerCheckpoint(playerid, x, y, z, r);
    gJobTick[playerid] = GetTickCount();
    return 1;
}

stock JobNextPoint(playerid)
{
    new n = 1, old = gJobIdx[playerid], i;
    switch(gJob[playerid])
    {
        case JOB_MECH: n = sizeof gMechanicPoints;
        case JOB_LUMB: n = sizeof gLumberPoints;
        case JOB_COUR: n = sizeof gCourierPoints;
        case JOB_POST: n = sizeof gPostPoints;
    }
    i = random(n);
    if(n > 1 && i == old) i = (i + 1 + random(n - 1)) % n;
    gJobIdx[playerid] = i;
    if(gJob[playerid] == JOB_MECH) MechSpawnCar(playerid, gMechanicPoints[i][0], gMechanicPoints[i][1], gMechanicPoints[i][2]);
    gJobStage[playerid] = 1;
    return JobSetCheckpoint(playerid);
}

stock JobPay(playerid, amount = 0)
{
    new j = gJob[playerid] - 1, msg[96];
    if(amount <= 0) amount = gJobPay[j];
    AddMoney(playerid, amount);
    SavePlayer(playerid);
    format(msg, sizeof msg, "[%s] Виплата: {FFFFFF}+$%d{33CC33}.", gJobName[j], amount);
    return SendClientMessage(playerid, COLOR_GREEN, msg);
}

stock JobStop(playerid)
{
    if(!gJob[playerid]) return 0;
    if(gJobTimer[playerid])
    {
        KillTimer(gJobTimer[playerid]);
        gJobTimer[playerid] = 0;
    }
    if(gJobStage[playerid] == 2) TogglePlayerControllable(playerid, true);
    if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) ClearAnimations(playerid);
    DisablePlayerCheckpoint(playerid);
    RemovePlayerAttachedObject(playerid, JOB_OBJ_SLOT);
    if(gJobStage[playerid] == 3) SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    if(gJob[playerid] == JOB_LUMB && gJobRented[playerid]) JobAxe(playerid, false);
    if(gJobVeh[playerid])
    {
        DestroyVehicle(gJobVeh[playerid]);
        gJobVeh[playerid] = 0;
    }
    if(gJobCar[playerid])
    {
        DestroyVehicle(gJobCar[playerid]);
        gJobCar[playerid] = 0;
    }
    gJob[playerid] = 0;
    gJobStage[playerid] = 0;
    gJobIdx[playerid] = 0;
    gJobRented[playerid] = false;
    SetPlayerSkin(playerid, pInfo[playerid][pSkin]);
    return 1;
}

stock JobWorkStart(playerid)
{
    DisablePlayerCheckpoint(playerid);
    gJobStage[playerid] = 2;
    TogglePlayerControllable(playerid, false);
    if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(gJob[playerid] == JOB_LUMB) ApplyAnimation(playerid, "BASEBALL", "Bat_4", 4.1, true, false, false, false, 0);
        else ApplyAnimation(playerid, "CAR", "Fixn_Car_Loop", 4.1, true, false, false, false, 0);
    }
    GameTextForPlayer(playerid, "~y~...", JOB_WORK_TIME, 3);
    gJobTimer[playerid] = SetTimerEx("OnJobDone", JOB_WORK_TIME, false, "dd", playerid, pInfo[playerid][pSession]);
    return 1;
}

public OnJobDone(playerid, session)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session) return 1;
    gJobTimer[playerid] = 0;
    if(!gJob[playerid] || gJobStage[playerid] != 2) return 1;

    TogglePlayerControllable(playerid, true);
    if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) ClearAnimations(playerid);
    switch(gJob[playerid])
    {
        case JOB_MECH:
        {
            if(gJobCar[playerid])
            {
                DestroyVehicle(gJobCar[playerid]);
                gJobCar[playerid] = 0;
            }
            JobPay(playerid);
            JobNextPoint(playerid);
            SendClientMessage(playerid, COLOR_YELLOW, "[Автослюсар] Авто полагоджено. Новий виклик - їдьте до мітки.");
        }
        case JOB_LUMB:
        {
            SetPlayerAttachedObject(playerid, JOB_OBJ_SLOT, 1463, 6, 0.05, 0.25, -0.15, 0.0, 90.0, 0.0, 0.5, 0.5, 0.5);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
            gJobStage[playerid] = 3;
            JobSetCheckpoint(playerid);
            SendClientMessage(playerid, COLOR_YELLOW, "[Лісопилка] Колоду зрубано. Віднесіть її на лісопилку (червона мітка).");
        }
        case JOB_FACT:
        {
            SetPlayerAttachedObject(playerid, JOB_OBJ_SLOT, 1271, 6, 0.05, 0.35, -0.22, 0.0, 90.0, 0.0, 0.65, 0.65, 0.65);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
            gJobStage[playerid] = 3;
            SendClientMessage(playerid, COLOR_YELLOW, "[Завод] Деталь зібрано. Віднесіть її на склад здачі.");
        }
    }
    return 1;
}

// Повертає 1, якщо чекпоінт належить новим роботам (інакше - це GPS)
stock JobCheckpoint(playerid)
{
    new Float:x, Float:y, Float:z, Float:r;
    if(!JobTarget(playerid, x, y, z, r) || !IsPlayerInRangeOfPoint(playerid, r + 4.0, x, y, z)) return 0;
    if(GetTickCount() - gJobTick[playerid] < 2000) return 1; // захист від миттєвого спрацювання на місці

    new st = gJobStage[playerid];
    new bool:inVan = (gJobVeh[playerid] != 0 && GetPlayerVehicleID(playerid) == gJobVeh[playerid]);
    switch(gJob[playerid])
    {
        case JOB_MECH:
        {
            if(!inVan) return SendClientMessage(playerid, COLOR_RED, "[Автослюсар] Під'їдьте до авто на своєму евакуаторі.");
            JobWorkStart(playerid);
        }
        case JOB_LUMB:
        {
            if(st == 3)
            {
                // знімаємо ТІЛЬКИ колоду, сокира лишається у гравця
                DisablePlayerCheckpoint(playerid);
                RemovePlayerAttachedObject(playerid, JOB_OBJ_SLOT);
                SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
                SetPlayerArmedWeapon(playerid, 9);
                JobPay(playerid);
                JobNextPoint(playerid);
            }
            else if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
            {
                SetPlayerArmedWeapon(playerid, 9);
                JobWorkStart(playerid);
            }
        }
        case JOB_COUR:
        {
            if(st == 1)
            {
                if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) CourierTakePizza(playerid);
                else SendClientMessage(playerid, COLOR_YELLOW, "[Кур'єр] Ви на місці. Злізьте з велосипеда, щоб узяти піцу.");
            }
            else
            {
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
                    return SendClientMessage(playerid, COLOR_RED, "[Кур'єр] Піцу треба віднести до дверей пішки.");
                DisablePlayerCheckpoint(playerid);
                RemovePlayerAttachedObject(playerid, JOB_OBJ_SLOT);
                SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
                JobPay(playerid);
                JobNextPoint(playerid);
                SendClientMessage(playerid, COLOR_YELLOW, "[Кур'єр] Нове замовлення. Їдьте до мітки на велосипеді.");
            }
        }
        case JOB_POST:
        {
            if(!inVan) return SendClientMessage(playerid, COLOR_RED, "[Пошта] Під'їдьте на своєму фургоні.");
            if(st == 4)
            {
                JobNextPoint(playerid);
                SendClientMessage(playerid, COLOR_YELLOW, "[Пошта] Посилку завантажено. Їдьте на адресу (червона мітка).");
            }
            else
            {
                JobPay(playerid);
                gJobStage[playerid] = 4;
                JobSetCheckpoint(playerid);
                SendClientMessage(playerid, COLOR_YELLOW, "[Пошта] Посилку доставлено. Поверніться на склад по наступну.");
            }
        }
    }
    return 1;
}

stock JobRent(playerid, j)
{
    new Float:x = gJobRent[j - 1][0], Float:y = gJobRent[j - 1][1], Float:z = gJobRent[j - 1][2], msg[96];
    if(gJob[playerid] != j)
        return SendClientMessage(playerid, COLOR_RED, "[Робота] Спершу переодягніться у робочу форму на роздягальні.");
    if(gJobRented[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Робота] Ви вже орендували спорядження.");
    if(pInfo[playerid][pMoney] < gJobPrice[j - 1])
    {
        format(msg, sizeof msg, "[Робота] Недостатньо коштів. Оренда коштує %d грн.", gJobPrice[j - 1]);
        return SendClientMessage(playerid, COLOR_RED, msg);
    }
    if(gJobModel[j - 1])
    {
        if(!IsTruckSpotFree(x, y, z, 4.0))
            return SendClientMessage(playerid, COLOR_RED, "[Робота] Місце видачі зайняте, зачекайте.");
        new veh = CreateVehicle(gJobModel[j - 1], x, y, z, 0.0, -1, -1, -1);
        if(veh == INVALID_VEHICLE_ID || veh == 0)
            return SendClientMessage(playerid, COLOR_RED, "[Робота] Не вдалося створити транспорт.");
        gJobVeh[playerid] = veh;
        PutPlayerInVehicle(playerid, veh, 0);
    }
    else JobAxe(playerid, true);

    AddMoney(playerid, -gJobPrice[j - 1]);
    SavePlayer(playerid);
    gJobRented[playerid] = true;
    format(msg, sizeof msg, "[%s] Орендовано за %d грн.", gJobName[j - 1], gJobPrice[j - 1]);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    if(j == JOB_POST)
    {
        gJobStage[playerid] = 4;
        JobSetCheckpoint(playerid);
    }
    else if(j == JOB_MECH)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "[Автослюсар] Сядьте за кермо евакуатора - виклики почнуться одразу.");
        MechTryStart(playerid);
    }
    else JobNextPoint(playerid);
    return 1;
}

stock JobWearPickup(playerid, j)
{
    new Float:x = gJobWear[j - 1][0], Float:y = gJobWear[j - 1][1], Float:z = gJobWear[j - 1][2];
    if(IsPlayerInAnyVehicle(playerid) || IsPickBlocked(playerid, x, y, z)) return 1;
    BlockPickup(playerid, x, y, z);

    new str[192], title[48];
    gJobPend[playerid] = j;
    format(title, sizeof title, "%s | Роздягальня", gJobName[j - 1]);
    if(gJob[playerid] == j)
        ShowPlayerDialog(playerid, DIALOG_JOB_WEAR, DIALOG_STYLE_MSGBOX, title,
            "{FFFFFF}Завершити зміну та переодягнутися?\nОрендований транспорт та інструмент буде повернуто.", "Завершити", "Скасувати");
    else
    {
        format(str, sizeof str, "{FFFFFF}Почати зміну (%s) та одягнути робочу форму?\n\nОплата: {33CC33}$%d{FFFFFF} за завдання.",
            gJobName[j - 1], gJobPay[j - 1]);
        ShowPlayerDialog(playerid, DIALOG_JOB_WEAR, DIALOG_STYLE_MSGBOX, title, str, "Почати", "Скасувати");
    }
    return 1;
}

stock JobWearDialog(playerid, response)
{
    new j = gJobPend[playerid], msg[96];
    gJobPend[playerid] = 0;
    if(!response || j < 1 || j > JOB_COUNT) return 1;
    if(!IsPlayerInRangeOfPoint(playerid, 4.0, gJobWear[j - 1][0], gJobWear[j - 1][1], gJobWear[j - 1][2])) return 1;

    if(gJob[playerid] == j)
    {
        JobStop(playerid);
        return SendClientMessage(playerid, COLOR_GREEN, "[Робота] Зміну завершено. Ви повернули свій одяг.");
    }
    if(gJob[playerid] || pInfo[playerid][pWorking] || g_BusSuit[playerid] || g_MineStage[playerid] || g_TruckSuit[playerid] || pFracDuty[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Робота] Спершу завершіть іншу роботу або службу.");

    gJob[playerid] = j;
    gJobStage[playerid] = 0;
    gJobRented[playerid] = false;
    SetPlayerSkin(playerid, gJobSkin[j - 1]);
    ApplyAnimation(playerid, "BASEBALL", "null", 4.1, false, false, false, false, 0); // підвантаження бібліотек
    ApplyAnimation(playerid, "CAR", "null", 4.1, false, false, false, false, 0);

    if(j == JOB_FACT) format(msg, sizeof msg, "[Завод] Зміну розпочато. Станьте на верстат збірки. Завершити: /quitjob.");
    else if(j == JOB_MECH) format(msg, sizeof msg, "[Автослюсар] Зміну розпочато. Орендуйте евакуатор (300 грн) на пікапі та сядьте за кермо - почнуться виклики.");
    else format(msg, sizeof msg, "[%s] Зміну розпочато. Орендуйте спорядження на пікапі. Завершити: /quitjob.", gJobName[j - 1]);
    return SendClientMessage(playerid, COLOR_GREEN, msg);
}

stock JobPickup(playerid, pickupid)
{
    for(new j = 1; j <= JOB_COUNT; j++)
    {
        if(pickupid == gJobPick[j - 1]) return JobWearPickup(playerid, j);
        if(j != JOB_FACT && pickupid == gJobPickRent[j - 1])
        {
            new Float:x = gJobRent[j - 1][0], Float:y = gJobRent[j - 1][1], Float:z = gJobRent[j - 1][2];
            if(IsPlayerInAnyVehicle(playerid) || IsPickBlocked(playerid, x, y, z)) return 1;
            BlockPickup(playerid, x, y, z);
            JobRent(playerid, j);
            return 1;
        }
    }
    if(pickupid == gPickPostLoad) return 1; // завантаження обробляє чекпоінт

    if(pickupid == gPickFacDoor)
    {
        if(IsPlayerInAnyVehicle(playerid) || IsPickBlocked(playerid, POS_FAC_DOOR)) return 1;
        BlockPickup(playerid, POS_FAC_OUT);
        SetPlayerInterior(playerid, FAC_INT);
        SetPlayerVirtualWorld(playerid, FAC_VW);
        SetPlayerPos(playerid, POS_FAC_IN);
        SetCameraBehindPlayer(playerid);
        return 1;
    }
    if(pickupid == gPickFacOut)
    {
        if(IsPlayerInAnyVehicle(playerid) || IsPickBlocked(playerid, POS_FAC_OUT)) return 1;
        BlockPickup(playerid, POS_FAC_DOOR);
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, POS_FAC_DOOR);
        SetCameraBehindPlayer(playerid);
        return 1;
    }
    if(pickupid == gPickFacMach)
    {
        if(IsPickBlocked(playerid, POS_FAC_MACH)) return 1;
        BlockPickup(playerid, POS_FAC_MACH);
        if(gJob[playerid] != JOB_FACT)
            return SendClientMessage(playerid, COLOR_RED, "[Завод] Спершу переодягніться у робочу форму.");
        if(gJobStage[playerid] == 3)
            return SendClientMessage(playerid, COLOR_RED, "[Завод] Спершу здайте зібрану деталь на склад.");
        if(gJobStage[playerid] != 0) return 1;
        JobWorkStart(playerid);
        return 1;
    }
    if(pickupid == gPickFacStock)
    {
        if(IsPickBlocked(playerid, POS_FAC_STOCK)) return 1;
        BlockPickup(playerid, POS_FAC_STOCK);
        if(gJob[playerid] != JOB_FACT || gJobStage[playerid] != 3)
            return SendClientMessage(playerid, COLOR_GREY, "[Завод] Склад здачі: принесіть сюди деталь з верстата.");
        RemovePlayerAttachedObject(playerid, JOB_OBJ_SLOT);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        gJobStage[playerid] = 0;
        JobPay(playerid);
        return 1;
    }
    return 0;
}

stock CreateNewJobs()
{
    new txt[128];
    for(new j = 0; j < JOB_COUNT; j++)
    {
        new vw = (j == JOB_FACT - 1) ? FAC_VW : 0;
        format(txt, sizeof txt, "{3399FF}Робота: %s\n{FFFFFF}Роздягальня", gJobName[j]);
        gJobPick[j] = CreatePickup(1275, 1, gJobWear[j][0], gJobWear[j][1], gJobWear[j][2], vw);
        Create3DTextLabel(txt, COLOR_WHITE, gJobWear[j][0], gJobWear[j][1], gJobWear[j][2] + 0.9, 18.0, vw, 0);
        if(j == JOB_FACT - 1) continue;
        format(txt, sizeof txt, "{FFCC00}%s\n{FFFFFF}Вартість: %d грн\nСтаньте на пікап", gJobRentName[j], gJobPrice[j]);
        gJobPickRent[j] = CreatePickup(1239, 1, gJobRent[j][0], gJobRent[j][1], gJobRent[j][2], 0);
        Create3DTextLabel(txt, COLOR_WHITE, gJobRent[j][0], gJobRent[j][1], gJobRent[j][2] + 0.9, 18.0, 0, 0);
    }
    gPickPostLoad = CreatePickup(1239, 1, POS_POST_LOAD, 0);
    Create3DTextLabel("{33CC33}Пошта: посилки\n{FFFFFF}Під'їдьте сюди на фургоні", COLOR_WHITE, 2000.19, -1282.28, 24.87, 18.0, 0, 0);

    gPickFacDoor = CreatePickup(1318, 1, POS_FAC_DOOR, 0);
    Create3DTextLabel("{3399FF}Завод\n{FFFFFF}Станьте на пікап, щоб увійти", COLOR_WHITE, -49.80, -269.36, 7.53, 18.0, 0, 0);
    gPickFacOut = CreatePickup(1318, 1, POS_FAC_OUT, FAC_VW);
    Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW, 1302.51, -3.50, 1001.92, 12.0, FAC_VW, 0);
    gPickFacMach = CreatePickup(1239, 1, POS_FAC_MACH, FAC_VW);
    Create3DTextLabel("{FFCC00}Верстат збірки\n{FFFFFF}Збірка: 4 сек", COLOR_WHITE, 1270.32, -3.77, 1001.92, 12.0, FAC_VW, 0);
    gPickFacStock = CreatePickup(1239, 1, POS_FAC_STOCK, FAC_VW);
    Create3DTextLabel("{33CC33}Склад здачі\n{FFFFFF}Оплата: $160", COLOR_WHITE, 1284.05, -52.31, 1003.40, 12.0, FAC_VW, 0);
    Create3DTextLabel("{33CC33}Лісопилка: здача колод\n{FFFFFF}Оплата: $170", COLOR_WHITE, 1059.85, -345.45, 74.89, 18.0, 0, 0);
    return 1;
}

// ============================================================================
//  ПОДІЇ СЕРВЕРА
// ============================================================================
main()
{
    print("----------------------------------------");
    print(" "SERVER_NAME" - мод завантажено");
    print("----------------------------------------");
}

public OnGameModeInit()
{
    mysql_log(ERROR | WARNING);

    new MySQLOpt:options = mysql_init_options();
    mysql_set_option(options, AUTO_RECONNECT, true);

    g_SQL = mysql_connect(MYSQL_HOST, MYSQL_USER, MYSQL_PASS, MYSQL_BASE, options);
    if(g_SQL == MYSQL_INVALID_HANDLE || mysql_errno(g_SQL) != 0)
    {
        print("[MySQL] ПОМИЛКА: не вдалося підключитися до бази даних! Сервер зупинено.");
        SendRconCommand("exit");
        return 1;
    }
    mysql_set_charset("cp1251", g_SQL);

    CreateAdminZone();
    SetTimer("AZGuard", 1000, true);
    SetTimer("SchoolExitCheck", 300, true);
    LoadBusinesses();
    CreateMarketAndMine();
    CreateTruckJob();
    CreateNewJobs();
    CreateZsuBase();
    House_Init();
    SetTimer("PointIcons_Update", 5000, true);

    // Адмін-колонки (якщо вже існують - MySQL лише запише безпечну помилку в лог)
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `admin` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `mute_time` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `jail_time` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `age` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `quest_started` TINYINT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `quest_prog` INT NOT NULL DEFAULT 0");
    mysql_tquery(g_SQL, "ALTER TABLE `accounts` ADD COLUMN `residence` TINYINT NOT NULL DEFAULT 0");
    SetTimer("AdminTimer", 1000, true);
    SetTimer("AdminStatsMinute", 60000, true);
    print("[MySQL] Підключення до бази даних успішне.");

    SetGameModeText("Ukraine Unity");
    UsePlayerPedAnims();
    DisableInteriorEnterExits();
    EnableStuntBonusForAll(0);
    ShowPlayerMarkers(PLAYER_MARKERS_MODE_GLOBAL);
    AddPlayerClass(SKIN_MALE, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);

    // Пікапи квестів
    g_PickJob    = CreatePoint("Склад\n{FFFFFF}Роздягальня вантажника", POS_JOB);
    Create3DTextLabel("Склад мішків\n{FFFFFF}Беріть мішки тут", COLOR_YELLOW, 2230.06, -2285.63, 15.27, 15.0, 0, 0);
    Create3DTextLabel("Здача мішків\n{FFFFFF}Залишайте мішки тут", COLOR_YELLOW, 2172.56, -2250.14, 14.20, 15.0, 0, 0);

    // Мерія: вхід на вулиці та точки всередині (Interior 3, VirtualWorld 10)
    Create3DTextLabel("Будівля Мерії\nСтаньте на пікап, щоб увійти", COLOR_YELLOW,
        POS_MAYOR, 18.0, 0, 0);
    g_PickMayorEnter = CreatePickup(1318, 1, POS_MAYOR, 0);

    Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW,
        389.80, 173.80, 1009.28, 12.0, 10, 0);
    g_PickMayorExit = CreatePickup(1318, 1, 389.80, 173.80, 1008.38, 10);

    Create3DTextLabel("Оформлення паспорта", COLOR_YELLOW,
        362.0, 173.80, 1009.28, 12.0, 10, 0);
    g_PickMayor = CreatePickup(1239, 1, 362.0, 173.80, 1008.38, 10);
    // Автошкола: вхід на вулиці та точки всередині (Interior 3, VirtualWorld 11)
    Create3DTextLabel("Автошкола\nСтаньте на пікап, щоб увійти", COLOR_YELLOW,
        -2026.50, -101.50, 36.06, 18.0, 0, 0);
    g_PickSchoolEnter = CreatePickup(1318, 1, POS_SCHOOL, 0);

    Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW,
        -2029.85, -119.90, 1036.07, 18.0, 11, 0);
    g_PickSchoolExit = CreatePickup(1318, 1, -2029.85, -119.90, 1035.17, 11);

    Create3DTextLabel("Автошкола\nОтримання водійських прав", COLOR_YELLOW,
        -2033.0, -117.4, 1036.07, 18.0, 11, 0);
    g_PickTheory = CreatePickup(1239, 1, -2033.0, -117.4, 1035.17, 11);

    // Депо трамваїв: вхід на вулиці та точки всередині (Interior 3, VirtualWorld 80)
    Create3DTextLabel("Трамвайне депо\nСтаньте на пікап, щоб увійти", COLOR_YELLOW,
        -2275.71, 541.33, 36.01, 18.0, 0, 0);
    g_PickTramEnter = CreatePickup(1318, 1, POS_TRAM_ENTER, 0);

    Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW, 389.80, 173.80, 1009.28, 12.0, TRAM_VW, 0);
    g_PickTramExit = CreatePickup(1318, 1, 389.80, 173.80, 1008.38, TRAM_VW);

    Create3DTextLabel("Роздягальня водія трамваю\n{FFFFFF}Початок / кінець рейсу", COLOR_YELLOW,
        362.0, 173.80, 1009.28, 12.0, TRAM_VW, 0);
    g_PickTramWear = CreatePickup(1239, 1, 362.0, 173.80, 1008.38, TRAM_VW);

    for(new c = 0; c < LEARN_CAR_COUNT; c++)
    {
        g_LearnCar[c] = CreateVehicle(g_LearnModel[c], g_LearnPos[c][0], g_LearnPos[c][1], g_LearnPos[c][2],
            g_LearnPos[c][3], 1, 1, LEARN_RESPAWN);
        LinkVehicleToInterior(g_LearnCar[c], 0);
        SetVehicleVirtualWorld(g_LearnCar[c], 0);
    }
    gSchoolGate = CreateObject(980, SCHOOL_GATE_X, SCHOOL_GATE_Y, SCHOOL_GATE_Z, 0.0, 0.0, 90.0);

    // Скутери для оренди біля вокзалу
    for(new i = 0; i < SCOOTER_COUNT; i++)
    {
        g_Scooter[i] = CreateVehicle(SCOOTER_MODEL, g_ScooterPos[i][0], g_ScooterPos[i][1], g_ScooterPos[i][2], g_ScooterPos[i][3], 1, 1, 300);
        g_ScooterRenter[i] = INVALID_PLAYER_ID;
    }

    // Квестовий персонаж біля спавну: актор + 3D-текст + пікап
    CreateActor(NPC_SKIN, POS_NPC, NPC_A);
    Create3DTextLabel("Квестовий персонаж\nНатисніть ALT або /quest", COLOR_YELLOW, NPC_X, NPC_Y, NPC_Z + 1.2, 12.0, 0, 0);
    g_PickNPC = CreatePickup(1239, 1, POS_NPC_PICK, 0);

    // Оренда скутерів на вокзалі
    g_PickStScooter = CreatePoint("{33CCFF}Оренда скутерів\n{FFFFFF}Ціна: 50 грн\nСтаньте на пікап", POS_ST_SCOOTER);
    CreateStationDecor();

    // Автостанція (водій автобуса)
    Create3DTextLabel("{33CCFF}Автостанція\n{FFFFFF}Роздягальня водія автобуса", COLOR_WHITE, 1219.27, -1811.70, 17.6, 18.0, 0, 0);
    g_PickBusWear = CreatePickup(1275, 1, POS_BUS_WEAR, 0);
    for(new s = 0; s < BUS_SLOTS; s++) BusSpawnSlot(s);

    // Будівлі фракцій з інтер'єрами
    for(new f = 1; f <= FRAC_BUILDINGS; f++)
    {
        new txt[96];
        format(txt, sizeof txt, "Будівля %s\nСтаньте на пікап, щоб увійти", g_FractionName[f]);
        Create3DTextLabel(txt, COLOR_YELLOW, g_FracEnter[f][0], g_FracEnter[f][1], g_FracEnter[f][2] + 0.9, 18.0, 0, 0);
        g_PickEnter[f] = CreatePickup(1318, 1, g_FracEnter[f][0], g_FracEnter[f][1], g_FracEnter[f][2], 0);

        Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW, g_FracOut[f][0], g_FracOut[f][1], g_FracOut[f][2] + 0.9, 12.0, g_FracVW[f], 0);
        g_PickExit[f] = CreatePickup(1318, 1, g_FracOut[f][0], g_FracOut[f][1], g_FracOut[f][2], g_FracVW[f]);

        Create3DTextLabel("Видача форми\nСлужба", COLOR_YELLOW, g_FracWear[f][0], g_FracWear[f][1], g_FracWear[f][2] + 0.9, 12.0, g_FracVW[f], 0);
        g_PickWear[f] = CreatePickup(1275, 1, g_FracWear[f][0], g_FracWear[f][1], g_FracWear[f][2], g_FracVW[f]);

        format(txt, sizeof txt, "{FFCC00}Склад спорядження %s\n{FFFFFF}Станьте на пікап", g_FractionName[f]);
        Create3DTextLabel(txt, COLOR_WHITE, g_FracWear[f][0] + 3.0, g_FracWear[f][1], g_FracWear[f][2] + 0.9, 12.0, g_FracVW[f], 0);
        g_PickStock[f] = CreatePickup(2061, 1, g_FracWear[f][0] + 3.0, g_FracWear[f][1], g_FracWear[f][2], g_FracVW[f]);
    }
    Inv_OnGameModeInit();   // таблиця інвентарю, логотип, каркас інвентарю
    return 1;
}

public OnGameModeExit()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i)) SavePlayer(i);
    }
    mysql_close(g_SQL);
    return 1;
}

public OnPlayerConnect(playerid)
{
    Inv_OnPlayerConnect(playerid);
    new session = pInfo[playerid][pSession] + 1;
    ResetPlayerData(playerid);
    pInfo[playerid][pSession] = session;

    SetPlayerColor(playerid, COLOR_WHITE);
    House_ShowIcons(playerid);

    for(new i = 0; i < 20; i++) SendClientMessage(playerid, COLOR_WHITE, " ");
    SendClientMessage(playerid, COLOR_YELLOW, "Ласкаво просимо на "SERVER_NAME"!");
    SendClientMessage(playerid, COLOR_GREY, "Перевірка вашого акаунта, зачекайте...");

    new name[MAX_PLAYER_NAME + 1], query[512];
    GetPlayerName(playerid, name, sizeof name);
    mysql_format(g_SQL, query, sizeof query,
        "SELECT `id`, `password`, `salt`, `gender`, `skin`, `money`, `level`, `exp`, `passport`, `license`, `fraction`, `fraction_rank`, `quest`, `quest_started`, `quest_prog`, `age`, `admin`, `mute_time`, `jail_time` FROM `accounts` WHERE `name` = '%e' LIMIT 1",
        name);
    mysql_tquery(g_SQL, query, "OnAccountCheck", "dd", playerid, session);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    Inv_OnPlayerDisconnect(playerid);   // зберігаємо інвентар ДО скидання pInfo
    CloseReport(playerid);
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && gAdminSpectating[i] && gSpectateTarget[i] == playerid)
            StopAdminSpectate(i);
    }
    if(g_AdminVeh[playerid])
    {
        DestroyVehicle(g_AdminVeh[playerid]);
        g_AdminVeh[playerid] = 0;
    }
    StopCargo(playerid);
    TramStop(playerid);
    ClearAuthorizationScene(playerid);
    ReleaseScooter(playerid);
    ReleaseStScooter(playerid);
    BusClear(playerid, true);
    MineStop(playerid);
    TruckStop(playerid);
    JobStop(playerid);
    SkinSelectDestroyTD(playerid);
    SavePlayer(playerid);
    ResetPlayerData(playerid);
    return 1;
}

public OnPlayerDeath(playerid, killerid, t_WEAPON:reason)
{
    if(JobStop(playerid)) SendClientMessage(playerid, COLOR_GREY, "[Робота] Зміну перервано через смерть.");
    if(TruckStop(playerid)) SendClientMessage(playerid, COLOR_GREY, "[Далекобійник] Зміну перервано через смерть.");
    if(MineStop(playerid)) SendClientMessage(playerid, COLOR_GREY, "[Кар'єр] Зміну перервано через смерть.");
    DriveStop(playerid);
    ZsuStopLoad(playerid);
    if(TramStop(playerid)) SendClientMessage(playerid, COLOR_GREY, "[Трамвай] Зміну перервано через смерть.");
    if(pInfo[playerid][pWorking])
    {
        SetWorkShift(playerid, false);
        SendClientMessage(playerid, COLOR_GREY, "[Склад] Зміну перервано через смерть.");
    }
    pFracDuty[playerid] = false;
    ReleaseScooter(playerid);
    ReleaseStScooter(playerid);
    if(g_BusSuit[playerid]) BusFinishShift(playerid);
    if(pInfo[playerid][pLogged]) gDied[playerid] = true; // респавн у лікарні
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    if(!pInfo[playerid][pLogged] && !pSkinSelectMode[playerid])
    {
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        // Не дозволяємо стандартній камері класів перезаписати сцену авторизації.
        SetAuthorizationScene(playerid);
    }
    return 1;
}

// ---- Логіка кліків вибору скіна (викликається з колбеків нижче) -------------
// ESC: повертаємо курсор. Повертає 1, якщо подію оброблено.
stock SkinSelectOnClickTD(playerid, Text:clickedid)
{
    if(!pSkinSelectMode[playerid]) return 0;
    if(clickedid == INVALID_TEXT_DRAW) SelectTextDraw(playerid, 0xE62E2DFF);
    return 1;
}

// Кнопки << ACCEPT >>. Повертає 1, якщо подію оброблено.
stock SkinSelectOnClickPTD(playerid, PlayerText:playertextid)
{
    if(!pSkinSelectMode[playerid]) return 0;
    if(playertextid == INVALID_PLAYER_TEXT_DRAW)
    {
        SelectTextDraw(playerid, 0xE62E2DFF);
        return 1;
    }

    new n = (pInfo[playerid][pGender] == GENDER_FEMALE) ? sizeof gSkinFemale : sizeof gSkinMale;
    if(playertextid == pSkinTD[playerid][0])
    {
        pSkinIdx[playerid] = (pSkinIdx[playerid] + n - 1) % n;
        SkinSelectApply(playerid);
    }
    else if(playertextid == pSkinTD[playerid][2])
    {
        pSkinIdx[playerid] = (pSkinIdx[playerid] + 1) % n;
        SkinSelectApply(playerid);
    }
    else if(playertextid == pSkinTD[playerid][1]) SkinSelectFinish(playerid);
    return 1;
}

#if SKINSEL_OWN_CLICKTD
public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(Inv_OnPlayerClickTextDraw(playerid, clickedid)) return 1;
    return SkinSelectOnClickTD(playerid, clickedid);
}
#endif
// ЯКЩО 0: на початок існуючого OnPlayerClickTextDraw додайте:
//     if(SkinSelectOnClickTD(playerid, clickedid)) return 1;

#if SKINSEL_OWN_CLICKPTD
public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    return SkinSelectOnClickPTD(playerid, playertextid);
}
#endif
// ЯКЩО 0: на початок існуючого OnPlayerClickPlayerTextDraw додайте:
//     if(SkinSelectOnClickPTD(playerid, playertextid)) return 1;

public OnPlayerRequestSpawn(playerid)
{
    if(!pInfo[playerid][pLogged]) return 0;
    return 1;
}

public OnPlayerSpawn(playerid)
{
    Inv_OnPlayerSpawn(playerid);
    ClearAuthorizationScene(playerid);
    StopAudioStreamForPlayer(playerid);
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    if(!pInfo[playerid][pLogged])
    {
        SendClientMessage(playerid, COLOR_RED, "Спершу пройдіть авторизацію!");
        return Kick(playerid);
    }

    if(gReconReturn[playerid])
    {
        gReconReturn[playerid] = false;
        SetPlayerInterior(playerid, gSpectateInterior[playerid]);
        SetPlayerVirtualWorld(playerid, gSpectateVW[playerid]);
        SetPlayerPos(playerid, gSpectatePos[playerid][0], gSpectatePos[playerid][1], gSpectatePos[playerid][2]);
        SetPlayerFacingAngle(playerid, gSpectatePos[playerid][3]);
        SetPlayerSkin(playerid, pBeforeReconSkin[playerid]);
        SetCameraBehindPlayer(playerid);
        if(!gAZFreeze[playerid]) TogglePlayerControllable(playerid, true);
        ResetPlayerMoney(playerid);
        GivePlayerMoney(playerid, pInfo[playerid][pMoney]);
        SetPlayerScore(playerid, pInfo[playerid][pLevel]);
        return 1;
    }

    SetWorkShift(playerid, pInfo[playerid][pWorking]);
    pFracDuty[playerid] = false;
    new bool:customSpawn = false;
    if(gDied[playerid])
    {
        gDied[playerid] = false;
        HospitalSpawn(playerid);
        customSpawn = true;
    }
    else customSpawn = (ApplySpawnChoice(playerid) != 0);
    if(!customSpawn && !FractionSpawn(playerid))
    {
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
    }
    if(pInfo[playerid][pJailTime] > 0)
    {
        JailPlayer(playerid);
        SendClientMessage(playerid, COLOR_RED, "[В'язниця] Ви ще відбуваєте покарання у в'язниці.");
    }
    SetCameraBehindPlayer(playerid);
    if(!gAZFreeze[playerid]) TogglePlayerControllable(playerid, true);

    ResetPlayerMoney(playerid);
    GivePlayerMoney(playerid, pInfo[playerid][pMoney]);
    SetPlayerScore(playerid, pInfo[playerid][pLevel]);

    ApplyAccessories(playerid);

    if(customSpawn) { }
    else if(pInfo[playerid][pFraction] == FRAC_ZSU)
        SendClientMessage(playerid, COLOR_YELLOW, "Ви з'явилися в казармі ЗСУ. Роздягальня та склад - усередині.");
    else if(pInfo[playerid][pFraction] >= 1 && pInfo[playerid][pFraction] <= FRAC_BUILDINGS)
        SendClientMessage(playerid, COLOR_YELLOW, "Ви з'явилися у будівлі своєї фракції. Форму можна одягнути на жовтому пікапі в роздягальні, спорядження - на складі. Меню: {FFFFFF}/menu{FFD700}.");
    else
        SendClientMessage(playerid, COLOR_YELLOW, "Ви з'явилися на залізничному вокзалі міста Харків. Використовуйте {FFFFFF}/menu{FFD700} (або {FFFFFF}/mm{FFD700}) для перегляду статистики.");
    SendClientMessage(playerid, COLOR_YELLOW, "Ваші завдання: {FFFFFF}/quest{FFD700}. Навігатор: {FFFFFF}/gps{FFD700}. Біля вокзалу можна орендувати скутер.");
    return 1;
}

public OnPlayerText(playerid, text[])
{
    if(!pInfo[playerid][pLogged])
    {
        SendClientMessage(playerid, COLOR_RED, "Ви не можете писати в чат до авторизації!");
        return 0;
    }
    if(pInfo[playerid][pMuteTime] > 0)
    {
        new mmsg[96];
        format(mmsg, sizeof mmsg, "[Мут] Ваш чат заблоковано. Залишилось: %d хв %d с.", pInfo[playerid][pMuteTime] / 60, pInfo[playerid][pMuteTime] % 60);
        SendClientMessage(playerid, COLOR_RED, mmsg);
        return 0;
    }
    return 1;
}

// ============================================================================
//  ПАСПОРТ У МЕРІЇ (3 кроки: вік -> прописка -> бланк анкети)
// ============================================================================
new g_PassAge[MAX_PLAYERS];
new g_PassResid[MAX_PLAYERS];
new const g_PassResidName[4][] =
{
    "м. Харків (Центр)",
    "м. Харків (Салтівка)",
    "Харківська область",
    "Тимчасова реєстрація"
};

stock PassportPlaceOk(playerid)
{
    return (!pInfo[playerid][pPassport] && pInfo[playerid][pQuest] == 1
        && GetPlayerInterior(playerid) == 3 && GetPlayerVirtualWorld(playerid) == 10
        && IsPlayerInRangeOfPoint(playerid, 6.0, 362.0, 173.80, 1008.38));
}

stock ShowPassportAge(playerid, const info[] = "")
{
    new str[224];
    format(str, sizeof str, "%s{FFFFFF}Крок 1 з 3. Вкажіть ваш вік (від 18 до 90 років).\nОформлення паспорта коштує {33CC33}$200{FFFFFF}.", info);
    return ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, "Мерія | Паспорт (1/3)", str, "Далі", "Скасувати");
}

stock ShowPassportResidence(playerid)
{
    return ShowPlayerDialog(playerid, DIALOG_PASS_RESID, DIALOG_STYLE_LIST, "Мерія | Прописка (2/3)",
        "1. м. Харків (Центр)\n2. м. Харків (Салтівка)\n3. Харківська область\n4. Тимчасова реєстрація",
        "Далі", "Назад");
}

// Анкета паспорта / посвідчення водія з інвентарю
forward OnPlayerShowDocument(playerid, item);
public OnPlayerShowDocument(playerid, item)
{
    new name[MAX_PLAYER_NAME + 1], str[384];
    GetPlayerName(playerid, name, sizeof name);
    for(new i = 0; name[i] != EOS; i++)
    {
        if(name[i] == '_') name[i] = ' ';
    }

    if(item == INV_ITEM_LICENSE)
    {
        format(str, sizeof str, "{FFD700}ПОСВІДЧЕННЯ ВОДІЯ\n\n{FFFFFF}Власник: {33CC33}%s\n{FFFFFF}Категорія: {33CC33}B\n{FFFFFF}Статус: {33CC33}дійсне", name);
        return ShowPlayerDialog(playerid, DIALOG_INV_INFO, DIALOG_STYLE_MSGBOX, "Водійські права", str, "Назад", "");
    }

    new age[16] = "не вказано", resid[48] = "не вказана";
    if(pInfo[playerid][pAge] > 0) format(age, sizeof age, "%d", pInfo[playerid][pAge]);
    if(pResidence[playerid] > 0) format(resid, sizeof resid, "%s", g_PassResidName[pResidence[playerid] - 1]);
    format(str, sizeof str, "{FFD700}ПАСПОРТ ГРОМАДЯНИНА УКРАЇНИ\n\n{FFFFFF}Ім'я: {33CC33}%s\n{FFFFFF}Вік: {33CC33}%s\n{FFFFFF}Прописка: {33CC33}%s", name, age, resid);
    return ShowPlayerDialog(playerid, DIALOG_INV_INFO, DIALOG_STYLE_MSGBOX, "Паспорт", str, "Назад", "");
}

stock ShowPassportForm(playerid)
{
    new name[MAX_PLAYER_NAME + 1], first[MAX_PLAYER_NAME + 1], last[MAX_PLAYER_NAME + 1], gender[12], str[512];
    GetPlayerName(playerid, name, sizeof name);
    new pos = strfind(name, "_");
    if(pos > 0)
    {
        strmid(first, name, 0, pos, sizeof first);
        strmid(last, name, pos + 1, strlen(name), sizeof last);
    }
    else
    {
        format(first, sizeof first, "%s", name);
        format(last, sizeof last, "-");
    }
    GetGenderName(pInfo[playerid][pGender], gender, sizeof gender);

    format(str, sizeof str,
        "{FFD700}АНКЕТА ГРОМАДЯНИНА УКРАЇНИ\n\n{FFFFFF}Прізвище: {33CC33}%s\n{FFFFFF}Ім'я: {33CC33}%s\n{FFFFFF}Стать: {33CC33}%s\n{FFFFFF}Вік: {33CC33}%d\n{FFFFFF}Прописка: {33CC33}%s\n{FFFFFF}Громадянство: {33CC33}Україна\n\n{FFFFFF}Вартість оформлення: {33CC33}$200\n{FFFFFF}Перевірте дані та підпишіть анкету.",
        last, first, gender, g_PassAge[playerid], g_PassResidName[g_PassResid[playerid]]);
    return ShowPlayerDialog(playerid, DIALOG_PASS_FORM, DIALOG_STYLE_MSGBOX, "Мерія | Бланк анкети (3/3)", str,
        "Підписати та оплатити $200", "Скасувати");
}

// ============================================================================
//  ПІКАПИ КВЕСТІВ
// ============================================================================
// ============================================================================
//  АВТОШКОЛА: ТЕОРІЯ (20 питань ПДР України, допустимо до 2 помилок)
// ============================================================================
#define PDR_COUNT       20
#define PDR_MAX_ERRORS  2
new const g_PdrQ[PDR_COUNT][] =
{
    "Яка максимальна швидкість руху в населеному пункті?",
    "Яка максимальна швидкість у житловій зоні?",
    "Яка максимальна швидкість легкового авто поза населеним пунктом?",
    "Яка максимальна швидкість легкового авто на автомагістралі?",
    "Що означає знак STOP?",
    "Що означає знак «Дати дорогу»?",
    "Що означає знак «Головна дорога»?",
    "Що означає синій квадратний знак із літерою «P»?",
    "Чи дозволений обгін на регульованому перехресті?",
    "Що означає жовтий сигнал світлофора?",
    "Коли поза населеним пунктом потрібно вмикати ближнє світло фар?",
    "Чи дозволений рух заднім ходом на перехресті?",
    "Як слід перевозити дитину віком до 12 років у легковому авто?",
    "Що таке безпечна дистанція?",
    "Як діяти, якщо позаду їде спецтранспорт із синім маячком і сиреною?",
    "Чи дозволена зупинка на мосту?",
    "Що потрібно зробити при повороті ліворуч на перехресті?",
    "Чи дозволено перетинати подвійну суцільну лінію розмітки?",
    "Чи дозволено рух по узбіччю?",
    "Яка максимальна швидкість під час буксирування?"
};

new const g_PdrAns[PDR_COUNT][3][96] =
{
    {"60 км/год", "50 км/год", "70 км/год"},
    {"20 км/год", "30 км/год", "40 км/год"},
    {"80 км/год", "100 км/год", "90 км/год"},
    {"130 км/год", "110 км/год", "120 км/год"},
    {"Зупинка заборонена", "Рух без зупинки заборонено", "Рух заборонено"},
    {"Водій повинен поступитися дорогою на головній дорозі", "Водій має перевагу в русі", "Рух заборонено"},
    {"Кінець населеного пункту", "Ви маєте перевагу на перехрестях цієї дороги", "Дорога з одностороннім рухом"},
    {"Лікарня", "Автомагістраль", "Місце стоянки"},
    {"Так, якщо немає зустрічних авто", "Ні, заборонений", "Так, зі швидкістю до 20 км/год"},
    {"Рух дозволено", "Дозволяє рух лише прямо", "Забороняє рух і попереджає про зміну сигналів"},
    {"У темну пору доби та за недостатньої видимості", "Лише у вихідні дні", "Ніколи, якщо їдете повільно"},
    {"Так, якщо немає перешкод", "Ні, заборонений", "Так, лише вночі"},
    {"Без обмежень", "На руках у дорослого", "У дитячому автокріслі або за допомогою утримуючих пристроїв"},
    {"Відстань, що дозволяє уникнути зіткнення при гальмуванні", "1 метр за будь-якої швидкості", "Дистанція не потрібна"},
    {"Прискоритися", "Ігнорувати сигнали", "Звільнити дорогу та дати змогу проїхати"},
    {"Так, біля узбіччя", "Ні, заборонена", "Так, не більше 5 хвилин"},
    {"Поступитися зустрічному транспорту, що їде прямо або праворуч", "Повертати першим", "Увімкнути аварійку та їхати"},
    {"Так, під час обгону", "Так, якщо немає авто", "Ні, заборонено"},
    {"Дозволено для обгону", "Заборонено, окрім випадків, передбачених ПДР", "Дозволено завжди"},
    {"50 км/год", "70 км/год", "30 км/год"}
};

new const g_PdrRight[PDR_COUNT] = {1, 0, 2, 0, 1, 0, 1, 2, 1, 2, 0, 1, 2, 0, 2, 1, 0, 2, 1, 0};

stock ShowTheoryDialog(playerid, stage)
{
    if(stage < 1 || stage > PDR_COUNT) return 0;

    new q = stage - 1, str[512], title[48];
    g_TheoryStage[playerid] = stage;
    format(title, sizeof title, "Автошкола | Теорія %d/%d", stage, PDR_COUNT);
    format(str, sizeof str, "{FFFF00}Питання %d/%d: %s\n%s\n%s\n%s", stage, PDR_COUNT,
        g_PdrQ[q], g_PdrAns[q][0], g_PdrAns[q][1], g_PdrAns[q][2]);
    ShowPlayerDialog(playerid, DIALOG_THEORY1, DIALOG_STYLE_LIST, title, str, "Відповісти", "Вийти");
    return 1;
}

// ============================================================================
//  ЗСУ
// ============================================================================
stock GetZsuTruck(vehicleid)
{
    for(new i = 0; i < ZSU_TRUCKS; i++)
    {
        if(g_ZsuVeh[i] == vehicleid) return i;
    }
    return -1;
}

stock ZsuUpdateTruckLabel(t)
{
    new text[192];
    format(text, sizeof text, "{33AA33}[Військова вантажівка]\n{FFFFFF}Патрони: %d / 15000\nМатеріали: %d / 10000\nМедикаменти: %d / 20000",
        g_ZsuAmmo[t], g_ZsuMat[t], g_ZsuMed[t]);
    Update3DTextLabelText(g_ZsuLabel[t], COLOR_WHITE, text);
    return 1;
}

stock ZsuSaveStock()
{
    new query[160];
    mysql_format(g_SQL, query, sizeof query, "UPDATE `zsu_warehouse` SET `ammo` = %d, `mats` = %d, `meds` = %d WHERE `id` = 1",
        gZsuAmmo, gZsuMats, gZsuMeds);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock CreateZsuBase()
{
    for(new i = 0; i < ZSU_TRUCKS; i++)
    {
        g_ZsuVeh[i] = CreateVehicle(433, g_ZsuVehPos[i][0], g_ZsuVehPos[i][1], g_ZsuVehPos[i][2], g_ZsuVehPos[i][3], 44, 44, 600);
        g_ZsuLabel[i] = Create3DTextLabel(" ", COLOR_WHITE, 0.0, 0.0, 0.0, 15.0, 0, 1);
        Attach3DTextLabelToVehicle(g_ZsuLabel[i], g_ZsuVeh[i], 0.0, -1.0, 2.2);
        ZsuUpdateTruckLabel(i);
    }

    Create3DTextLabel("{33AA33}Штаб та Казарма Збройних Сил України\n{FFFFFF}Станьте на пікап, щоб увійти", COLOR_WHITE, 2731.58, -2416.65, 14.53, 20.0, 0, 0);
    g_PickZsuEnter = CreatePickup(1318, 1, POS_ZSU_WEAR, 0);
    Create3DTextLabel("Вихід на вулицю", COLOR_YELLOW, 389.80, 173.80, 1009.28, 12.0, ZSU_VW, 0);
    g_PickZsuExit = CreatePickup(1318, 1, POS_ZSU_EXIT, ZSU_VW);
    Create3DTextLabel("{33AA33}Роздягальня ЗСУ", COLOR_WHITE, 375.0, 173.80, 1009.28, 12.0, ZSU_VW, 0);
    g_PickZsuLocker = CreatePickup(1275, 1, POS_ZSU_LOCKER, ZSU_VW);
    Create3DTextLabel("{33AA33}Склад озброєння ЗСУ", COLOR_WHITE, 362.0, 173.80, 1009.28, 12.0, ZSU_VW, 0);
    g_PickZsuStock = CreatePickup(2061, 1, POS_ZSU_STOCK, ZSU_VW);
    g_PickZsuMats = CreatePoint("{33AA33}Матеріали ЗСУ\n{FFFFFF}Завантаження та здача на склад", POS_ZSU_MATS);

    for(new r = 0; r < ZSU_RACKS; r++)
        Create3DTextLabel("Зібрати матеріали", COLOR_YELLOW, g_ZsuRack[r][0], g_ZsuRack[r][1], g_ZsuRack[r][2] + 0.5, 8.0, 0, 1);

    mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `zsu_warehouse` (`id` TINYINT NOT NULL PRIMARY KEY, `ammo` INT NOT NULL, `mats` INT NOT NULL, `meds` INT NOT NULL)");
    mysql_tquery(g_SQL, "INSERT IGNORE INTO `zsu_warehouse` (`id`, `ammo`, `mats`, `meds`) VALUES (1, 5000, 5000, 5000)");
    mysql_tquery(g_SQL, "SELECT `ammo`, `mats`, `meds` FROM `zsu_warehouse` WHERE `id` = 1", "OnZsuStockLoad");
    SetTimer("ZsuCargoTick", 500, true);
    return 1;
}

public OnZsuStockLoad()
{
    if(!cache_num_rows()) return 1;
    cache_get_value_name_int(0, "ammo", gZsuAmmo);
    cache_get_value_name_int(0, "mats", gZsuMats);
    cache_get_value_name_int(0, "meds", gZsuMeds);
    return 1;
}

// Прибирає ящик і вимикає режим завантаження
stock ZsuStopLoad(playerid)
{
    if(gZsuCarry[playerid])
    {
        RemovePlayerAttachedObject(playerid, ZSU_CRATE_SLOT);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    }
    gZsuCarry[playerid] = false;
    gZsuLoading[playerid] = false;
    return 1;
}

public ZsuCargoTick()
{
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!gZsuLoading[p] || !IsPlayerConnected(p)) continue;
        if(pInfo[p][pFraction] != FRAC_ZSU)
        {
            ZsuStopLoad(p);
            continue;
        }
        if(IsPlayerInAnyVehicle(p))
        {
            if(gZsuCarry[p])
            {
                gZsuCarry[p] = false;
                RemovePlayerAttachedObject(p, ZSU_CRATE_SLOT);
                SetPlayerSpecialAction(p, SPECIAL_ACTION_NONE);
                SendClientMessage(p, COLOR_RED, "[ЗСУ] Ви сіли в транспорт і залишили ящик.");
            }
            continue;
        }
        if(GetPlayerVirtualWorld(p) != 0 || GetPlayerInterior(p) != 0) continue;

        if(!gZsuCarry[p])
        {
            for(new r = 0; r < ZSU_RACKS; r++)
            {
                if(!IsPlayerInRangeOfPoint(p, 1.2, g_ZsuRack[r][0], g_ZsuRack[r][1], g_ZsuRack[r][2])) continue;
                gZsuCarry[p] = true;
                SetPlayerAttachedObject(p, ZSU_CRATE_SLOT, 1271, 1, 0.10, 0.45, 0.0, 0.0, 90.0, 0.0, 0.60, 0.60, 0.60);
                SetPlayerSpecialAction(p, SPECIAL_ACTION_CARRY);
                SendClientMessage(p, COLOR_YELLOW, "[ЗСУ] Віднесіть ящик до заднього борту вантажівки.");
                break;
            }
            continue;
        }

        for(new t = 0; t < ZSU_TRUCKS; t++)
        {
            new Float:x, Float:y, Float:z, Float:a;
            GetVehiclePos(g_ZsuVeh[t], x, y, z);
            GetVehicleZAngle(g_ZsuVeh[t], a);
            // точка за задним бортом
            if(!IsPlayerInRangeOfPoint(p, 2.5, x + 4.8 * floatsin(a, degrees), y - 4.8 * floatcos(a, degrees), z)) continue;

            if(g_ZsuAmmo[t] >= ZSU_MAX_AMMO && g_ZsuMat[t] >= ZSU_MAX_MATS)
            {
                if(GetTickCount() - gZsuWarnTick[p] > 3000)
                {
                    gZsuWarnTick[p] = GetTickCount();
                    SendClientMessage(p, COLOR_RED, "[ЗСУ] Кузов цієї вантажівки повний.");
                }
                break;
            }
            g_ZsuAmmo[t] += ZSU_CRATE_AMMO;
            if(g_ZsuAmmo[t] > ZSU_MAX_AMMO) g_ZsuAmmo[t] = ZSU_MAX_AMMO;
            g_ZsuMat[t] += ZSU_CRATE_MATS;
            if(g_ZsuMat[t] > ZSU_MAX_MATS) g_ZsuMat[t] = ZSU_MAX_MATS;
            ZsuUpdateTruckLabel(t);
            gZsuCarry[p] = false;
            RemovePlayerAttachedObject(p, ZSU_CRATE_SLOT);
            SetPlayerSpecialAction(p, SPECIAL_ACTION_NONE);
            SendClientMessage(p, COLOR_GREEN, "[ЗСУ] Ящик у кузові: +500 патронів, +200 матеріалів.");
            break;
        }
    }
    return 1;
}

stock ZsuShowStock(playerid)
{
    new title[96];
    format(title, sizeof title, "Склад | Патр: %d | Мат: %d | Мед: %d", gZsuAmmo, gZsuMats, gZsuMeds);
    return ShowPlayerDialog(playerid, DIALOG_ZSU_STOCK, DIALOG_STYLE_LIST, title,
        "Бронежилет 100% (100 матеріалів)\nDesert Eagle, 100 патр.\nM4, 100 патр.\nShotgun, 100 патр.\nАптечка 100 HP (100 медикаментів)",
        "Взяти", "Закрити");
}

stock ZsuPickup(playerid, pickupid)
{
    if(pickupid != g_PickZsuEnter && pickupid != g_PickZsuExit && pickupid != g_PickZsuLocker
        && pickupid != g_PickZsuStock && pickupid != g_PickZsuMats) return 0;
    if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - pInfo[playerid][pPickTick] < 1500) return 1;
    pInfo[playerid][pPickTick] = GetTickCount();

    if(pickupid == g_PickZsuEnter)
    {
        SetPlayerInterior(playerid, ZSU_INT);
        SetPlayerVirtualWorld(playerid, ZSU_VW);
        SetPlayerPos(playerid, POS_ZSU_IN);
        SetCameraBehindPlayer(playerid);
        return 1;
    }
    if(pickupid == g_PickZsuExit)
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, POS_ZSU_WEAR);
        SetCameraBehindPlayer(playerid);
        pInfo[playerid][pPickTick] = GetTickCount() + 5000;   // щоб не увійти назад одразу
        return 1;
    }
    if(pInfo[playerid][pFraction] != FRAC_ZSU)
        return SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Доступ тільки для бійців ЗСУ!");

    if(pickupid == g_PickZsuLocker)
    {
        if(pFracDuty[playerid])
            ShowPlayerDialog(playerid, DIALOG_ZSU_WEAR, DIALOG_STYLE_MSGBOX, "Роздягальня ЗСУ",
                "{FFFFFF}Зняти військову форму?", "Зняти", "Скасувати");
        else
            ShowPlayerDialog(playerid, DIALOG_ZSU_WEAR, DIALOG_STYLE_MSGBOX, "Роздягальня ЗСУ",
                "{FFFFFF}Одягнути військову форму?", "Одягнути", "Скасувати");
    }
    else if(pickupid == g_PickZsuStock)
    {
        if(!pFracDuty[playerid]) return SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Спочатку одягніть форму в роздягальні!");
        ZsuShowStock(playerid);
    }
    else
    {
        ShowPlayerDialog(playerid, DIALOG_ZSU_MATS, DIALOG_STYLE_LIST, "Матеріали ЗСУ",
            "1. Почати завантаження вантажівки на стелажах\n2. Розвантажити вантажівку на склад", "Обрати", "Закрити");
    }
    return 1;
}

stock ZsuWearDialog(playerid, response)
{
    if(!response || pInfo[playerid][pFraction] != FRAC_ZSU || GetPlayerVirtualWorld(playerid) != ZSU_VW
        || !IsPlayerInRangeOfPoint(playerid, 4.0, POS_ZSU_LOCKER)) return 1;
    if(pInfo[playerid][pWorking] || g_BusSuit[playerid] || g_MineStage[playerid] || g_TruckSuit[playerid] || gJob[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Спершу завершіть іншу роботу.");
    return FractionDuty(playerid, FRAC_ZSU);
}

stock ZsuStockDialog(playerid, response, listitem)
{
    if(!response || listitem < 0 || listitem > 4) return 1;
    if(pInfo[playerid][pFraction] != FRAC_ZSU || !pFracDuty[playerid] || GetPlayerVirtualWorld(playerid) != ZSU_VW
        || !IsPlayerInRangeOfPoint(playerid, 4.0, POS_ZSU_STOCK)) return 1;

    if(listitem == 0)
    {
        if(gZsuMats < 100) return SendClientMessage(playerid, COLOR_RED, "[Склад] Недостатньо матеріалів.");
        gZsuMats -= 100;
        SetPlayerArmour(playerid, 100.0);
    }
    else if(listitem == 4)
    {
        if(gZsuMeds < 100) return SendClientMessage(playerid, COLOR_RED, "[Склад] Недостатньо медикаментів.");
        gZsuMeds -= 100;
        SetPlayerHealth(playerid, 100.0);
    }
    else
    {
        if(gZsuAmmo < 100) return SendClientMessage(playerid, COLOR_RED, "[Склад] Недостатньо патронів.");
        gZsuAmmo -= 100;
        if(listitem == 1) GivePlayerWeapon(playerid, WEAPON_DEAGLE, 100);
        else if(listitem == 2) GivePlayerWeapon(playerid, WEAPON_M4, 100);
        else GivePlayerWeapon(playerid, WEAPON_SHOTGUN, 100);
    }
    ZsuSaveStock();
    return ZsuShowStock(playerid);
}

stock ZsuMatsDialog(playerid, response, listitem)
{
    if(!response || listitem < 0 || listitem > 1) return 1;
    if(pInfo[playerid][pFraction] != FRAC_ZSU || !IsPlayerInRangeOfPoint(playerid, 4.0, POS_ZSU_MATS)) return 1;

    if(listitem == 0)
    {
        if(gZsuLoading[playerid])
        {
            ZsuStopLoad(playerid);
            return SendClientMessage(playerid, COLOR_GREY, "[ЗСУ] Завантаження завершено.");
        }
        if(pInfo[playerid][pWorking]) return SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Спершу завершіть іншу роботу.");
        gZsuLoading[playerid] = true;
        return SendClientMessage(playerid, COLOR_GREEN, "[ЗСУ] Підженіть вантажівку до стелажів і носіть ящики. Щоб завершити, оберіть цей пункт ще раз.");
    }

    new truck = -1;
    for(new t = 0; t < ZSU_TRUCKS; t++)
    {
        if(GetVehicleDistanceFromPoint(g_ZsuVeh[t], POS_ZSU_MATS) > 15.0) continue;
        if(g_ZsuAmmo[t] > 0 || g_ZsuMat[t] > 0 || g_ZsuMed[t] > 0) { truck = t; break; }
    }
    if(truck == -1) return SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Поруч немає завантаженої вантажівки ЗСУ.");

    new msg[144];
    gZsuAmmo += g_ZsuAmmo[truck];
    gZsuMats += g_ZsuMat[truck];
    gZsuMeds += g_ZsuMed[truck];
    format(msg, sizeof msg, "[ЗСУ] На склад: %d патр., %d мат., %d мед. Премія: +$%d", g_ZsuAmmo[truck], g_ZsuMat[truck], g_ZsuMed[truck], ZSU_PAY);
    g_ZsuAmmo[truck] = 0;
    g_ZsuMat[truck] = 0;
    g_ZsuMed[truck] = 0;
    ZsuUpdateTruckLabel(truck);
    ZsuSaveStock();
    ZsuStopLoad(playerid);
    AddMoney(playerid, ZSU_PAY);
    SavePlayer(playerid);
    return SendClientMessage(playerid, COLOR_GREEN, msg);
}

// ============================================================================
//  БУДИНКИ (115 готових)
// ============================================================================
#define HOUSE_COUNT         115
#define HOUSE_VW            1000    // VW будинку = HOUSE_VW + індекс (0..114)

enum E_DEF_HOUSE
{
    Float:hdX,
    Float:hdY,
    Float:hdZ,
    hdClass,
    hdPrice
}

// Клас 1: 0..19, клас 2: 20..39, клас 3: 40..54
new const gDefaultHouses[HOUSE_COUNT][E_DEF_HOUSE] =
{
    {2495.35, -1691.14, 14.77, 1, 250000},
    {2523.27, -1679.29, 15.50, 1, 240000},
    {2459.43, -1691.66, 13.55, 1, 220000},
    {2486.40, -1645.00, 14.08, 1, 200000},
    {2469.00, -1646.35, 13.78, 1, 190000},
    {2451.90, -1641.80, 13.73, 1, 185000},
    {2413.90, -1646.80, 14.01, 1, 180000},
    {2393.15, -1646.00, 13.91, 1, 175000},
    {2362.85, -1643.20, 13.53, 1, 170000},
    {2306.90, -1678.20, 14.00, 1, 165000},
    {2065.10, -1703.50, 14.15, 1, 210000},
    {2067.50, -1731.70, 14.21, 1, 200000},
    {2016.25, -1716.90, 13.55, 1, 195000},
    {2018.20, -1703.20, 14.23, 1, 190000},
    {1872.50, -2020.10, 13.55, 1, 160000},
    {1895.00, -2068.90, 15.67, 1, 155000},
    {1851.80, -2070.40, 15.48, 1, 150000},
    {2148.80, -1484.80, 26.62, 1, 170000},
    {2149.90, -1433.70, 25.54, 1, 165000},
    {2191.60, -1455.80, 25.54, 1, 160000},
    {305.35, -1770.30, 4.54, 2, 900000},
    {295.25, -1764.10, 4.87, 2, 880000},
    {280.95, -1767.20, 4.55, 2, 860000},
    {206.90, -1769.20, 4.36, 2, 820000},
    {168.20, -1769.20, 4.48, 2, 800000},
    {2236.50, 168.30, 28.15, 2, 700000},
    {2285.90, 161.80, 28.44, 2, 690000},
    {2323.80, 162.20, 28.44, 2, 680000},
    {2323.80, 116.25, 28.44, 2, 660000},
    {2203.85, 106.10, 28.44, 2, 650000},
    {2203.85, 62.25, 28.44, 2, 640000},
    {2367.10, -49.10, 28.15, 2, 620000},
    {745.00, -509.15, 18.01, 2, 600000},
    {768.05, -503.50, 18.01, 2, 590000},
    {795.10, -506.15, 18.01, 2, 580000},
    {818.20, -509.30, 18.01, 2, 570000},
    {1295.20, 174.60, 20.91, 2, 560000},
    {1306.95, 148.70, 20.40, 2, 540000},
    {1283.90, 158.80, 20.80, 2, 520000},
    {1414.40, 262.50, 19.55, 2, 500000},
    {1298.45, -798.00, 84.14, 3, 5000000},
    {1093.95, -807.15, 107.42, 3, 4500000},
    {1034.80, -813.20, 101.85, 3, 4200000},
    {989.90, -828.70, 95.47, 3, 4000000},
    {937.90, -848.70, 93.60, 3, 3800000},
    {835.95, -894.90, 68.77, 3, 3500000},
    {827.75, -858.00, 70.33, 3, 3300000},
    {700.30, -1060.35, 49.42, 3, 3000000},
    {645.90, -1117.35, 44.21, 3, 2900000},
    {558.95, -1161.00, 54.43, 3, 2800000},
    {416.80, -1154.10, 76.69, 3, 2700000},
    {300.25, -1154.45, 81.39, 3, 2500000},
    {253.00, -1270.00, 74.43, 3, 2400000},
    {219.40, -1250.20, 78.33, 3, 2200000},
    {189.65, -1308.20, 70.25, 3, 2000000},
    {-2636.13, 2351.92, 8.60, 1, 150000},   // Сан-Фієрро: Бейсайд, Оушен-Флетс, Калтон-Гайтс, Джуніпер
    {-2626.29, 2359.75, 9.01, 1, 170000},
    {-2627.09, 2309.93, 8.35, 1, 185000},
    {-2627.09, 2283.33, 8.32, 1, 155000},
    {-2591.41, -95.54, 4.44, 1, 170000},
    {-2591.41, -158.54, 4.36, 1, 190000},
    {-2558.79, -79.62, 11.08, 1, 160000},
    {-2541.61, -145.32, 15.78, 1, 175000},
    {-2514.04, -170.80, 25.27, 1, 195000},
    {-2084.21, 1160.33, 50.24, 2, 620000},
    {-2139.85, 1189.84, 55.76, 2, 780000},
    {-2152.40, 1250.16, 25.95, 1, 150000},
    {-1955.25, 1190.60, 45.45, 2, 660000},
    {-1913.32, 1252.89, 19.54, 1, 185000},
    {-1820.62, 1116.27, 46.54, 2, 540000},
    {-1742.78, 1174.34, 25.16, 1, 170000},
    {-2157.20, 889.19, 80.02, 3, 4700000},
    {-2234.16, 830.67, 54.51, 2, 580000},
    {-2159.69, 1048.74, 80.03, 3, 3800000},
    {-2239.22, 962.25, 66.65, 3, 5000000},
    {-2112.58, 745.66, 69.58, 3, 2900000},
    {-2058.97, 889.86, 61.91, 2, 780000},
    {-2205.27, 743.06, 50.47, 2, 500000},
    {-2449.72, 921.16, 58.21, 2, 660000},
    {-2447.62, 820.77, 35.26, 2, 820000},
    {-2372.92, 692.69, 35.14, 2, 540000},
    {-2338.61, 579.32, 28.01, 1, 170000},
    {-2321.97, 819.51, 45.31, 2, 860000},
    {-2401.50, 869.34, 44.39, 2, 580000},
    {-2401.48, 930.78, 45.50, 2, 740000},
    {-2569.10, 795.80, 49.98, 2, 900000},
    {-2539.92, 767.24, 40.04, 2, 620000},
    {-2684.77, 819.66, 50.03, 2, 780000},
    {-2381.23, 1281.01, 23.19, 1, 150000},
    {-2279.50, 1148.84, 62.08, 3, 3200000},
    {-2280.55, 916.43, 66.68, 3, 4400000},
    {-2454.44, -135.88, 26.22, 1, 155000},   // сейф-хауси: СФ, ЛС, ЛВ, село
    {-2425.94, 337.87, 37.00, 2, 700000},
    {-2027.73, -40.55, 38.83, 2, 860000},
    {-2213.54, 720.85, 49.43, 2, 580000},
    {-2099.68, 897.49, 76.97, 3, 3800000},
    {-2700.32, 820.31, 50.00, 2, 900000},
    {2111.23, -1279.71, 25.95, 1, 165000},
    {2483.38, -1996.19, 13.85, 1, 180000},
    {1684.74, -2099.00, 13.85, 1, 150000},
    {893.62, -1636.30, 14.99, 1, 170000},
    {1331.94, -633.10, 109.25, 3, 4400000},
    {2449.17, 689.84, 11.47, 1, 155000},
    {1408.05, 1897.08, 11.59, 1, 170000},
    {1274.28, 2522.47, 10.99, 1, 190000},
    {929.12, 2006.43, 11.48, 1, 160000},
    {2226.03, 1837.92, 10.96, 1, 175000},
    {2374.55, 2167.88, 10.85, 1, 195000},
    {2238.99, 1285.05, 10.83, 1, 165000},
    {-1438.72, -1544.58, 101.71, 3, 4100000},
    {-2075.91, -2312.55, 31.13, 1, 150000},
    {206.80, -112.54, 4.98, 1, 170000},
    {-1533.10, 2656.65, 56.27, 2, 820000},
    {-1051.47, 1549.76, 33.50, 1, 155000},
    {-369.46, 1169.14, 20.40, 1, 170000}
};
new const g_HouseInt[4] = {0, 5, 10, 12};
new const Float:g_HouseInPos[4][3] =
{
    {0.0, 0.0, 0.0},
    {2233.69, -1115.26, 1050.88},
    {2270.08, -1210.45, 1047.56},
    {2324.41, -1149.54, 1050.71}
};
new const g_HouseClassName[4][] = {"-", "Економ", "Середній", "Елітний"};
new g_HouseOwner[HOUSE_COUNT];                      // ID акаунта (0 - вільний)
new g_HouseOwnerName[HOUSE_COUNT][MAX_PLAYER_NAME + 1];
new bool:g_HouseLocked[HOUSE_COUNT];
new g_HousePick[HOUSE_COUNT], g_HouseExitPick[HOUSE_COUNT];
new Text3D:g_HouseLabel[HOUSE_COUNT];

stock House_Refresh(h)
{
    new text[192], sum[16], bool:free = (g_HouseOwner[h] == 0);
    FormatSum(gDefaultHouses[h][hdPrice], sum, sizeof sum);
    if(free)
        format(text, sizeof text, "{33CC33}Будинок №%d (%s)\n{FFFFFF}Продається: %s грн\nСтаньте на пікап", h + 1, g_HouseClassName[gDefaultHouses[h][hdClass]], sum);
    else
    {
        new door[24] = "відчинені";
        if(g_HouseLocked[h]) door = "зачинені";
        format(text, sizeof text, "{FF4040}Будинок №%d (%s)\n{FFFFFF}Власник: %s\nДвері: %s", h + 1, g_HouseClassName[gDefaultHouses[h][hdClass]],
            g_HouseOwnerName[h], door);
    }
    Update3DTextLabelText(g_HouseLabel[h], COLOR_WHITE, text);

    if(g_HousePick[h]) DestroyPickup(g_HousePick[h]);
    g_HousePick[h] = CreatePickup(free ? 1273 : 1272, 1, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ], 0);
    return 1;
}

// Іконки на карті: SA-MP дозволяє максимум 100 іконок на гравця, тому показуємо ті,
// що в радіусі MAP_ICON_RANGE від гравця (оновлення раз на 5 с). Бізнеси - першими.
#define MAP_ICON_MAX        100
#define MAP_ICON_RANGE      2000.0
#define BIZ_MAP_ICON        52
new g_IconsUsed[MAX_PLAYERS];

forward PointIcons_Update();
public PointIcons_Update()
{
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!IsPlayerConnected(p) || IsPlayerNPC(p)) continue;
        House_ShowIcons(p);
    }
    return 1;
}

stock House_ShowIcons(playerid)
{
    // всередині інтер'єру координати чужі - залишаємо те, що є
    if(GetPlayerInterior(playerid) != 0) return 1;

    new Float:px, Float:py, Float:pz, slot = 0;
    GetPlayerPos(playerid, px, py, pz);

    for(new b = 0; b < BIZ_COUNT && slot < MAP_ICON_MAX; b++)
    {
        if(floatabs(g_BizDoor[b][0] - px) > MAP_ICON_RANGE || floatabs(g_BizDoor[b][1] - py) > MAP_ICON_RANGE) continue;
        SetPlayerMapIcon(playerid, slot++, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2], BIZ_MAP_ICON, 0, MAPICON_LOCAL);
    }
    for(new h = 0; h < HOUSE_COUNT && slot < MAP_ICON_MAX; h++)
    {
        if(floatabs(gDefaultHouses[h][hdX] - px) > MAP_ICON_RANGE || floatabs(gDefaultHouses[h][hdY] - py) > MAP_ICON_RANGE) continue;
        SetPlayerMapIcon(playerid, slot++, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ],
            g_HouseOwner[h] ? 32 : 31, 0, MAPICON_LOCAL);
    }
    for(new i = slot; i < g_IconsUsed[playerid]; i++) RemovePlayerMapIcon(playerid, i);
    g_IconsUsed[playerid] = slot;
    return 1;
}

stock House_CreateTable()
{
    mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `houses` (`house_no` INT NOT NULL PRIMARY KEY, `owner_id` INT NOT NULL DEFAULT 0, `owner_name` VARCHAR(24) NOT NULL DEFAULT '', `locked` TINYINT NOT NULL DEFAULT 1)");
    return 1;
}

stock House_Init()
{
    for(new h = 0; h < HOUSE_COUNT; h++)
    {
        g_HouseOwner[h] = 0;
        g_HouseLocked[h] = true;
        g_HouseLabel[h] = Create3DTextLabel(" ", COLOR_WHITE, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ] + 0.9, 15.0, 0, 1);
        new c = gDefaultHouses[h][hdClass];
        g_HouseExitPick[h] = CreatePickup(1318, 1, g_HouseInPos[c][0], g_HouseInPos[c][1], g_HouseInPos[c][2], HOUSE_VW + h);
        House_Refresh(h);
    }
    House_CreateTable();
    mysql_tquery(g_SQL, "SHOW COLUMNS FROM `houses` LIKE 'house_no'", "OnHousesSchema");
    return 1;
}

public OnHousesSchema()
{
    // стара таблиця від houses.inc має іншу структуру: зберігаємо її як houses_old
    if(!cache_num_rows())
    {
        mysql_tquery(g_SQL, "RENAME TABLE `houses` TO `houses_old`");
        House_CreateTable();
    }
    new query[96];
    for(new h = 0; h < HOUSE_COUNT; h++)
    {
        mysql_format(g_SQL, query, sizeof query, "INSERT IGNORE INTO `houses` (`house_no`) VALUES (%d)", h + 1);
        mysql_tquery(g_SQL, query);
    }
    mysql_tquery(g_SQL, "SELECT `house_no`, `owner_id`, `owner_name`, `locked` FROM `houses`", "OnHousesLoad");
    return 1;
}

public OnHousesLoad()
{
    for(new r = 0; r < cache_num_rows(); r++)
    {
        new no, locked;
        cache_get_value_name_int(r, "house_no", no);
        if(no < 1 || no > HOUSE_COUNT) continue;
        cache_get_value_name_int(r, "owner_id", g_HouseOwner[no - 1]);
        cache_get_value_name(r, "owner_name", g_HouseOwnerName[no - 1], MAX_PLAYER_NAME + 1);
        cache_get_value_name_int(r, "locked", locked);
        g_HouseLocked[no - 1] = (locked != 0);
        House_Refresh(no - 1);
    }
    return 1;
}

stock House_Save(h)
{
    new query[192];
    mysql_format(g_SQL, query, sizeof query, "UPDATE `houses` SET `owner_id` = %d, `owner_name` = '%e', `locked` = %d WHERE `house_no` = %d",
        g_HouseOwner[h], g_HouseOwnerName[h], g_HouseLocked[h] ? 1 : 0, h + 1);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock House_SetOwner(h, playerid)
{
    if(playerid == INVALID_PLAYER_ID)
    {
        g_HouseOwner[h] = 0;
        g_HouseOwnerName[h][0] = EOS;
    }
    else
    {
        g_HouseOwner[h] = pInfo[playerid][pID];
        GetPlayerName(playerid, g_HouseOwnerName[h], MAX_PLAYER_NAME + 1);
        pInfo[playerid][pHouse] = h;
    }
    g_HouseLocked[h] = true;
    House_Save(h);
    House_Refresh(h);
    return 1;
}

stock FindPlayerHouse(playerid)
{
    for(new h = 0; h < HOUSE_COUNT; h++)
    {
        if(g_HouseOwner[h] && g_HouseOwner[h] == pInfo[playerid][pID]) return h;
    }
    return NO_HOUSE;
}

stock House_Enter(playerid, h)
{
    new c = gDefaultHouses[h][hdClass];
    BlockPickup(playerid, g_HouseInPos[c][0], g_HouseInPos[c][1], g_HouseInPos[c][2]);
    pInfo[playerid][pPickTick] = GetTickCount();
    SetPlayerInterior(playerid, g_HouseInt[c]);
    SetPlayerVirtualWorld(playerid, HOUSE_VW + h);
    SetPlayerPos(playerid, g_HouseInPos[c][0], g_HouseInPos[c][1], g_HouseInPos[c][2]);
    SetCameraBehindPlayer(playerid);
    return 1;
}

stock House_Exit(playerid, h)
{
    BlockPickup(playerid, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ]);
    pInfo[playerid][pPickTick] = GetTickCount();
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ]);
    SetCameraBehindPlayer(playerid);
    return 1;
}

// Спавн у власному будинку
stock House_QueueSpawn(playerid)
{
    new h = FindPlayerHouse(playerid);
    if(h == NO_HOUSE) return 0;
    House_Enter(playerid, h);
    return 1;
}

stock HousePickup(playerid, pickupid)
{
    new h = -1, bool:isExit = false;
    for(new i = 0; i < HOUSE_COUNT; i++)
    {
        if(pickupid == g_HousePick[i]) { h = i; break; }
        if(pickupid == g_HouseExitPick[i]) { h = i; isExit = true; break; }
    }
    if(h == -1) return 0;
    if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - pInfo[playerid][pPickTick] < 1500) return 1;

    new c = gDefaultHouses[h][hdClass];
    if(isExit)
    {
        if(IsPickBlocked(playerid, g_HouseInPos[c][0], g_HouseInPos[c][1], g_HouseInPos[c][2])) return 1;
        return House_Exit(playerid, h);
    }
    if(IsPickBlocked(playerid, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ])) return 1;
    BlockPickup(playerid, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ]);
    g_HouseDlg[playerid] = h;

    new text[192], sum[16];
    if(!g_HouseOwner[h])
    {
        FormatSum(gDefaultHouses[h][hdPrice], sum, sizeof sum);
        format(text, sizeof text, "{FFFFFF}Будинок №%d\nКлас: %s\nЦіна: {33CC33}%s грн{FFFFFF}\n\nКупити?", h + 1, g_HouseClassName[c], sum);
        return ShowPlayerDialog(playerid, DIALOG_HOUSE_DOOR, DIALOG_STYLE_MSGBOX, "Будинок", text, "Купити", "Закрити");
    }
    if(g_HouseLocked[h] && g_HouseOwner[h] != pInfo[playerid][pID])
        return SendClientMessage(playerid, COLOR_RED, "[Будинок] Двері зачинені.");
    format(text, sizeof text, "{FFFFFF}Будинок №%d\nВласник: %s\n\nУвійти?", h + 1, g_HouseOwnerName[h]);
    return ShowPlayerDialog(playerid, DIALOG_HOUSE_DOOR, DIALOG_STYLE_MSGBOX, "Будинок", text, "Увійти", "Закрити");
}

stock HouseDoorDialog(playerid, response)
{
    new h = g_HouseDlg[playerid];
    if(!response || h == NO_HOUSE) return 1;
    if(!IsPlayerInRangeOfPoint(playerid, 4.0, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ])) return 1;

    if(!g_HouseOwner[h])
    {
        if(FindPlayerHouse(playerid) != NO_HOUSE)
            return SendClientMessage(playerid, COLOR_RED, "[Будинок] У вас вже є будинок.");
        if(pInfo[playerid][pMoney] < gDefaultHouses[h][hdPrice])
            return SendClientMessage(playerid, COLOR_RED, "[Будинок] Недостатньо коштів.");
        AddMoney(playerid, -gDefaultHouses[h][hdPrice]);
        House_SetOwner(h, playerid);
        SavePlayer(playerid);
        return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Вітаємо з покупкою! Керування: /house");
    }
    if(g_HouseLocked[h] && g_HouseOwner[h] != pInfo[playerid][pID])
        return SendClientMessage(playerid, COLOR_RED, "[Будинок] Двері зачинені.");
    return House_Enter(playerid, h);
}

// Власник усередині свого будинку або біля його дверей
stock bool:House_IsAtOwn(playerid, h)
{
    if(GetPlayerVirtualWorld(playerid) == HOUSE_VW + h) return true;
    return GetPlayerVirtualWorld(playerid) == 0
        && IsPlayerInRangeOfPoint(playerid, 4.0, gDefaultHouses[h][hdX], gDefaultHouses[h][hdY], gDefaultHouses[h][hdZ]);
}

stock House_ShowMenu(playerid, h)
{
    new list[192], action[32] = "Зачинити двері";
    if(g_HouseLocked[h]) action = "Відчинити двері";
    format(list, sizeof list, "%s\nВідновити здоров'я (100 HP)\nПродати державі за 50%%", action);
    return ShowPlayerDialog(playerid, DIALOG_HOUSE_MENU, DIALOG_STYLE_LIST, "Мій будинок", list, "Обрати", "Закрити");
}

stock HouseMenuDialog(playerid, response, listitem)
{
    new h = FindPlayerHouse(playerid);
    if(!response || h == NO_HOUSE || !House_IsAtOwn(playerid, h)) return 1;
    switch(listitem)
    {
        case 0:
        {
            g_HouseLocked[h] = !g_HouseLocked[h];
            House_Save(h);
            House_Refresh(h);
            if(g_HouseLocked[h]) return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Двері зачинено.");
            return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Двері відчинено.");
        }
        case 1:
        {
            if(GetPlayerVirtualWorld(playerid) != HOUSE_VW + h)
                return SendClientMessage(playerid, COLOR_RED, "[Будинок] Відпочити можна тільки всередині.");
            SetPlayerHealth(playerid, 100.0);
            return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Здоров'я відновлено.");
        }
        case 2:
        {
            new text[128], sum[16];
            FormatSum(gDefaultHouses[h][hdPrice] / 2, sum, sizeof sum);
            format(text, sizeof text, "{FFFFFF}Продати будинок державі за {33CC33}%s грн{FFFFFF}?", sum);
            return ShowPlayerDialog(playerid, DIALOG_HOUSE_SELL, DIALOG_STYLE_MSGBOX, "Продаж будинку", text, "Продати", "Скасувати");
        }
    }
    return 1;
}

stock HouseSellDialog(playerid, response)
{
    new h = FindPlayerHouse(playerid);
    if(!response || h == NO_HOUSE || !House_IsAtOwn(playerid, h)) return 1;
    if(GetPlayerVirtualWorld(playerid) == HOUSE_VW + h) House_Exit(playerid, h);
    pInfo[playerid][pHouse] = NO_HOUSE;
    House_SetOwner(h, INVALID_PLAYER_ID);
    AddMoney(playerid, gDefaultHouses[h][hdPrice] / 2);
    SavePlayer(playerid);
    return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Будинок продано державі за 50% вартості.");
}

stock HouseOfferDialog(playerid, response)
{
    new seller = g_OfferSeller[playerid], h = g_OfferHouse[playerid], price = g_OfferPrice[playerid];
    g_OfferSeller[playerid] = INVALID_PLAYER_ID;
    if(seller == INVALID_PLAYER_ID) return 1;
    if(!IsPlayerConnected(seller) || pInfo[seller][pSession] != g_OfferSession[playerid]) return 1;
    if(!response) return SendClientMessage(seller, COLOR_RED, "[Будинок] Покупець відмовився.");
    if(gettime() - g_OfferTime[playerid] > 30 || FindPlayerHouse(seller) != h || FindPlayerHouse(playerid) != NO_HOUSE)
        return SendClientMessage(playerid, COLOR_RED, "[Будинок] Пропозиція вже недійсна.");
    if(pInfo[playerid][pMoney] < price)
        return SendClientMessage(playerid, COLOR_RED, "[Будинок] Недостатньо коштів.");

    AddMoney(playerid, -price);
    AddMoney(seller, price);
    if(GetPlayerVirtualWorld(seller) == HOUSE_VW + h) House_Exit(seller, h);
    pInfo[seller][pHouse] = NO_HOUSE;
    House_SetOwner(h, playerid);
    SavePlayer(playerid);
    SavePlayer(seller);
    SendClientMessage(seller, COLOR_GREEN, "[Будинок] Угоду завершено, гроші отримано.");
    return SendClientMessage(playerid, COLOR_GREEN, "[Будинок] Тепер це ваш будинок. Керування: /house");
}

CMD:house(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    new h = FindPlayerHouse(playerid);
    if(h == NO_HOUSE) return SendClientMessage(playerid, COLOR_RED, "[Будинок] У вас немає будинку.");
    if(!House_IsAtOwn(playerid, h)) return SendClientMessage(playerid, COLOR_RED, "[Будинок] Підійдіть до дверей свого будинку або увійдіть у нього.");
    return House_ShowMenu(playerid, h);
}

// /sellhouse [id гравця] [ціна]
CMD:sellhouse(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    new h = FindPlayerHouse(playerid);
    if(h == NO_HOUSE) return SendClientMessage(playerid, COLOR_RED, "[Будинок] У вас немає будинку.");

    new pos, tid[8], tprice[12];
    NextToken(params, pos, tid, sizeof tid);
    NextToken(params, pos, tprice, sizeof tprice);
    if(!tid[0] || !tprice[0] || !IsNumericString(tprice) || strlen(tprice) > 9)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /sellhouse [id] [ціна]");

    new target = GetTargetID(playerid, tid);
    if(target == INVALID_PLAYER_ID) return 1;
    new price = strval(tprice), Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    if(price < 1 || price > 100000000) return SendClientMessage(playerid, COLOR_RED, "[Будинок] Ціна: від 1 до 100 000 000 грн.");
    if(target == playerid || !IsPlayerInRangeOfPoint(target, 5.0, x, y, z) || GetPlayerVirtualWorld(target) != GetPlayerVirtualWorld(playerid))
        return SendClientMessage(playerid, COLOR_RED, "[Будинок] Покупець має стояти поруч.");
    if(FindPlayerHouse(target) != NO_HOUSE) return SendClientMessage(playerid, COLOR_RED, "[Будинок] У гравця вже є будинок.");

    g_OfferSeller[target] = playerid;
    g_OfferSession[target] = pInfo[playerid][pSession];
    g_OfferHouse[target] = h;
    g_OfferPrice[target] = price;
    g_OfferTime[target] = gettime();

    new text[160], name[MAX_PLAYER_NAME + 1];
    GetPlayerName(playerid, name, sizeof name);
    format(text, sizeof text, "{FFFFFF}%s пропонує будинок №%d за {33CC33}%d грн{FFFFFF}.\nКупити?", name, h + 1, price);
    ShowPlayerDialog(target, DIALOG_HOUSE_OFFER, DIALOG_STYLE_MSGBOX, "Купівля будинку", text, "Купити", "Відмовитись");
    return SendClientMessage(playerid, COLOR_YELLOW, "[Будинок] Пропозицію надіслано (діє 30 секунд).");
}

// Перевірка координат дверей: /gotohouse [1-115] (адмін)
CMD:gotohouse(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new h = strval(params) - 1;
    if(h < 0 || h >= HOUSE_COUNT) return SendClientMessage(playerid, COLOR_GREY, "Використання: /gotohouse [1-115]");
    House_Exit(playerid, h);
    return 1;
}

CMD:gotobiz(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new b = strval(params) - 1;
    if(b < 0 || b >= BIZ_COUNT) return SendClientMessage(playerid, COLOR_GREY, "Використання: /gotobiz [1-60]");
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, g_BizDoor[b][0], g_BizDoor[b][1], g_BizDoor[b][2]);
    return 1;
}

stock IsSchoolCar(vehicleid)
{
    for(new c = 0; c < LEARN_CAR_COUNT; c++)
    {
        if(g_LearnCar[c] == vehicleid) return 1;
    }
    return 0;
}

// Відчинити (опустити) ворота; кожен виклик заново відраховує 7 секунд
stock OpenSchoolGate()
{
    MoveObject(gSchoolGate, SCHOOL_GATE_X, SCHOOL_GATE_Y, SCHOOL_GATE_Z - 7.0, 4.0);
    if(gSchoolGateTimer) KillTimer(gSchoolGateTimer);
    gSchoolGateTimer = SetTimer("CloseSchoolGate", SCHOOL_GATE_TIME, false);
    return 1;
}

public CloseSchoolGate()
{
    gSchoolGateTimer = 0;
    MoveObject(gSchoolGate, SCHOOL_GATE_X, SCHOOL_GATE_Y, SCHOOL_GATE_Z, 4.0);
    return 1;
}

// Початок практичного іспиту після успішної теорії
stock DriveStartPractice(playerid)
{
    new schoolveh = INVALID_VEHICLE_ID;

    for(new c = 0; c < LEARN_CAR_COUNT && schoolveh == INVALID_VEHICLE_ID; c++)
    {
        new bool:occupied = false;
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(!IsPlayerConnected(i)) continue;
            if(IsPlayerInVehicle(i, g_LearnCar[c]) || (g_DriveStage[i] > 0 && g_DriveVehicle[i] == g_LearnCar[c]))
            {
                occupied = true;
                break;
            }
        }
        if(!occupied) schoolveh = g_LearnCar[c];
    }

    if(schoolveh == INVALID_VEHICLE_ID)
    {
        SendClientMessage(playerid, COLOR_RED, "[Автошкола] Усі навчальні автомобілі зайняті. Спробуйте пізніше.");
        return 1;
    }

    SendClientMessage(playerid, COLOR_GREEN, "[Автошкола] Теорію складено! Починаємо практичний іспит.");
    SetVehicleToRespawn(schoolveh);
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetVehicleVirtualWorld(schoolveh, 0);
    LinkVehicleToInterior(schoolveh, 0);
    g_DriveVehicle[playerid] = schoolveh;
    g_DriveStage[playerid] = 1;
    PutPlayerInVehicle(playerid, schoolveh, 0);
    DriveSetCheckpoint(playerid);
    OpenSchoolGate();
    return 1;
}

public SchoolExitCheck()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged] || GetPlayerVirtualWorld(i) != 11 || GetPlayerInterior(i) != 3) continue;
        if(!IsPlayerInRangeOfPoint(i, 1.5, -2029.85, -119.90, 1035.17)) continue;
        SetPlayerInterior(i, 0);
        SetPlayerVirtualWorld(i, 0);
        SetPlayerPos(i, POS_SCHOOL);
        SetCameraBehindPlayer(i);
    }
    return 1;
}

public OnPlayerPickUpPickup(playerid, pickupid)
{
    if(FractionPickup(playerid, pickupid)) return 1;
    if(ZsuPickup(playerid, pickupid)) return 1;
    if(HousePickup(playerid, pickupid)) return 1;
    if(StScooterPickup(playerid, pickupid)) return 1;
    if(BusPickup(playerid, pickupid)) return 1;
    if(!pInfo[playerid][pLogged]) return 1;
    if(MinePickup(playerid, pickupid)) return 1;
    if(TruckPickup(playerid, pickupid)) return 1;
    if(JobPickup(playerid, pickupid)) return 1;
    if(BizPickup(playerid, pickupid)) return 1;

    // Мерія: interior 3, virtual world 10
    if(pickupid == g_PickMayorEnter)
    {
        SetPlayerInterior(playerid, 3); SetPlayerVirtualWorld(playerid, 10);
        SetPlayerPos(playerid, 384.80, 173.80, 1008.38); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickMayorExit)
    {
        SetPlayerInterior(playerid, 0); SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, POS_MAYOR); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickSchoolEnter)
    {
        SetPlayerInterior(playerid, 3); SetPlayerVirtualWorld(playerid, 11);
        SetPlayerPos(playerid, -2029.85, -116.50, 1035.17); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickSchoolExit)
    {
        SetPlayerInterior(playerid, 0); SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, POS_SCHOOL); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickTramEnter)
    {
        if(GetTickCount() - pInfo[playerid][pPickTick] < 2000) return 1;
        pInfo[playerid][pPickTick] = GetTickCount();
        SetPlayerInterior(playerid, 3); SetPlayerVirtualWorld(playerid, TRAM_VW);
        SetPlayerPos(playerid, 384.80, 173.80, 1008.38); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickTramExit)
    {
        if(GetTickCount() - pInfo[playerid][pPickTick] < 2000) return 1;
        pInfo[playerid][pPickTick] = GetTickCount();
        SetPlayerInterior(playerid, 0); SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, POS_TRAM_ENTER); SetCameraBehindPlayer(playerid); return 1;
    }
    if(pickupid == g_PickTramWear)
    {
        if(!pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
        if(GetTickCount() - pInfo[playerid][pPickTick] < 3000) return 1;
        pInfo[playerid][pPickTick] = GetTickCount();
        if(g_TramSuit[playerid])
        {
            TramStop(playerid);
            SendClientMessage(playerid, COLOR_GREEN, "[Депо] Рейс завершено. Ви повернули свій звичайний одяг.");
        }
        else TramStart(playerid);
        return 1;
    }
    if(pickupid == g_PickMayor)
    {
        if(pInfo[playerid][pQuest] != 1 || pInfo[playerid][pPassport])
            return SendClientMessage(playerid, COLOR_GREY, "[Мерія] Паспорт оформлюється після першого квесту.");
        ShowPassportAge(playerid);
        return 1;
    }
    if(pickupid == g_PickTheory)
    {
        if(pInfo[playerid][pLicense])
            return SendClientMessage(playerid, COLOR_GREEN, "[Автошкола] Ви вже маєте водійські права.");
        if(pInfo[playerid][pQuest] != 2 || !pInfo[playerid][pPassport])
            return SendClientMessage(playerid, COLOR_RED, "[Автошкола] Спочатку оформіть паспорт та завершіть попередній квест.");
        // Оплата здачі теорії (якщо тест уже відкритий - повторно не списується)
        if(g_TheoryStage[playerid] > 0) return ShowTheoryDialog(playerid, g_TheoryStage[playerid]);
        if(pInfo[playerid][pMoney] < PRICE_THEORY)
        {
            new pmsg[96];
            format(pmsg, sizeof pmsg, "[Автошкола] Недостатньо коштів! Здача теорії коштує %d грн.", PRICE_THEORY);
            return SendClientMessage(playerid, COLOR_RED, pmsg);
        }
        AddMoney(playerid, -PRICE_THEORY);
        new pmsg2[96];
        format(pmsg2, sizeof pmsg2, "[Автошкола] Оплачено здачу теорії: %d грн. Успіхів!", PRICE_THEORY);
        SendClientMessage(playerid, COLOR_GREEN, pmsg2);
        g_TheoryErr[playerid] = 0;
        ShowTheoryDialog(playerid, 1);
        SavePlayer(playerid);
        return 1;
    }

    new id = -1, str[384];
    if(pickupid == g_PickMayor) id = 0;
    else if(pickupid == g_PickJob) id = 2;
    else if(pickupid == g_PickNPC) id = 3;

    if(id == -1 || !pInfo[playerid][pLogged] || IsPlayerInAnyVehicle(playerid)) return 1;
    if(GetTickCount() - pInfo[playerid][pPickTick] < 3000) return 1;
    pInfo[playerid][pPickTick] = GetTickCount();

    switch(id)
    {
        case 0:
        {
            if(pInfo[playerid][pQuest] != 1) return SendClientMessage(playerid, COLOR_YELLOW, "[Мерія] Поговоріть із квестовим персонажем та завершіть навчання.");
            SetGPS(playerid, 1);
        }
        case 2:
        {
            if(pInfo[playerid][pQuest] < 3) return SendClientMessage(playerid, COLOR_RED, "[Склад] Для роботи потрібні паспорт та водійські права. Завершіть /quest.");
            if(pInfo[playerid][pQuest] >= 3)
            {
                if(pInfo[playerid][pWorking])
                {
                    ShowPlayerDialog(playerid, DIALOG_SHIFT, DIALOG_STYLE_MSGBOX, "Склад | Зміна",
                        "{FFFFFF}Ви на зміні у робочій формі.\n\nЗавершити зміну та переодягнутися?", "Завершити", "Скасувати");
                }
                else
                {
                    ShowPlayerDialog(playerid, DIALOG_SHIFT, DIALOG_STYLE_MSGBOX, "Склад | Зміна",
                        "{FFFFFF}Почати робочу зміну вантажника?\n\nВам буде видано форму автослюсаря.", "Почати", "Скасувати");
                }
                return 1;
            }

            ShowPlayerDialog(playerid, DIALOG_JOB, DIALOG_STYLE_MSGBOX, "Склад | Вантажник",
                "{FFFFFF}Вітаємо на складі!\n\nБажаєте влаштуватися на роботу {33CC33}вантажником{FFFFFF}?",
                "Влаштуватися", "Відмова");
        }
        case 3:
        {
            ShowQuestDialog(playerid);
        }
    }
    return 1;
}

public OnPlayerKeyStateChange(playerid, t_KEY:newkeys, t_KEY:oldkeys)
{
    if(Inv_OnPlayerKeyStateChange(playerid, newkeys, oldkeys)) return 1;
    if((newkeys & KEY_WALK) && !(oldkeys & KEY_WALK) && pInfo[playerid][pLogged] && !IsPlayerInAnyVehicle(playerid)
        && IsPlayerInRangeOfPoint(playerid, 3.0, POS_NPC) && GetTickCount() - pInfo[playerid][pPickTick] >= 1500)
    {
        pInfo[playerid][pPickTick] = GetTickCount();
        ShowQuestDialog(playerid);
    }
    // Гудок біля воріт Автошколи
    if((newkeys & KEY_CROUCH) && !(oldkeys & KEY_CROUCH) && pInfo[playerid][pLogged]
        && GetPlayerState(playerid) == PLAYER_STATE_DRIVER
        && IsPlayerInRangeOfPoint(playerid, 12.0, SCHOOL_GATE_X, SCHOOL_GATE_Y, SCHOOL_GATE_Z))
    {
        OpenSchoolGate();
    }
    return 1;
}

// ============================================================================
//  GPS-ЧЕКПОІНТ
// ============================================================================
public OnPlayerEnterCheckpoint(playerid)
{
    new stage = pInfo[playerid][pCargo], msg[128];

    // Маршрут водія автобуса
    if(g_BusRoute[playerid] > 0 && BusCheckpoint(playerid)) return 1;

    // Шахтар
    if(g_MineStage[playerid] && MineCheckpoint(playerid)) return 1;

    // Далекобійник
    if(g_TruckStage[playerid] && TruckCheckpoint(playerid)) return 1;

    // Нові роботи
    if(gJob[playerid] && JobCheckpoint(playerid)) return 1;

    // Водій трамваю
    if(g_TramSuit[playerid] && TramCheckpoint(playerid)) return 1;

    // Склад: беремо мішок (рівно перед грудьми)
    if(stage == 1 && IsPlayerInRangeOfPoint(playerid, 5.0, POS_BAG))
    {
        DisablePlayerCheckpoint(playerid);
        SetPlayerAttachedObject(playerid, 0, 2060, 1, 0.28, 0.36, 0.0, 0.0, 90.0, 90.0, 0.72, 0.72, 0.72);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);

        pInfo[playerid][pCargo] = 2;
        CargoCheckpoint(playerid);
        SendClientMessage(playerid, COLOR_YELLOW, "[Склад] Віднесіть мішок на мітку здачі!");
        return 1;
    }

    // Зона розвантаження: оплата, лічильник і нове коло
    if(stage == 2 && IsPlayerInRangeOfPoint(playerid, 5.0, POS_UNLOAD))
    {
        DisablePlayerCheckpoint(playerid);
        RemovePlayerAttachedObject(playerid, CARGO_SLOT);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        AddMoney(playerid, PAY_CARGO);
        g_CargoDone[playerid]++;
        QuestAdd(playerid, 3);
        format(msg, sizeof msg, "[Склад] Мішок здано: {FFFFFF}+$%d{33CC33}. Перенесено: %d / %d мішків",
            PAY_CARGO, g_CargoDone[playerid], CARGO_NEED);
        SendClientMessage(playerid, COLOR_GREEN, msg);

        if(g_CargoDone[playerid] >= CARGO_NEED)
        {
            g_CargoDone[playerid] = 0;
            // Сюди підключається місія вантажника у /quest, коли вона з'явиться
            SendClientMessage(playerid, COLOR_GREEN, "[Склад] Норму в 30 мішків виконано! Лічильник скинуто, можете продовжувати.");
        }
        SavePlayer(playerid);

        pInfo[playerid][pCargo] = 1;
        CargoCheckpoint(playerid);
        return 1;
    }

    // Інакше - GPS-чекпоінт
    DisablePlayerCheckpoint(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "[GPS] Ви прибули до пункту призначення.");
    if(stage) CargoCheckpoint(playerid);
    if(g_MineStage[playerid]) MineSetCheckpoint(playerid);
    TruckSetCheckpoint(playerid);
    JobSetCheckpoint(playerid);
    return 1;
}

// ============================================================================
//  ОРЕНДА СКУТЕРІВ
// ============================================================================
public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
    new rentown = RentalOwner(vehicleid);
    if(!ispassenger && rentown != INVALID_PLAYER_ID && rentown != playerid)
    {
        RemovePlayerFromVehicle(playerid);
        SendClientMessage(playerid, COLOR_RED, "[Оренда] Цей транспорт орендовано іншим гравцем.");
        return 1;
    }
    if(!ispassenger && pInfo[playerid][pLogged] && !pInfo[playerid][pLicense]
        && GetScooterIndex(vehicleid) == -1
        && RentalOwner(vehicleid) != playerid
        && g_DriveVehicle[playerid] != vehicleid)
    {
        RemovePlayerFromVehicle(playerid);
        SendClientMessage(playerid, COLOR_RED,
            "[\xc0\xe2\xf2\xee\xf8\xea\xee\xeb\xe0] \xd3 \xe2\xe0\xf1 \xed\xe5\xec\xe0\xba \xe2\xee\xe4\xb3\xe9\xf1\xfc\xea\xe8\xf5 \xef\xf0\xe0\xe2! \xcf\xf0\xee\xe9\xe4\xb3\xf2\xfc \xf2\xe5\xee\xf0\xb3\xfe \xf2\xe0 \xef\xf0\xe0\xea\xf2\xe8\xf7\xed\xe8\xe9 \xb3\xf1\xef\xe8\xf2 \xe2 \xe0\xe2\xf2\xee\xf8\xea\xee\xeb\xb3.");
        return 1;
    }
    return 1;
}

public OnPlayerStateChange(playerid, t_PLAYER_STATE:newstate, t_PLAYER_STATE:oldstate)
{
    if(newstate == PLAYER_STATE_ONFOOT) CourierDismount(playerid);
    if(newstate == PLAYER_STATE_DRIVER)
    {
        new schoolcar = GetPlayerVehicleID(playerid);
        if(IsSchoolCar(schoolcar) && (g_DriveStage[playerid] <= 0 || g_DriveVehicle[playerid] != schoolcar))
        {
            RemovePlayerFromVehicle(playerid);
            SendClientMessage(playerid, COLOR_RED, "[Автошкола] Сідати в навчальний автомобіль можна тільки під час складання практичного іспиту!");
            return 1;
        }
        if(GetZsuTruck(schoolcar) != -1 && pInfo[playerid][pFraction] != FRAC_ZSU)
        {
            RemovePlayerFromVehicle(playerid);
            SendClientMessage(playerid, COLOR_RED, "[ЗСУ] Цей транспорт доступний тільки бійцям ЗСУ!");
            return 1;
        }
        MechTryStart(playerid);
        new busslot = BusSlotByVeh(GetPlayerVehicleID(playerid));
        if(busslot != -1)
        {
            if(!g_BusSuit[playerid])
            {
                RemovePlayerFromVehicle(playerid);
                SendClientMessage(playerid, COLOR_RED, "[Автобус] Спершу одягніть робочу форму біля дверей автостанції!");
                return 1;
            }
            if(g_BusVeh[playerid])
            {
                RemovePlayerFromVehicle(playerid);
                SendClientMessage(playerid, COLOR_RED, "[Автобус] У вас вже є орендований автобус. Завершити зміну: /busend.");
                return 1;
            }
            if(!pInfo[playerid][pLicense])
            {
                RemovePlayerFromVehicle(playerid);
                SendClientMessage(playerid, COLOR_RED, "[Автобус] Для роботи водія потрібні водійські права.");
                return 1;
            }
            g_BusPend[playerid] = true;
            ShowPlayerDialog(playerid, DIALOG_BUS_RENT, DIALOG_STYLE_MSGBOX, "Оренда автобуса", "Бажаєте орендувати цей автобус за 150 грн?", "Орендувати", "Вийти");
            return 1;
        }
        new rentown = RentalOwner(GetPlayerVehicleID(playerid));
        if(rentown != INVALID_PLAYER_ID && rentown != playerid)
        {
            RemovePlayerFromVehicle(playerid);
            SendClientMessage(playerid, COLOR_RED, "[Оренда] Цей транспорт орендовано іншим гравцем.");
            return 1;
        }
        RentalBack(playerid);
    }
    else if(oldstate == PLAYER_STATE_DRIVER && newstate == PLAYER_STATE_ONFOOT) RentalLeft(playerid);

    if(oldstate == PLAYER_STATE_DRIVER)
    {
        if(newstate == PLAYER_STATE_ONFOOT)
        {
            // Вийшов зі скутера - 3 хвилини на повернення
            for(new i = 0; i < SCOOTER_COUNT; i++)
            {
                if(g_ScooterRenter[i] != playerid || g_ScooterTimer[i]) continue;

                g_ScooterTimer[i] = SetTimerEx("OnScooterExpire", SCOOTER_TIME, false, "d", i);
                SendClientMessage(playerid, COLOR_YELLOW, "[Оренда] Ви вийшли зі скутера. Якщо не сядете назад протягом 3 хвилин, оренду буде скасовано.");
            }
        }
        else ReleaseScooter(playerid);
    }

    if(newstate != PLAYER_STATE_DRIVER && newstate != PLAYER_STATE_PASSENGER) return 1;

    if(newstate == PLAYER_STATE_DRIVER && pInfo[playerid][pLogged]
        && !pInfo[playerid][pLicense]
        && GetScooterIndex(GetPlayerVehicleID(playerid)) == -1
        && RentalOwner(GetPlayerVehicleID(playerid)) != playerid
        && g_DriveVehicle[playerid] != GetPlayerVehicleID(playerid))
    {
        RemovePlayerFromVehicle(playerid);
        SendClientMessage(playerid, COLOR_RED,
            "[\xc0\xe2\xf2\xee\xf8\xea\xee\xeb\xe0] \xc1\xe5\xe7 \xe2\xee\xe4\xb3\xe9\xf1\xfc\xea\xe8\xf5 \xef\xf0\xe0\xe2 \xe2\xe5\xe7\xf2\xe8 \xe0\xe2\xf2\xee\xec\xee\xe1\xb3\xeb\xe5\xec \xe7\xe0\xe1\xee\xf0\xee\xed\xe5\xed\xee.");
        return 1;
    }

    new idx = GetScooterIndex(GetPlayerVehicleID(playerid));
    if(idx == -1) return 1;

    if(newstate == PLAYER_STATE_PASSENGER)
    {
        // Пасажиром - лише на вже орендованому скутері
        if(g_ScooterRenter[idx] == INVALID_PLAYER_ID) RemovePlayerFromVehicle(playerid);
        return 1;
    }

    if(g_ScooterRenter[idx] != INVALID_PLAYER_ID && g_ScooterRenter[idx] != playerid)
    {
        SendClientMessage(playerid, COLOR_RED, "[Оренда] Цей скутер вже орендовано іншим гравцем.");
        RemovePlayerFromVehicle(playerid);
        return 1;
    }
    if(g_ScooterRenter[idx] == playerid)
    {
        // Повернувся до свого орендованого скутера - таймер скасовується
        if(g_ScooterTimer[idx])
        {
            KillTimer(g_ScooterTimer[idx]);
            g_ScooterTimer[idx] = 0;
            SendClientMessage(playerid, COLOR_GREEN, "[Оренда] Ви повернулися на скутер. Оренду продовжено.");
        }
        return 1;
    }

    new str[256];
    pInfo[playerid][pPendScooter] = idx;
    TogglePlayerControllable(playerid, false);

    format(str, sizeof str,
        "{FFFFFF}Оренда скутера Faggio коштує {33CC33}%d грн{FFFFFF}.\nОренда триває, доки ви перебуваєте на скутері.\n\nОрендувати скутер?",
        PRICE_SCOOTER);
    ShowPlayerDialog(playerid, DIALOG_SCOOTER, DIALOG_STYLE_MSGBOX, "Оренда скутера", str, "Орендувати", "Відмова");
    return 1;
}

public OnVehicleSpawn(vehicleid)
{
    new idx = GetScooterIndex(vehicleid);
    if(idx != -1)
    {
        g_ScooterRenter[idx] = INVALID_PLAYER_ID;
        if(g_ScooterTimer[idx])
        {
            KillTimer(g_ScooterTimer[idx]);
            g_ScooterTimer[idx] = 0;
        }
    }
    return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
    RentalVehicleDied(vehicleid);
    TruckTrailerDied(vehicleid);
    new zsu = GetZsuTruck(vehicleid);
    if(zsu != -1)
    {
        g_ZsuAmmo[zsu] = 0;
        g_ZsuMat[zsu] = 0;
        g_ZsuMed[zsu] = 0;
        ZsuUpdateTruckLabel(zsu);
    }
    new idx = GetScooterIndex(vehicleid);
    if(idx != -1 && g_ScooterRenter[idx] != INVALID_PLAYER_ID) ReleaseScooter(g_ScooterRenter[idx]);
    return 1;
}

// ============================================================================
//  ДІАЛОГИ
// ============================================================================
public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(Inv_OnDialogResponse(playerid, dialogid, response, listitem, inputtext)) return 1;
    // Діалоги авторизації - лише до входу, решта - лише після входу
    if(dialogid == DIALOG_REGISTER || dialogid == DIALOG_GENDER || dialogid == DIALOG_LOGIN)
    {
        if(pInfo[playerid][pLogged]) return 1;
    }
    else if(!pInfo[playerid][pLogged]) return 1;

    switch(dialogid)
    {
        case DIALOG_MINE: return MineDialog(playerid, response);
        case DIALOG_TRUCK: return TruckDialog(playerid, response);
        case DIALOG_TRUCK_CARGO: return TruckCargoDialog(playerid, response, listitem);
        case DIALOG_ZSU_WEAR: return ZsuWearDialog(playerid, response);
        case DIALOG_ZSU_MATS: return ZsuMatsDialog(playerid, response, listitem);
        case DIALOG_ZSU_STOCK: return ZsuStockDialog(playerid, response, listitem);
        case DIALOG_HOUSE_DOOR: return HouseDoorDialog(playerid, response);
        case DIALOG_HOUSE_MENU: return HouseMenuDialog(playerid, response, listitem);
        case DIALOG_HOUSE_SELL: return HouseSellDialog(playerid, response);
        case DIALOG_HOUSE_OFFER: return HouseOfferDialog(playerid, response);
        case DIALOG_JOB_WEAR: return JobWearDialog(playerid, response);
        case DIALOG_MECH_OFFER: return MechOfferDialog(playerid, response);
        case DIALOG_BIZ_DOOR, DIALOG_BIZ_BUY, DIALOG_BIZ_SHOP, DIALOG_BIZ_MANAGE, DIALOG_BIZ_SELL:
            return BizDialog(playerid, dialogid, response, listitem);
        case DIALOG_SPAWN:
        {
            if(pSpawnChoice[playerid] != -1) return 1; // захист від повторних відповідей
            pSpawnChoice[playerid] = 0;
            if(response && listitem > 0)
            {
                new n = 1;
                if(pInfo[playerid][pHouse] != NO_HOUSE)
                {
                    if(listitem == n) pSpawnChoice[playerid] = 1;
                    n++;
                }
                if(pInfo[playerid][pAdmin] >= 1 && listitem == n) pSpawnChoice[playerid] = 2;
            }
            return DoSpawn(playerid);
        }
        case DIALOG_REGISTER:
        {
            if(pInfo[playerid][pHasAccount]) return 1;
            if(!response) return KickDelayed(playerid);

            new len = strlen(inputtext);
            if(len < PASS_MIN || len > PASS_MAX)
            {
                return ShowRegisterDialog(playerid, "{FF4040}Пароль має містити від 6 до 24 символів!");
            }

            format(pInfo[playerid][pTempPass], 25, "%s", inputtext);
            return ShowGenderDialog(playerid);
        }
        case DIALOG_GENDER:
        {
            if(pInfo[playerid][pHasAccount] || pInfo[playerid][pTempPass][0] == EOS) return 1;
            if(!response) return ShowRegisterDialog(playerid);

            pInfo[playerid][pGender] = (listitem == 1) ? GENDER_FEMALE : GENDER_MALE;
            return SkinSelectStart(playerid);
        }
        case DIALOG_LOGIN:
        {
            if(!pInfo[playerid][pHasAccount]) return 1;
            if(!response) return KickDelayed(playerid);

            if(inputtext[0] == EOS)
            {
                return ShowLoginDialog(playerid, "{FF4040}Введіть пароль!");
            }

            new hash[65];
            SHA256_PassHash(inputtext, pInfo[playerid][pSalt], hash, sizeof hash);

            if(!strcmp(hash, pInfo[playerid][pPass], false))
            {
                return LoginSuccess(playerid);
            }

            pInfo[playerid][pAttempts]++;
            if(pInfo[playerid][pAttempts] >= MAX_ATTEMPTS)
            {
                SendClientMessage(playerid, COLOR_RED, "Ви вичерпали всі спроби входу. Вас відключено від сервера.");
                return KickDelayed(playerid);
            }

            new err[128], msg[128];
            format(err, sizeof err, "{FF4040}Невірний пароль! Залишилось спроб: {FFFFFF}%d", MAX_ATTEMPTS - pInfo[playerid][pAttempts]);
            ShowLoginDialog(playerid, err);

            format(msg, sizeof msg, "Невірний пароль! Спроба %d з %d.", pInfo[playerid][pAttempts], MAX_ATTEMPTS);
            SendClientMessage(playerid, COLOR_RED, msg);
            return 1;
        }
        case DIALOG_STSCOOTER:
        {
            if(!g_StScPend[playerid]) return 1;
            g_StScPend[playerid] = false;
            if(!response) return 1;
            if(g_StScooter[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Оренда] У вас вже є орендований скутер.");
            if(IsPlayerInAnyVehicle(playerid) || !IsPlayerInRangeOfPoint(playerid, 8.0, POS_ST_SCOOTER)) return 1;
            if(pInfo[playerid][pMoney] < PRICE_SCOOTER)
            {
                new msg[96];
                format(msg, sizeof msg, "[Оренда] Недостатньо коштів! Потрібно %d грн.", PRICE_SCOOTER);
                return SendClientMessage(playerid, COLOR_RED, msg);
            }

            new veh = CreateVehicle(SCOOTER_MODEL, ST_SC_SPAWN, 1, 1, -1);
            if(veh == INVALID_VEHICLE_ID) return SendClientMessage(playerid, COLOR_RED, "[Оренда] Не вдалося створити скутер. Спробуйте пізніше.");

            AddMoney(playerid, -PRICE_SCOOTER);
            g_StScooter[playerid] = veh;
            g_LastVeh[playerid] = veh;
            LinkVehicleToInterior(veh, 0);
            SetVehicleVirtualWorld(veh, 0);
            PutPlayerInVehicle(playerid, veh, 0);
            SavePlayer(playerid);
            return SendClientMessage(playerid, COLOR_GREEN, "[Оренда] Ви орендували скутер за 50 грн. Гарної поїздки!");
        }
        case DIALOG_BUS_WEAR:
        {
            if(!response) return 1;
            if(!IsPlayerInRangeOfPoint(playerid, 8.0, POS_BUS_WEAR)) return 1;
            if(g_BusSuit[playerid])
            {
                BusFinishShift(playerid);
                return SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Зміну завершено. Автобус повернуто, звичайний одяг відновлено.");
            }
            if(pInfo[playerid][pWorking] || pFracDuty[playerid] || g_MineStage[playerid] || g_TruckSuit[playerid]) return 1;
            g_BusSuit[playerid] = true;
            SetPlayerSkin(playerid, BUS_SKIN);
            return SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Ви одягли синій робочий костюм водія автобуса. Сідайте за кермо вільного автобуса на парковці.");
        }
        case DIALOG_BUS_RENT:
        {
            if(!g_BusPend[playerid]) return 1;
            g_BusPend[playerid] = false;
            new vehid = GetPlayerVehicleID(playerid), slot = BusSlotByVeh(vehid);
            if(slot == -1 || GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return 1;
            if(!response || !g_BusSuit[playerid] || g_BusVeh[playerid])
            {
                RemovePlayerFromVehicle(playerid);
                return 1;
            }
            if(pInfo[playerid][pMoney] < PRICE_BUS)
            {
                RemovePlayerFromVehicle(playerid);
                return SendClientMessage(playerid, COLOR_RED, "[Автобус] Недостатньо коштів! Потрібно 150 грн.");
            }
            AddMoney(playerid, -PRICE_BUS);
            g_BusSlotVeh[slot] = 0;
            pBusVehicle[playerid] = vehid;
            g_LastVeh[playerid] = vehid;
            SetTimerEx("RespawnBusSlot", BUS_RESPAWN_TIME, false, "i", slot);
            SavePlayer(playerid);
            SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Ви орендували автобус за 150 грн. Оберіть маршрут.");
            return ShowBusRouteDialog(playerid);
        }
        case DIALOG_BUS_ROUTE:
        {
            if(!response) return SendClientMessage(playerid, COLOR_GREY, "[Автобус] Обрати маршрут можна пізніше командою /busroute.");
            if(!g_BusSuit[playerid] || !g_BusVeh[playerid]) return 1;
            if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != g_BusVeh[playerid])
                return SendClientMessage(playerid, COLOR_RED, "[Автобус] Сядьте за кермо свого автобуса і введіть /busroute.");
            if(listitem < 0 || listitem > 1) return 1;
            return BusStartRoute(playerid, listitem + 1);
        }
        case DIALOG_FRAC_DUTY:
        {
            if(!response) return 1;
            new f = pInfo[playerid][pFraction];
            if(f < 1 || f > FRAC_BUILDINGS || GetPlayerVirtualWorld(playerid) != g_FracVW[f]
                || !IsPlayerInRangeOfPoint(playerid, 8.0, g_FracWear[f][0], g_FracWear[f][1], g_FracWear[f][2])) return 1;
            return FractionDuty(playerid, f);
        }
        case DIALOG_FRAC_STOCK:
        {
            if(!response) return 1;
            new f = pInfo[playerid][pFraction];
            if(f < 1 || f > FRAC_BUILDINGS) return 1;
            if(!pFracDuty[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Склад] Спочатку одягніть службову форму у роздягальні!");
            if(GetPlayerVirtualWorld(playerid) != g_FracVW[f]
                || !IsPlayerInRangeOfPoint(playerid, 8.0, g_FracWear[f][0] + 3.0, g_FracWear[f][1], g_FracWear[f][2])) return 1;

            switch(listitem)
            {
                case 0: SetPlayerArmour(playerid, 100.0);
                case 1: GivePlayerWeapon(playerid, WEAPON_NITESTICK, 1);
                case 2: GivePlayerWeapon(playerid, WEAPON_DEAGLE, 150);
                case 3: GivePlayerWeapon(playerid, WEAPON_M4, 300);
                case 4:
                {
                    SetPlayerArmour(playerid, 100.0);
                    GivePlayerWeapon(playerid, WEAPON_NITESTICK, 1);
                    GivePlayerWeapon(playerid, WEAPON_DEAGLE, 150);
                    GivePlayerWeapon(playerid, WEAPON_M4, 300);
                }
            }
            SendClientMessage(playerid, COLOR_GREEN, "[Склад] Спорядження видано.");
            return ShowFracStock(playerid, f);
        }
        case DIALOG_MENU:
        {
            return 1;
        }
        case DIALOG_QUEST:
        {
            new st = pInfo[playerid][pQuest];
            if(!response || st < 0 || st >= 6 || g_QuestTour[playerid]) return 1;

            if(!pInfo[playerid][pQuestStarted])
            {
                if(listitem == 0)
                {
                    pInfo[playerid][pQuestStarted] = true;
                    pInfo[playerid][pQuestProg] = 0;
                    SavePlayer(playerid);
                    SendClientMessage(playerid, COLOR_GREEN, "[Квест] Завдання розпочато!");
                    if(st == 0) StartQuestTour(playerid);
                }
                else QuestShowGPS(playerid);
                return 1;
            }

            switch(listitem)
            {
                case 0: // Здати виконане завдання
                {
                    if(st == 0)
                    {
                        StartQuestTour(playerid);
                    }
                    else if(st == 1)
                    {
                        if(pInfo[playerid][pPassport]) QuestComplete(playerid);
                        else SendClientMessage(playerid, COLOR_RED, "[Квест] Завдання ще не виконано: паспорт не оформлено.");
                    }
                    else if(st == 2)
                    {
                        if(pInfo[playerid][pLicense]) QuestComplete(playerid);
                        else SendClientMessage(playerid, COLOR_RED, "[Квест] Завдання ще не виконано: іспит в автошколі не складено.");
                    }
                    else
                    {
                        if(pInfo[playerid][pQuestProg] < g_QNeed[st] || !IsPlayerInRangeOfPoint(playerid, 10.0, POS_NPC))
                            SendClientMessage(playerid, COLOR_RED, "[Квест] Завдання ще не виконано.");
                        else QuestComplete(playerid);
                    }
                }
                case 1: QuestShowGPS(playerid);
                case 2: // Відмінити завдання
                {
                    pInfo[playerid][pQuestStarted] = false;
                    pInfo[playerid][pQuestProg] = 0;
                    DisablePlayerCheckpoint(playerid);
                    SavePlayer(playerid);
                    SendClientMessage(playerid, COLOR_YELLOW, "[Квест] Завдання скасовано, прогрес скинуто.");
                }
            }
            return 1;
        }
        case DIALOG_AGE:
        {
            if(!response || !PassportPlaceOk(playerid)) return 1;
            if(!IsNumericString(inputtext)) return ShowPassportAge(playerid, "{FF3333}Введіть лише число!\n\n");
            new age = strval(inputtext);
            if(age < 18 || age > 90) return ShowPassportAge(playerid, "{FF3333}Вік має бути від 18 до 90 років!\n\n");
            g_PassAge[playerid] = age;
            return ShowPassportResidence(playerid);
        }
        case DIALOG_PASS_RESID:
        {
            if(!PassportPlaceOk(playerid)) return 1;
            if(!response) return ShowPassportAge(playerid);
            if(listitem < 0 || listitem > 3) return ShowPassportResidence(playerid);
            g_PassResid[playerid] = listitem;
            return ShowPassportForm(playerid);
        }
        case DIALOG_PASS_FORM:
        {
            if(!response || !PassportPlaceOk(playerid)) return 1;
            if(g_PassAge[playerid] < 18 || g_PassAge[playerid] > 90) return ShowPassportAge(playerid);
            if(pInfo[playerid][pMoney] < 200) return SendClientMessage(playerid, COLOR_RED, "[Мерія] Для оформлення потрібно $200.");
            AddMoney(playerid, -200);
            pInfo[playerid][pAge] = g_PassAge[playerid];
            pInfo[playerid][pPassport] = 1;
            pResidence[playerid] = g_PassResid[playerid] + 1;
            new rquery[128];
            mysql_format(g_SQL, rquery, sizeof rquery, "UPDATE `accounts` SET `residence` = %d WHERE `id` = %d LIMIT 1",
                pResidence[playerid], pInfo[playerid][pID]);
            mysql_tquery(g_SQL, rquery);
            SyncDocuments(playerid);
            SendClientMessage(playerid, COLOR_GREEN, "[Мерія] Паспорт оформлено, дані збережено в акаунті.");
            if(pInfo[playerid][pQuestStarted]) QuestComplete(playerid);
            else
            {
                SavePlayer(playerid);
                SendClientMessage(playerid, COLOR_YELLOW, "[Квест] Щоб зарахувати цей етап, візьміть завдання у квестового персонажа (/quest).");
            }
            return 1;
        }
        case DIALOG_REPORT_INPUT:
        {
            if(!response) return 1;
            if(pInfo[playerid][pMuteTime] > 0)
                return SendClientMessage(playerid, COLOR_RED, "[Репорт] Ви не можете надсилати репорти під час муту.");
            return SubmitReport(playerid, inputtext);
        }
        case DIALOG_REPORT_LIST:
        {
            if(!response || listitem < 0 || listitem >= gReportCount[playerid]) return 1;
            new targetid = gReportList[playerid][listitem];
            if(!IsPlayerConnected(targetid) || !gReports[targetid][rActive]) return ShowReports(playerid);
            return ShowReportActions(playerid, targetid);
        }
        case DIALOG_REPORT_ACTION:
        {
            if(!response) return ShowReports(playerid);
            new targetid = gReportTarget[playerid];
            if(targetid < 0 || targetid >= MAX_PLAYERS || !IsPlayerConnected(targetid) || !gReports[targetid][rActive])
                return ShowReports(playerid);
            switch(listitem)
            {
                case 0:
                {
                    SendClientMessage(targetid, COLOR_GREEN, "Вітаю шановний гравець ! Вже працюю по вашій скарзі");
                    CloseReport(targetid);
                    AddAdminReportStat(playerid);
                    return StartAdminSpectate(playerid, targetid);
                }
                case 1:
                {
                    ShowPlayerDialog(playerid, DIALOG_REPORT_REPLY, DIALOG_STYLE_INPUT,
                        "Відповідь на репорт", "Введіть текст відповіді гравцю:", "Надіслати", "Скасувати");
                    return 1;
                }
                case 2: return StartAdminSpectate(playerid, targetid);
                case 3:
                {
                    CloseReport(targetid);
                    SendClientMessage(targetid, COLOR_YELLOW, "[Репорт] Ваше звернення закрито адміністрацією.");
                    SendClientMessage(playerid, COLOR_GREEN, "[Репорт] Звернення закрито.");
                    return ShowReports(playerid);
                }
            }
            return 1;
        }
        case DIALOG_REPORT_REPLY:
        {
            if(!response) return 1;
            new targetid = gReportTarget[playerid];
            if(targetid < 0 || targetid >= MAX_PLAYERS || !IsPlayerConnected(targetid))
                return SendClientMessage(playerid, COLOR_RED, "[Репорт] Гравець більше не в мережі.");
            if(!inputtext[0])
                return SendClientMessage(playerid, COLOR_RED, "[Репорт] Введіть текст відповіді.");
            new aname[MAX_PLAYER_NAME + 1], msg[320];
            GetPlayerName(playerid, aname, sizeof aname);
            format(msg, sizeof msg, "[Адміністрація] %s %s[%d]: %s",
                g_AdminRank[pInfo[playerid][pAdmin]], aname, playerid, inputtext);
            SendClientMessage(targetid, COLOR_GREEN, msg);
            if(gReports[targetid][rActive]) CloseReport(targetid);
            AddAdminReportStat(playerid);
            SendClientMessage(playerid, COLOR_GREEN, "[Репорт] Відповідь надіслано.");
            return ShowReports(playerid);
        }
        case DIALOG_ASTATS: return 1;
        case DIALOG_THEORY1:
        {
            new stage = g_TheoryStage[playerid];
            if(!response)
            {
                g_TheoryStage[playerid] = 0;
                g_TheoryErr[playerid] = 0;
                return 1;
            }
            if(stage < 1 || stage > PDR_COUNT || !pInfo[playerid][pLogged]) return 1;
            if(listitem == 0) return ShowTheoryDialog(playerid, stage); // клік по рядку питання

            if(listitem - 1 != g_PdrRight[stage - 1])
            {
                g_TheoryErr[playerid]++;
                if(g_TheoryErr[playerid] > PDR_MAX_ERRORS)
                {
                    g_TheoryStage[playerid] = 0;
                    g_TheoryErr[playerid] = 0;
                    SendClientMessage(playerid, COLOR_RED, "[Автошкола] Ви припустилися понад 2 помилок. Теорію не складено, спробуйте ще раз.");
                    return 1;
                }
                new emsg[96];
                format(emsg, sizeof emsg, "[Автошкола] Неправильна відповідь! Помилок: %d з %d допустимих.", g_TheoryErr[playerid], PDR_MAX_ERRORS);
                SendClientMessage(playerid, COLOR_RED, emsg);
            }

            if(stage >= PDR_COUNT)
            {
                g_TheoryStage[playerid] = 0;
                g_TheoryErr[playerid] = 0;
                return DriveStartPractice(playerid);
            }
            return ShowTheoryDialog(playerid, stage + 1);
        }
        case DIALOG_PASSPORT:
        {
            if(!response || pInfo[playerid][pPassport]
                || GetPlayerInterior(playerid) != 3
                || GetPlayerVirtualWorld(playerid) != 10
                || !IsPlayerInRangeOfPoint(playerid, 6.0, 362.0, 173.80, 1008.38)) return 1;

            new msg[96];
            if(pInfo[playerid][pMoney] < PRICE_PASSPORT)
            {
                format(msg, sizeof msg, "[Мерія] Недостатньо коштів! Потрібно %d грн.", PRICE_PASSPORT);
                return SendClientMessage(playerid, COLOR_RED, msg);
            }

            AddMoney(playerid, -PRICE_PASSPORT);
            pInfo[playerid][pPassport] = 1;
            SyncDocuments(playerid);
            format(msg, sizeof msg, "[Мерія] Ви оформили паспорт громадянина України. Витрачено %d грн.", PRICE_PASSPORT);
            SendClientMessage(playerid, COLOR_GREEN, msg);

            if(pInfo[playerid][pQuest] == 0) QuestComplete(playerid);
            else SavePlayer(playerid);
            return 1;
        }
        case DIALOG_LICENSE:
        {
            // Старий діалог не видає права без теорії та практики.
            return 1;
            if(!response || !pInfo[playerid][pPassport] || pInfo[playerid][pLicense] || !IsPlayerInRangeOfPoint(playerid, 6.0, POS_SCHOOL)) return 1;

            new msg[96];
            if(pInfo[playerid][pMoney] < PRICE_LICENSE)
            {
                format(msg, sizeof msg, "[Автошкола] Недостатньо коштів! Потрібно %d грн.", PRICE_LICENSE);
                return SendClientMessage(playerid, COLOR_RED, msg);
            }

            AddMoney(playerid, -PRICE_LICENSE);
            pInfo[playerid][pLicense] = 1;
            format(msg, sizeof msg, "[Автошкола] Ви склали іспит і отримали водійські права. Витрачено %d грн.", PRICE_LICENSE);
            SendClientMessage(playerid, COLOR_GREEN, msg);

            if(pInfo[playerid][pQuest] == 1) QuestComplete(playerid);
            else SavePlayer(playerid);
            return 1;
        }
        case DIALOG_JOB:
        {
            if(!response || pInfo[playerid][pQuest] < 3 || !IsPlayerInRangeOfPoint(playerid, 6.0, POS_JOB)) return 1;

            SendClientMessage(playerid, COLOR_GREEN, "[Склад] Ви влаштувалися на роботу вантажника. Ласкаво просимо до команди!");

            SetWorkShift(playerid, true);
            SendClientMessage(playerid, COLOR_GREEN, "[Склад] Вам видано форму автослюсаря.");
            return 1;
        }
        case DIALOG_SHIFT:
        {
            if(!response || pInfo[playerid][pQuest] < 3 || !IsPlayerInRangeOfPoint(playerid, 6.0, POS_JOB)) return 1;

            if(pInfo[playerid][pWorking])
            {
                SetWorkShift(playerid, false);
                SendClientMessage(playerid, COLOR_GREEN, "[Склад] Зміну завершено. Ви повернули свій звичайний одяг.");
            }
            else
            {
                SetWorkShift(playerid, true);
                SendClientMessage(playerid, COLOR_GREEN, "[Склад] Зміну розпочато. Вам видано форму автослюсаря.");
            }
            return 1;
        }
        case DIALOG_GPS:
        {
            if(!response) return 1;
            switch(listitem)
            {
                case 0: ShowPlayerDialog(playerid, DIALOG_GPS_PLACES, DIALOG_STYLE_LIST, "GPS | [1] Важливі місця", "[1] Вокзал\n[2] Мерія\n[3] Автошкола\n[4] Центральний ринок", "Обрати", "Назад");
                case 1: ShowPlayerDialog(playerid, DIALOG_GPS_NEWBIE, DIALOG_STYLE_LIST, "GPS | [2] Роботи для новачків", "[1] Вантажник\n[2] Шахтар (Кар'єр)\n[3] Лісопилка\n[4] Завод\n[5] Кур'єр\n[6] Водій автобуса", "Обрати", "Назад");
                case 2: ShowPlayerDialog(playerid, DIALOG_GPS_JOBS, DIALOG_STYLE_LIST, "GPS | [3] Роботи", "[1] Далекобійник\n[2] Водій трамваю\n[3] Автослюсар\n[4] Пошта", "Обрати", "Назад");
                case 3: ShowPlayerDialog(playerid, DIALOG_GPS_FRAC, DIALOG_STYLE_LIST, "GPS | [4] Фракції", "[1] Обласна поліція\n[2] Служба Безпеки України\n[3] Анти-Корупційне бюро\n[4] Державна прикордонна служба\n[5] Збройні Сили України", "Обрати", "Назад");
            }
            return 1;
        }
        case DIALOG_GPS_PLACES:
        {
            if(!response) return ShowGPSMenu(playerid);
            switch(listitem)
            {
                case 0: SetGPS(playerid, 0);   // Вокзал
                case 1: SetGPS(playerid, 1);   // Мерія
                case 2: SetGPS(playerid, 2);   // Автошкола
                case 3: SetGPS(playerid, 11);  // Центральний ринок
            }
            return 1;
        }
        case DIALOG_GPS_NEWBIE:
        {
            if(!response) return ShowGPSMenu(playerid);
            switch(listitem)
            {
                case 0: SetGPS(playerid, 3);   // Вантажник
                case 1: SetGPS(playerid, 10);  // Шахтар (Кар'єр)
                case 2: SetGPS(playerid, 13);  // Лісопилка
                case 3: SetGPS(playerid, 14);  // Завод
                case 4: SetGPS(playerid, 12);  // Кур'єр
                case 5: SetGPS(playerid, 9);   // Водій автобуса
            }
            return 1;
        }
        case DIALOG_GPS_JOBS:
        {
            if(!response) return ShowGPSMenu(playerid);
            switch(listitem)
            {
                case 0: SetGPS(playerid, 8);   // Далекобійник
                case 1: SetGPS(playerid, 17);  // Водій трамваю
                case 2: SetGPS(playerid, 15);  // Автослюсар
                case 3: SetGPS(playerid, 16);  // Пошта
            }
            return 1;
        }
        case DIALOG_GPS_FRAC:
        {
            if(!response) return ShowGPSMenu(playerid);
            if(listitem >= 0 && listitem <= 3) SetGPS(playerid, 4 + listitem); // НПУ, СБУ, НАБУ, ДПСУ
            else if(listitem == 4) SetGPS(playerid, 18);                       // ЗСУ
            return 1;
        }
        case DIALOG_SCOOTER:
        {
            new idx = pInfo[playerid][pPendScooter];
            pInfo[playerid][pPendScooter] = -1;
            TogglePlayerControllable(playerid, true);

            if(idx < 0 || idx >= SCOOTER_COUNT) return 1;
            if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != g_Scooter[idx]) return 1;

            if(!response)
            {
                RemovePlayerFromVehicle(playerid);
                return SendClientMessage(playerid, COLOR_GREY, "[Оренда] Ви відмовилися від оренди скутера.");
            }
            if(g_ScooterRenter[idx] != INVALID_PLAYER_ID)
            {
                RemovePlayerFromVehicle(playerid);
                return SendClientMessage(playerid, COLOR_RED, "[Оренда] Цей скутер вже орендовано іншим гравцем.");
            }

            new msg[128];
            if(pInfo[playerid][pMoney] < PRICE_SCOOTER)
            {
                RemovePlayerFromVehicle(playerid);
                format(msg, sizeof msg, "[Оренда] Недостатньо коштів! Потрібно %d грн.", PRICE_SCOOTER);
                return SendClientMessage(playerid, COLOR_RED, msg);
            }

            AddMoney(playerid, -PRICE_SCOOTER);
            g_ScooterRenter[idx] = playerid;
            SavePlayer(playerid);

            format(msg, sizeof msg, "[Оренда] Ви орендували скутер за %d грн. Гарної поїздки!", PRICE_SCOOTER);
            return SendClientMessage(playerid, COLOR_GREEN, msg);
        }
    }
    return 0;
}

// ============================================================================
//  ОБРОБКА КОМАНД (Pawn.CMD)
// ============================================================================
public OnPlayerCommandReceived(playerid, cmd[], params[], flags)
{
    if(!pInfo[playerid][pLogged])
    {
        SendClientMessage(playerid, COLOR_RED, "Команди доступні лише після авторизації!");
        return 0;
    }
    if(pInfo[playerid][pPendScooter] != -1)
    {
        SendClientMessage(playerid, COLOR_RED, "Спершу дайте відповідь у діалозі оренди скутера!");
        return 0;
    }
    return 1;
}

public OnPlayerCommandPerformed(playerid, cmd[], params[], result, flags)
{
    if(result == -1)
    {
        SendClientMessage(playerid, COLOR_RED, "Невідома команда! Використовуйте /menu для перегляду меню.");
    }
    return 1;
}

CMD:menu(playerid, params[])
{
    new name[MAX_PLAYER_NAME + 1], gender[12], pass[4], lic[4], rank[24], quest[24], str[1024];
    new st = pInfo[playerid][pQuest];

    GetPlayerName(playerid, name, sizeof name);
    GetGenderName(pInfo[playerid][pGender], gender, sizeof gender);
    YesNo(pInfo[playerid][pPassport], pass, sizeof pass);
    YesNo(pInfo[playerid][pLicense], lic, sizeof lic);

    if(pInfo[playerid][pFraction] == FRAC_ZSU) format(rank, sizeof rank, "%s", g_ZsuRank[pInfo[playerid][pRank]]);
    else if(pInfo[playerid][pFraction]) format(rank, sizeof rank, "%d", pInfo[playerid][pRank]);
    else format(rank, sizeof rank, "-");

    if(st < 6) format(quest, sizeof quest, "етап %d з 6", st + 1);
    else format(quest, sizeof quest, "виконано");

    format(str, sizeof str,
        "{FFD700}"SERVER_NAME"\n\n{FFFFFF}Нікнейм: {33CC33}%s\n{FFFFFF}ID акаунта: {33CC33}%d\n{FFFFFF}Ігровий ID: {33CC33}%d\n{FFFFFF}Стать: {33CC33}%s\n{FFFFFF}Рівень: {33CC33}%d\n{FFFFFF}Досвід: {33CC33}%d\n{FFFFFF}Готівка: {33CC33}%d грн\n{FFFFFF}Скін: {33CC33}%d\n{FFFFFF}Паспорт: {33CC33}%s\n{FFFFFF}Водійські права: {33CC33}%s\n{FFFFFF}Фракція: {33CC33}%s\n{FFFFFF}Ранг: {33CC33}%s\n{FFFFFF}Квест: {33CC33}%s\n{FFFFFF}Адмін-ранг: {33CC33}%s",
        name, pInfo[playerid][pID], playerid, gender,
        pInfo[playerid][pLevel], pInfo[playerid][pExp], pInfo[playerid][pMoney], pInfo[playerid][pSkin],
        pass, lic, g_FractionName[pInfo[playerid][pFraction]], rank, quest, g_AdminRank[pInfo[playerid][pAdmin]]);

    ShowPlayerDialog(playerid, DIALOG_MENU, DIALOG_STYLE_MSGBOX,
        "Меню гравця | "SERVER_NAME, str, "Закрити", "");
    return 1;
}

CMD:mm(playerid, params[])
{
    return callcmd::menu(playerid, params);
}

CMD:quest(playerid, params[])
{
    if(!pInfo[playerid][pLogged]) return 1;
    return ShowQuestDialog(playerid);
}

CMD:showpass(playerid, params[])
{
    new id = strval(params), name[MAX_PLAYER_NAME + 1], msg[144], Float:x, Float:y, Float:z;
    if(!IsNumericString(params) || !IsPlayerConnected(id) || !pInfo[id][pLogged]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /showpass [ID]");
    if(!pInfo[playerid][pPassport]) return SendClientMessage(playerid, COLOR_RED, "У вас немає паспорта!");
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id)) return SendClientMessage(playerid, COLOR_RED, "Гравець задалеко!");
    GetPlayerName(playerid, name, sizeof name);
    new first[MAX_PLAYER_NAME + 1], last[MAX_PLAYER_NAME + 1], str[256], pos = strfind(name, "_");
    if(pos > 0)
    {
        strmid(first, name, 0, pos, sizeof first);
        strmid(last, name, pos + 1, strlen(name), sizeof last);
    }
    else
    {
        format(first, sizeof first, "%s", name);
        format(last, sizeof last, "-");
    }
    format(str, sizeof str, "{FFFFFF}Ім'я: {33CC33}%s\n{FFFFFF}Прізвище: {33CC33}%s\n{FFFFFF}Вік: {33CC33}%d\n{FFFFFF}Громадянство: {33CC33}Україна", first, last, pInfo[playerid][pAge]);
    ShowPlayerDialog(id, DIALOG_MENU, DIALOG_STYLE_MSGBOX, "Паспорт", str, "Закрити", "");
    return SendClientMessage(playerid, COLOR_GREEN, "Ви показали паспорт.");
}

CMD:showlic(playerid, params[])
{
    new id = strval(params), name[MAX_PLAYER_NAME + 1], msg[144], Float:x, Float:y, Float:z;
    if(!IsNumericString(params) || !IsPlayerConnected(id) || !pInfo[id][pLogged]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /showlic [ID]");
    if(!pInfo[playerid][pLicense]) return SendClientMessage(playerid, COLOR_RED, "У вас немає водійських прав!");
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id)) return SendClientMessage(playerid, COLOR_RED, "Гравець задалеко!");
    GetPlayerName(playerid, name, sizeof name);
    format(msg, sizeof msg, "[Права] %s (ID %d) показує водійські права: категорія B.", name, playerid);
    SendClientMessage(id, COLOR_YELLOW, msg);
    return SendClientMessage(playerid, COLOR_GREEN, "Ви показали водійські права.");
}

// Якщо фура застрягла: ставить її рівно й трохи піднімає на місці
CMD:truckfix(playerid, params[])
{
    if(!IsInOwnTruck(playerid)) return SendClientMessage(playerid, COLOR_RED, "[Далекобійник] Сядьте за кермо своєї фури.");
    new veh = g_TruckVeh[playerid], Float:x, Float:y, Float:z, Float:ang;
    GetVehiclePos(veh, x, y, z);
    GetVehicleZAngle(veh, ang);
    SetVehiclePos(veh, x, y, z + 1.5);
    SetVehicleZAngle(veh, ang);
    SetVehicleVelocity(veh, 0.0, 0.0, 0.0);
    SetVehicleAngularVelocity(veh, 0.0, 0.0, 0.0);
    return SendClientMessage(playerid, COLOR_GREEN, "[Далекобійник] Фуру вирівняно.");
}

CMD:quitjob(playerid, params[])
{
    if(JobStop(playerid)) return SendClientMessage(playerid, COLOR_GREEN, "[Робота] Зміну завершено. Орендоване повернуто, одяг відновлено.");
    if(TruckStop(playerid)) return SendClientMessage(playerid, COLOR_GREEN, "[Далекобійник] Зміну завершено. Фуру повернуто, одяг відновлено.");
    if(MineStop(playerid)) return SendClientMessage(playerid, COLOR_GREEN, "[Кар'єр] Зміну завершено. Ви повернули свій одяг.");
    if(!pInfo[playerid][pWorking]) return SendClientMessage(playerid, COLOR_GREY, "[Робота] Ви не на зміні.");

    SetWorkShift(playerid, false);
    return SendClientMessage(playerid, COLOR_GREEN, "[Робота] Зміну завершено. Ви повернули свій звичайний одяг.");
}

CMD:repair(playerid, params[])
{
    if(params[0] != EOS) return MechOffer(playerid, params);
    if(!pRepairKit[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Ремонт] У вас немає ремкомплекту.");
    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessage(playerid, COLOR_RED, "[Ремонт] Сядьте за кермо авто.");
    RepairVehicle(GetPlayerVehicleID(playerid));
    pRepairKit[playerid]--;
    SaveItems(playerid);
    return SendClientMessage(playerid, COLOR_GREEN, "[Ремонт] Авто відремонтовано.");
}

CMD:gps(playerid, params[])
{
    if(params[0] != EOS && !
strcmp(params, "off", true))
    {
        DisablePlayerCheckpoint(playerid);
        SendClientMessage(playerid, COLOR_GREY, "[GPS] Маршрут скасовано.");
        if(g_MineStage[playerid]) MineSetCheckpoint(playerid);
        TruckSetCheckpoint(playerid);
        JobSetCheckpoint(playerid);
        return 1;
    }

    ShowGPSMenu(playerid);
    return 1;
}

CMD:busroute(playerid, params[])
{
    if(!g_BusSuit[playerid] || !g_BusVeh[playerid]) return SendClientMessage(playerid, COLOR_RED, "[Автобус] Ви не орендували автобус.");
    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != g_BusVeh[playerid])
        return SendClientMessage(playerid, COLOR_RED, "[Автобус] Сядьте за кермо свого автобуса.");
    return ShowBusRouteDialog(playerid);
}

CMD:busend(playerid, params[])
{
    if(!g_BusSuit[playerid]) return SendClientMessage(playerid, COLOR_GREY, "[Автобус] Ви не на зміні водія автобуса.");
    BusFinishShift(playerid);
    return SendClientMessage(playerid, COLOR_GREEN, "[Автобус] Зміну завершено. Автобус повернуто, звичайний одяг відновлено.");
}

CMD:givemoney(playerid, params[])
{
    if(params[0] == EOS || !IsNumericString(params) || strlen(params) > 9)
    {
        SendClientMessage(playerid, COLOR_GREY, "Використання: /givemoney [сума]");
        return 1;
    }

    new amount = strval(params);
    if(amount < 1 || amount > MAX_GIVE_AMOUNT)
    {
        new msg[96];
        format(msg, sizeof msg, "Сума має бути від 1 до %d грн!", MAX_GIVE_AMOUNT);
        SendClientMessage(playerid, COLOR_RED, msg);
        return 1;
    }

    if(pInfo[playerid][pMoney] + amount > MAX_TOTAL_MONEY)
    {
        SendClientMessage(playerid, COLOR_RED, "Перевищено максимально допустиму суму готівки!");
        return 1;
    }

    pInfo[playerid][pMoney] += amount;
    GivePlayerMoney(playerid, amount);
    SavePlayer(playerid);

    new msg[144];
    format(msg, sizeof msg, "Ви отримали {FFFFFF}%d грн{33CC33}. Тепер у вас: {FFFFFF}%d грн{33CC33}.", amount, pInfo[playerid][pMoney]);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    return 1;
}


// ============================================================================
//  АДМІН-КОМАНДИ
// ============================================================================
CMD:makeadmin(playerid, params[])
{
    new myLvl = pInfo[playerid][pAdmin];
    if(myLvl >= MAX_ADMIN_LEVEL && !IsOwnerName(playerid)) myLvl = 8;
    if(myLvl < 6) return SendClientMessage(playerid, COLOR_RED, "[Адмін] У вас немає доступу до цієї команди.");

    new pos, tok[8], tl[8];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tl, sizeof tl);
    if(!tok[0] || !tl[0] || !IsNumericString(tl) || strlen(tl) > 2)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /makeadmin [id] [рівень 0-9]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;

    new lvl = strval(tl), cur = pInfo[target][pAdmin];
    if(lvl < 0 || lvl > MAX_ADMIN_LEVEL) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень має бути від 0 до 9.");
    if(IsOwnerName(target)) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ранг власника (Yrii_Sokolov) змінити неможливо.");
    if(lvl == MAX_ADMIN_LEVEL) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень 9 (Власник) належить лише Yrii_Sokolov.");

    if(myLvl <= 7)
    {
        if(lvl > 5) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви можете видавати адмінку лише до 5 рівня включно (Куратор).");
        if(cur >= 6) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете змінювати ранг гравцям з рівнем 6 і вище.");
    }
    else if(myLvl == 8)
    {
        if(lvl > 7) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень 8 може призначити лише Власник.");
        if(cur >= 8) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете змінювати ранг Керівника проекту або Власника.");
    }
    if(cur == lvl) return SendClientMessage(playerid, COLOR_GREY, "[Адмін] Гравець вже має цей рівень.");

    pInfo[target][pAdmin] = lvl;
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);

    if(lvl == 0) format(msg, sizeof msg, "[Адмін] %s зняв адмінку гравцю %s.", an, tn);
    else format(msg, sizeof msg, "[Адмін] %s встановив %s ранг: %s (рівень %d).", an, tn, g_AdminRank[lvl], lvl);
    SendAdmins(1, COLOR_YELLOW, msg);
    if(pInfo[playerid][pAdmin] < 1 || pInfo[target][pAdmin] < 1) SendClientMessage(playerid, COLOR_YELLOW, msg);

    if(lvl == 0) format(msg, sizeof msg, "[Адмін] Адміністратор %s зняв вас з посади.", an);
    else format(msg, sizeof msg, "[Адмін] Адміністратор %s призначив вас: %s (рівень %d).", an, g_AdminRank[lvl], lvl);
    SendClientMessage(target, COLOR_GREEN, msg);
    return 1;
}


CMD:setadmin(playerid, params[])
{
    new myLvl = pInfo[playerid][pAdmin];
    if(myLvl >= MAX_ADMIN_LEVEL && !IsOwnerName(playerid)) myLvl = 8;
    if(myLvl < 6) return SendClientMessage(playerid, COLOR_RED, "[Адмін] У вас немає доступу до цієї команди.");

    new pos, tok[8], tl[8];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tl, sizeof tl);
    if(!tok[0] || !tl[0] || !IsNumericString(tl) || strlen(tl) > 2)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /setadmin [id] [рівень 0-9]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;

    new lvl = strval(tl), cur = pInfo[target][pAdmin];
    if(lvl < 0 || lvl > MAX_ADMIN_LEVEL) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень має бути від 0 до 9.");
    if(IsOwnerName(target)) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ранг власника (Yrii_Sokolov) змінити неможливо.");
    if(lvl == MAX_ADMIN_LEVEL) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень 9 (Власник) належить лише Yrii_Sokolov.");

    if(myLvl <= 7)
    {
        if(lvl > 5) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви можете видавати адмінку лише до 5 рівня включно (Куратор).");
        if(cur >= 6) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете змінювати ранг гравцям з рівнем 6 і вище.");
    }
    else if(myLvl == 8)
    {
        if(lvl > 7) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Рівень 8 може призначити лише Власник.");
        if(cur >= 8) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете змінювати ранг Керівника проекту або Власника.");
    }
    if(cur == lvl) return SendClientMessage(playerid, COLOR_GREY, "[Адмін] Гравець вже має цей рівень.");

    pInfo[target][pAdmin] = lvl;
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);

    if(lvl == 0) format(msg, sizeof msg, "[Адмін] %s зняв адмінку гравцю %s.", an, tn);
    else format(msg, sizeof msg, "[Адмін] %s встановив %s ранг: %s (рівень %d).", an, tn, g_AdminRank[lvl], lvl);
    SendAdmins(1, COLOR_YELLOW, msg);
    if(pInfo[playerid][pAdmin] < 1 || pInfo[target][pAdmin] < 1) SendClientMessage(playerid, COLOR_YELLOW, msg);

    if(lvl == 0) format(msg, sizeof msg, "[Адмін] Адміністратор %s зняв вас з посади.", an);
    else format(msg, sizeof msg, "[Адмін] Адміністратор %s призначив вас: %s (рівень %d).", an, g_AdminRank[lvl], lvl);
    SendClientMessage(target, COLOR_GREEN, msg);
    return 1;
}

CMD:report(playerid, params[])
{
    if(pInfo[playerid][pMuteTime] > 0)
        return SendClientMessage(playerid, COLOR_RED, "[Репорт] Ви не можете надсилати репорти під час муту.");
    if(gReports[playerid][rActive])
        return SendClientMessage(playerid, COLOR_RED, "[Репорт] У вас уже є активний репорт.");
    if(params[0]) return SubmitReport(playerid, params);
    return ShowReportInput(playerid);
}

CMD:reports(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    return ShowReports(playerid);
}

CMD:pm(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new pos, tok[8], text[180], msg[320], aname[MAX_PLAYER_NAME + 1];
    NextToken(params, pos, tok, sizeof tok);
    GetRest(params, pos, text, sizeof text);
    if(!tok[0]) return ShowReports(playerid);
    new targetid = GetTargetID(playerid, tok);
    if(targetid == INVALID_PLAYER_ID) return 1;
    if(!text[0])
    {
        if(!gReports[targetid][rActive])
            return SendClientMessage(playerid, COLOR_RED, "[Репорт] У цього гравця немає активного репорту.");
        return ShowReportActions(playerid, targetid);
    }
    GetPlayerName(playerid, aname, sizeof aname);
    format(msg, sizeof msg, "[Адміністрація] %s %s[%d]: %s", g_AdminRank[pInfo[playerid][pAdmin]], aname, playerid, text);
    SendClientMessage(targetid, COLOR_GREEN, msg);
    if(gReports[targetid][rActive]) CloseReport(targetid);
    AddAdminReportStat(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "[PM] Відповідь гравцю надіслано.");
    return 1;
}

CMD:re(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /re [id]");
    new targetid = GetTargetID(playerid, tok);
    if(targetid == INVALID_PLAYER_ID) return 1;
    return StartAdminSpectate(playerid, targetid);
}

CMD:reoff(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    return StopAdminSpectate(playerid);
}

CMD:sp(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /sp [id]");
    new targetid = GetTargetID(playerid, tok);
    if(targetid == INVALID_PLAYER_ID) return 1;
    SendClientMessage(targetid, COLOR_GREEN, "Вітаю шановний гравець ! Вже працюю по вашій скарзі");
    if(gReports[targetid][rActive]) CloseReport(targetid);
    AddAdminReportStat(playerid);
    return StartAdminSpectate(playerid, targetid);
}

CMD:astats(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    new pos, tok[8], targetid = playerid;
    NextToken(params, pos, tok, sizeof tok);
    if(tok[0])
    {
        targetid = GetTargetID(playerid, tok);
        if(targetid == INVALID_PLAYER_ID) return 1;
        if(pInfo[targetid][pAdmin] < 1)
            return SendClientMessage(playerid, COLOR_RED, "[Статистика] Гравець не є адміністратором.");
    }
    new query[256];
    mysql_format(g_SQL, query, sizeof query,
        "SELECT stat_date, reports, online_mins, (stat_date = CURDATE()) AS is_today FROM admin_stats WHERE account_id = %d AND stat_date >= CURDATE() - INTERVAL 6 DAY ORDER BY stat_date DESC",
        pInfo[targetid][pID]);
    mysql_tquery(g_SQL, query, "OnAdminStatsLoaded", "dd", playerid, targetid);
    return 1;
}

public OnAdminStatsLoaded(playerid, targetid)
{
    if(!IsPlayerConnected(playerid) || !pInfo[playerid][pLogged]) return 1;
    new todayReports, todayOnline, weekReports, weekOnline;
    new reports, online, today, date[16];
    new daily[1000], line[128], result[1400];
    daily[0] = EOS;
    for(new i = 0; i < cache_num_rows(); i++)
    {
        cache_get_value_name(i, "stat_date", date, sizeof date);
        cache_get_value_name_int(i, "reports", reports);
        cache_get_value_name_int(i, "online_mins", online);
        cache_get_value_name_int(i, "is_today", today);
        weekReports += reports;
        weekOnline += online;
        if(today)
        {
            todayReports = reports;
            todayOnline = online;
        }
        format(line, sizeof line, "%s: %d відповідей | %d хв. онлайн\n", date, reports, online);
        if(strlen(daily) + strlen(line) < sizeof daily) strcat(daily, line, sizeof daily);
    }
    format(result, sizeof result,
        "СЬОГОДНІ: %d відповідей, %d хв. онлайн\n\nОСТАННІ 7 ДНІВ: %d відповідей, %d хв. онлайн\n\nСТАТИСТИКА ЗА ДНЯМИ:\n%s",
        todayReports, todayOnline, weekReports, weekOnline, daily);
    ShowPlayerDialog(playerid, DIALOG_ASTATS, DIALOG_STYLE_MSGBOX,
        "Статистика адміністратора", result, "Закрити", "");
    return 1;
}

CMD:ans(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;

    new pos, tok[8], text[100], msg[144], an[MAX_PLAYER_NAME + 1];
    NextToken(params, pos, tok, sizeof tok);
    GetRest(params, pos, text, sizeof text);
    if(!tok[0] || !text[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /ans [id] [текст]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;

    GetPlayerName(playerid, an, sizeof an);
    format(msg, sizeof msg, "[Відповідь] %s: {FFFFFF}%s", an, text);
    SendClientMessage(target, COLOR_GREEN, msg);
    format(msg, sizeof msg, "[Відповідь -> %d] {FFFFFF}%s", target, text);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    return 1;
}

CMD:g(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /g [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(target == playerid) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете телепортуватися до себе.");

    new Float:x, Float:y, Float:z;
    GetPlayerPos(target, x, y, z);
    TeleportPlayer(playerid, x + 1.0, y, z, GetPlayerInterior(target), GetPlayerVirtualWorld(target));
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Ви телепортувалися до гравця.");
    return 1;
}

CMD:gh(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /gh [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(target == playerid) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Ви не можете телепортувати себе до себе.");

    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    TeleportPlayer(target, x + 1.0, y, z, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Ви телепортували гравця до себе.");
    SendClientMessage(target, COLOR_YELLOW, "[Адмін] Вас телепортував адміністратор.");
    return 1;
}

CMD:a(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;

    new text[100], msg[144], an[MAX_PLAYER_NAME + 1];
    GetRest(params, 0, text, sizeof text);
    if(!text[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /a [текст]");

    GetPlayerName(playerid, an, sizeof an);
    format(msg, sizeof msg, "[A-%d] %s: {FFFFFF}%s", pInfo[playerid][pAdmin], an, text);
    SendAdmins(1, 0x33CCFFFF, msg);
    return 1;
}

CMD:admins(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;

    new msg[144], name[MAX_PLAYER_NAME + 1], count = 0;
    SendClientMessage(playerid, COLOR_YELLOW, "Адміністрація онлайн:");
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !pInfo[i][pLogged] || pInfo[i][pAdmin] < 1) continue;

        GetPlayerName(i, name, sizeof name);
        format(msg, sizeof msg, "{FFFFFF}%s[%d] - {33CC33}%s (рівень %d)", name, i, g_AdminRank[pInfo[i][pAdmin]], pInfo[i][pAdmin]);
        SendClientMessage(playerid, COLOR_WHITE, msg);
        count++;
    }
    if(!count) SendClientMessage(playerid, COLOR_GREY, "Немає.");
    return 1;
}

CMD:mute(playerid, params[])
{
    if(!NeedAdmin(playerid, 2)) return 1;

    new pos, tok[8], tm[8], reason[64];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tm, sizeof tm);
    GetRest(params, pos, reason, sizeof reason);
    if(!tok[0] || !tm[0] || !reason[0] || !IsNumericString(tm))
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /mute [id] [хв] [причина]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID || !CanPunish(playerid, target)) return 1;

    new mins = strval(tm);
    if(mins < 1 || mins > 1440) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Час муту: від 1 до 1440 хвилин.");

    pInfo[target][pMuteTime] = mins * 60;
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s заблокував чат гравцю %s на %d хв. Причина: %s", an, tn, mins, reason);
    SendClientMessageToAll(COLOR_RED, msg);
    return 1;
}

CMD:unmute(playerid, params[])
{
    if(!NeedAdmin(playerid, 2)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /unmute [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(pInfo[target][pMuteTime] <= 0) return SendClientMessage(playerid, COLOR_GREY, "[Адмін] У цього гравця немає муту.");

    pInfo[target][pMuteTime] = 0;
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s зняв мут гравцю %s.", an, tn);
    SendAdmins(1, COLOR_YELLOW, msg);
    SendClientMessage(target, COLOR_GREEN, "[Мут] Адміністратор зняв з вас блокування чату.");
    return 1;
}

CMD:jail(playerid, params[])
{
    if(!NeedAdmin(playerid, 2)) return 1;

    new pos, tok[8], tm[8], reason[64];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tm, sizeof tm);
    GetRest(params, pos, reason, sizeof reason);
    if(!tok[0] || !tm[0] || !reason[0] || !IsNumericString(tm))
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /jail [id] [хв] [причина]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID || !CanPunish(playerid, target)) return 1;

    new mins = strval(tm);
    if(mins < 1 || mins > 1440) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Час в'язниці: від 1 до 1440 хвилин.");

    pInfo[target][pJailTime] = mins * 60;
    JailPlayer(target);
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s посадив у в'язницю гравця %s на %d хв. Причина: %s", an, tn, mins, reason);
    SendClientMessageToAll(COLOR_RED, msg);
    return 1;
}

CMD:unjail(playerid, params[])
{
    if(!NeedAdmin(playerid, 2)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /unjail [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(pInfo[target][pJailTime] <= 0) return SendClientMessage(playerid, COLOR_GREY, "[Адмін] Цей гравець не у в'язниці.");

    UnjailPlayer(target);
    SaveAdmin(target);

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s звільнив з в'язниці гравця %s.", an, tn);
    SendAdmins(1, COLOR_YELLOW, msg);
    return 1;
}

CMD:kick(playerid, params[])
{
    if(!NeedAdmin(playerid, 3)) return 1;

    new pos, tok[8], reason[64];
    NextToken(params, pos, tok, sizeof tok);
    GetRest(params, pos, reason, sizeof reason);
    if(!tok[0] || !reason[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /kick [id] [причина]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID || !CanPunish(playerid, target)) return 1;

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s вигнав гравця %s з сервера. Причина: %s", an, tn, reason);
    SendClientMessageToAll(COLOR_RED, msg);
    KickDelayed(target);
    return 1;
}

CMD:ban(playerid, params[])
{
    if(!NeedAdmin(playerid, 4)) return 1;

    new pos, tok[8], reason[64];
    NextToken(params, pos, tok, sizeof tok);
    GetRest(params, pos, reason, sizeof reason);
    if(!tok[0] || !reason[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /ban [id] [причина]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID || !CanPunish(playerid, target)) return 1;

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s заблокував гравця %s на сервері. Причина: %s", an, tn, reason);
    SendClientMessageToAll(COLOR_RED, msg);
    SetTimerEx("DelayedBan", 400, false, "dds", target, pInfo[target][pSession], reason);
    return 1;
}

// /veh [модель 400-611] - створює транспорт поруч з адміном (попередній видаляється)
CMD:veh(playerid, params[])
{
    if(!NeedAdmin(playerid, 4)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0] || !IsNumericString(tok) || strlen(tok) > 3)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /veh [модель 400-611]");

    new model = strval(tok);
    if(model < 400 || model > 611) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Модель транспорту: від 400 до 611.");

    if(g_AdminVeh[playerid])
    {
        DestroyVehicle(g_AdminVeh[playerid]);
        g_AdminVeh[playerid] = 0;
    }

    new Float:x, Float:y, Float:z, Float:a;
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, a);

    new veh = CreateVehicle(model, x + 3.0 * floatsin(-a, degrees), y + 3.0 * floatcos(-a, degrees), z + 0.5, a, 1, 1, 300);
    if(veh == INVALID_VEHICLE_ID) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Не вдалося створити транспорт.");

    g_AdminVeh[playerid] = veh;
    LinkVehicleToInterior(veh, GetPlayerInterior(playerid));
    SetVehicleVirtualWorld(veh, GetPlayerVirtualWorld(playerid));
    PutPlayerInVehicle(playerid, veh, 0);
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Транспорт створено.");
    return 1;
}

CMD:hp(playerid, params[])
{
    if(!NeedAdmin(playerid, 4)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /hp [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;

    SetPlayerHealth(target, 100.0);
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Здоров'я гравця відновлено.");
    if(target != playerid) SendClientMessage(target, COLOR_GREEN, "[Адмін] Адміністратор відновив ваше здоров'я.");
    return 1;
}

CMD:slap(playerid, params[])
{
    if(!NeedAdmin(playerid, 4)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /slap [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(target != playerid && pInfo[target][pAdmin] >= pInfo[playerid][pAdmin])
        return SendClientMessage(playerid, COLOR_RED, "[Адмін] Не можна застосувати команду до адміністратора такого ж або вищого рівня.");

    new Float:x, Float:y, Float:z;
    GetPlayerPos(target, x, y, z);
    SetPlayerPos(target, x, y, z + 6.0);
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Гравця підкинуто вгору.");
    return 1;
}

CMD:ao(playerid, params[])
{
    if(!NeedAdmin(playerid, 5)) return 1;

    new text[80], msg[144], an[MAX_PLAYER_NAME + 1];
    GetRest(params, 0, text, sizeof text);
    if(!text[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /ao [текст]");

    GetPlayerName(playerid, an, sizeof an);
    format(msg, sizeof msg, "[%s] %s: {FFFFFF}%s", g_AdminRank[pInfo[playerid][pAdmin]], an, text);
    SendClientMessageToAll(COLOR_ORANGE, msg);
    return 1;
}

CMD:setleader(playerid, params[])
{
    if(!NeedAdmin(playerid, 6)) return 1;

    new pos, tok[8], tf[8];
    NextToken(params, pos, tok, sizeof tok);
    NextToken(params, pos, tf, sizeof tf);
    if(!tok[0] || !tf[0] || !IsNumericString(tf) || strlen(tf) > 1)
        return SendClientMessage(playerid, COLOR_GREY, "Використання: /setleader [id] [0-5]  (0 - зняти, 1 НПУ, 2 СБУ, 3 НАБУ, 4 ДПСУ, 5 ЗСУ)");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;

    new f = strval(tf);
    if(f < 0 || f > MAX_FRACTION) return SendClientMessage(playerid, COLOR_RED, "[Адмін] Фракція: від 0 до 5.");

    if(pFracDuty[target])
    {
        pFracDuty[target] = false;
        ResetPlayerWeapons(target);
        SetPlayerArmour(target, 0.0);
        SetPlayerSkin(target, pInfo[target][pSkin]);
    }
    if(f > 0 && pInfo[target][pWorking]) SetWorkShift(target, false);
    if(f > 0) MineStop(target);
    if(f > 0) TruckStop(target);

    if(f == 0) FractionRemove(target);
    else
    {
        pInfo[target][pFraction] = f;
        pInfo[target][pRank] = MAX_RANK;
        SavePlayer(target);
    }

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    if(f > 0)
    {
        format(msg, sizeof msg, "[Адмін] %s призначив %s лідером фракції: %s.", an, tn, g_FractionName[f]);
        SendAdmins(1, COLOR_YELLOW, msg);
        format(msg, sizeof msg, "[Фракція] Адміністратор %s призначив вас лідером: %s.", an, g_FractionName[f]);
    }
    else
    {
        format(msg, sizeof msg, "[Адмін] %s зняв %s з посади лідера.", an, tn);
        SendAdmins(1, COLOR_YELLOW, msg);
        format(msg, sizeof msg, "[Фракція] Адміністратор %s зняв вас з посади лідера.", an);
    }
    SendClientMessage(target, COLOR_GREEN, msg);
    return 1;
}

// Лідер фракції (або адмін 6+) звільняє співробітника
CMD:uninvite(playerid, params[])
{
    new myF = pInfo[playerid][pFraction];
    new bool:isLeader = (myF >= 1 && myF <= MAX_FRACTION && pInfo[playerid][pRank] >= MAX_RANK);
    if(!isLeader && pInfo[playerid][pAdmin] < 6)
        return SendClientMessage(playerid, COLOR_RED, "[Фракція] Команда доступна лише лідеру фракції.");

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /uninvite [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(target == playerid) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Не можна звільнити себе.");
    if(pInfo[target][pFraction] < 1) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Гравець не перебуває у фракції.");
    if(pInfo[playerid][pAdmin] < 6)
    {
        if(pInfo[target][pFraction] != myF) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Гравець не з вашої фракції.");
        if(pInfo[target][pRank] >= MAX_RANK) return SendClientMessage(playerid, COLOR_RED, "[Фракція] Лідера знімає адміністрація (/unleader).");
    }

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Фракція] %s звільнив %s з фракції: %s.", an, tn, g_FractionName[pInfo[target][pFraction]]);
    SendAdmins(1, COLOR_YELLOW, msg);
    SendClientMessage(playerid, COLOR_GREEN, "[Фракція] Співробітника звільнено.");

    FractionRemove(target);
    format(msg, sizeof msg, "[Фракція] %s звільнив вас з лав фракції.", an);
    SendClientMessage(target, COLOR_RED, msg);
    return 1;
}

CMD:unleader(playerid, params[])
{
    if(!NeedAdmin(playerid, 6)) return 1;

    new pos, tok[8];
    NextToken(params, pos, tok, sizeof tok);
    if(!tok[0]) return SendClientMessage(playerid, COLOR_GREY, "Використання: /unleader [id]");

    new target = GetTargetID(playerid, tok);
    if(target == INVALID_PLAYER_ID) return 1;
    if(pInfo[target][pFraction] < 1 || pInfo[target][pRank] < MAX_RANK)
        return SendClientMessage(playerid, COLOR_RED, "[Адмін] Гравець не є лідером фракції.");

    new an[MAX_PLAYER_NAME + 1], tn[MAX_PLAYER_NAME + 1], msg[144];
    GetPlayerName(playerid, an, sizeof an);
    GetPlayerName(target, tn, sizeof tn);
    format(msg, sizeof msg, "[Адмін] %s зняв %s з посади лідера.", an, tn);
    SendAdmins(1, COLOR_YELLOW, msg);

    FractionRemove(target);
    format(msg, sizeof msg, "[Фракція] Адміністратор %s зняв вас з посади лідера.", an);
    SendClientMessage(target, COLOR_RED, msg);
    return 1;
}

CMD:az(playerid, params[])
{
    if(!NeedAdmin(playerid, 1)) return 1;
    if(gAdminSpectating[playerid]) StopAdminSpectate(playerid);
    AZTeleport(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "[Адмін-зона] Ви телепортувалися в Адмін-зону на даху хмарочоса.");
    return 1;
}

// Адмін 9: змінити висоту платформи Адмін-зони прямо в грі (підбір, якщо застрягаєте/провалюєтесь)
CMD:azlift(playerid, params[])
{
    if(!NeedAdmin(playerid, 9)) return 1;
    if(!params[0]) 
    {
        new cur[96];
        format(cur, sizeof cur, "Використання: /azlift [висота -10..80]. Зараз: %.1f", gAZLift);
        return SendClientMessage(playerid, COLOR_GREY, cur);
    }
    new Float:v = floatstr(params);
    if(v < -10.0 || v > 80.0) return SendClientMessage(playerid, COLOR_RED, "[Адмін-зона] Висота має бути від -10 до 80.");
    gAZLift = v;
    CreateAdminZone();
    AZTeleport(playerid);
    new msg[96];
    format(msg, sizeof msg, "[Адмін-зона] Висоту платформи змінено на %.1f м. Запишіть це число в AZ_LIFT_DEFAULT.", v);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    return 1;
}

// Адмін 9: показує вашу поточну позицію (щоб знайти зручну точку на даху для Адмін-зони)
CMD:azpos(playerid, params[])
{
    if(!NeedAdmin(playerid, 9)) return 1;
    new Float:x, Float:y, Float:z, msg[96];
    GetPlayerPos(playerid, x, y, z);
    format(msg, sizeof msg, "[Адмін-зона] Ваша позиція: %.2f, %.2f, %.2f", x, y, z);
    SendClientMessage(playerid, COLOR_GREEN, msg);
    printf("[Адмін-зона] Позиція: %.2f, %.2f, %.2f", x, y, z);
    return 1;
}

// ============================================================================
//  ТЕЛЕПОРТ АДМІНІСТРАТОРІВ ПО МІТЦІ НА КАРТІ
// ============================================================================
#define ADMIN_TP_HEIGHT     150.0
#define ADMIN_TP_DELAY      1500

new g_AdminTpId[MAX_PLAYERS];

forward AdminTpFinish(playerid, session, tpid, Float:x, Float:y);
forward AdminTpUnfreeze(playerid, session, tpid);

public OnPlayerClickMap(playerid, Float:fX, Float:fY, Float:fZ)
{
    if(pInfo[playerid][pAdmin] >= 1)
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);

        if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
        {
            new veh = GetPlayerVehicleID(playerid);
            LinkVehicleToInterior(veh, 0);
            SetVehicleVirtualWorld(veh, 0);
            SetVehiclePos(veh, fX, fY, fZ + ADMIN_TP_HEIGHT);
        }
        else
        {
            // Крок 1: піднімаємось над точкою й заморожуємось, щоб підвантажилась колізія
            g_AdminTpId[playerid]++;
            SetPlayerPos(playerid, fX, fY, fZ + ADMIN_TP_HEIGHT);
            TogglePlayerControllable(playerid, false);
            SetTimerEx("AdminTpFinish", ADMIN_TP_DELAY, false, "dddff",
                playerid, pInfo[playerid][pSession], g_AdminTpId[playerid], fX, fY);
        }

        SendClientMessage(playerid, COLOR_GREEN, "[Адмін] Ви телепортувалися за міткою на карті.");
    }
    return 1;
}

// Крок 2: колізія підвантажена, ставимо точно на землю
public AdminTpFinish(playerid, session, tpid, Float:x, Float:y)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session || g_AdminTpId[playerid] != tpid) return 1;
    SetPlayerPosFindZ(playerid, x, y, ADMIN_TP_HEIGHT);
    SetTimerEx("AdminTpUnfreeze", 700, false, "ddd", playerid, session, tpid);
    return 1;
}

public AdminTpUnfreeze(playerid, session, tpid)
{
    if(!IsPlayerConnected(playerid) || pInfo[playerid][pSession] != session || g_AdminTpId[playerid] != tpid) return 1;
    if(!gAZFreeze[playerid]) TogglePlayerControllable(playerid, true);
    return 1;
}
