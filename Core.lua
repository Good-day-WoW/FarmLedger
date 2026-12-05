local ADDON_NAME, FL = ...
local IS_RU = (GetLocale() == "ruRU")

local L = IS_RU and {
    M_ALLIANCE    = "Альянс",
    M_HORDE       = "Орда",
    M_NEUTRAL     = "Пиратская бухта",
    M_SESSION     = "Сессия фарма",
    UNKNOWN       = "Неизвестно",
    UNKNOWN_ITEM  = "Предмет #%d",
    MONEY_G       = "|cffffd700з|r ",
    MONEY_S       = "|cffc7c7cfс|r ",
    MONEY_C       = "|cffeda55fм|r",
    MONEY_GPH     = "/ч",
    ADV_COLLECT   = "|cffaaaaaaКопим статистику (нужно 2+ дня сканов)|r",
    ADV_HIGH      = "|cff33ff66ВЫГОДНО (+%.0f%%)|r — ставь %s, чистыми %s",
    ADV_DUMP      = "|cffff5555ДНО РЫНКА (%.0f%%)|r — подрежь до %s или придержи до %s",
    ADV_NORM      = "|cffffd100Норма (%.0f%%)|r — ставь по медиане %s, чистыми %s",
    UI_TITLE      = "FarmLedger v2.0",
    UI_SUBTITLE   = "Аналитика аукциона, выгода и трекер фарма",
    THEME_BTN     = "Тема: %s",
    THEME_TT      = "Нажми, чтобы переключить стиль окна",
    THEME_GOLD    = "Золото",
    THEME_SLATE   = "Графит",
    THEME_DARK    = "Уголь",
    THEME_EMERALD = "Изумруд",
    SLIDER_LOW    = "7 дн.",
    SLIDER_HIGH   = "60 дн.",
    SEARCH_PH     = "Поиск товара в базе...",
    LIST_HDR      = "|cff00ff96Товары:|r",
    LIST_EMPTY    = "|cff888888Ничего не найдено по текущему фильтру.|r",
    FILTER_LABEL  = "Фильтр: %s",
    FILTER_TT     = "Клик — следующий фильтр, ПКМ — предыдущий",
    FILTER_ALL    = "Все",
    FILTER_PROFIT = "Выгодные",
    FILTER_DUMP   = "Дно рынка",
    FILTER_FAV    = "Избранное",
    SORT_LABEL    = "Сортировка: %s",
    SORT_TT       = "Клик — следующая сортировка, ПКМ — предыдущая",
    SORT_NAME     = "Алфавит",
    SORT_MEDIAN   = "Медиана",
    SORT_PROFIT   = "Выгода",
    FAV_ADD       = "Добавить в избранное",
    FAV_DEL       = "Убрать из избранного",
    SEL_TITLE     = "Выбери товар слева",
    SEL_BODY      = "Нажми на любой предмет из списка слева, чтобы увидеть его медиану, минимум рынка, чистую выгоду после комиссии и историю цен по дням.",
    DET_MKT       = "|cffaaaaaaРынок:|r ",
    DET_CUR       = "|cffaaaaaaМинимум на рынке:|r ",
    DET_NO_DATA   = "нет данных",
    DET_MEDIAN    = "|cff00ff96Медиана (%d дн.):|r %s",
    DET_PEAK      = "|cffffd700Максимальный пик:|r ",
    DET_FEE       = "|cffaaaaaaКомиссия рынка:|r %d%%",
    DET_NET       = "|cff00ff96Чистыми с продажи:|r ",
    DET_UNDERCUT  = "|cffffd100Подрезать на 1 медь:|r %s (чистыми %s)",
    DET_ADVICE    = "|cffffffffСовет:|r ",
    DET_HISTORY   = "|cff00ff96История по дням:|r",
    DET_HIST_MAX  = "  |cff888888%s|r   %s   |cff555555(макс %s)|r",
    STATS_FMT     = "%s  •  Товаров: |cff33ff66%d|r  •  Записей: |cff33ff66%d|r",
    NO_AUC_WARN   = "  |cffff9900(Auctionator не найден — цены только из истории)|r",
    KEEP_FMT      = "Хранить: %d дн.",
    MSG_PRUNED    = "|cff00ff96FarmLedger:|r удалено старых записей: %d.",
    BTN_SCAN      = "Обновить цены",
    MSG_SCANNED   = "|cff00ff96FarmLedger (%s):|r обновлено предметов: %d",
    BTN_PRUNE     = "Очистить старое",
    MSG_PRUNE_OK  = "|cff00ff96FarmLedger:|r очистка завершена (удалено записей: %d).",
    BTN_ADD_ITEM  = "Добавить по ID",
    ADD_TITLE     = "Добавить предмет по ссылке или ID",
    ADD_HINT      = "Вставь ссылку из чата (Shift+клик по предмету) или введи числовой ID.",
    ADD_PH        = "Ссылка или ID предмета",
    BTN_ADD       = "Добавить",
    BTN_CANCEL    = "Отмена",
    MSG_ADDED     = "|cff00ff96FarmLedger:|r предмет %s добавлен в отслеживаемые (%s).",
    MSG_ADD_BAD   = "|cffff5555FarmLedger:|r не удалось распознать предмет. Введи ссылку или числовой ID.",
    MSG_ADD_EXIST = "|cffffd100FarmLedger:|r этот предмет уже отслеживается.",
    MM_ITEMS      = "Товаров на рынке:",
    MM_RECORDS    = "Записей в истории:",
    MM_DAYS       = "Срок хранения:",
    MM_DAYS_VAL   = "%d дн.",
    MM_BAGS       = "Сумки (стеков: %d):",
    MM_BAGS_NET   = "Сумки (чистыми):",
    MM_SESSION_GH = "Текущая сессия (GPH чистыми):",
    MM_LMB        = "|cff00ff00ЛКМ:|r Открыть окно аналитики и фарма",
    MM_RMB        = "|cff00ff00ПКМ:|r Обновить цены из Auctionator",
    MM_DRAG       = "|cff888888Зажать ЛКМ: переместить вокруг миникарты|r",
    FEEDBACK_URL  = "Фидбек: boosty.to/good_day_wow",
    TT_MEDIAN     = "|cff00ff96Медиана (%s, %d дн.):|r",
    TT_PEAK       = "%s |cff888888(Пик: %s)|r",
    TT_ADVICE     = "Совет: ",
    TT_UNDERCUT   = "|cffffd100Подрезать:|r %s",
    MSG_AUTO_SCAN = "|cff00ff96FarmLedger (%s):|r скан аукциона учтён (обновлено предметов: %d).",
    CMD_HELP      = "|cff00ff96FarmLedger v2.0|r: /fl | /fl scan | /fl days <7-60> | /fl minimap | /fl tooltip <always|shift|off> | /fl add <ID>",
    MSG_LOADED    = "|cff00ff96FarmLedger v2.0 загружен.|r Кликни по монетке у миникарты или введи /fl",
    TOOLTIP_LABEL = "Тултип: %s",
    TOOLTIP_TT    = "Клик — сменить режим показа цен в тултипе предмета",
    TOOLTIP_ALL   = "Всегда",
    TOOLTIP_SHIFT = "С Shift",
    TOOLTIP_OFF   = "Выкл",
    MM_BTN_LABEL  = "Миникарта: %s",
    MM_BTN_TT     = "Показать или скрыть кнопку у миникарты",
    ON            = "Вкл",
    OFF           = "Выкл",
    MSG_MM_HIDDEN = "|cff00ff96FarmLedger:|r кнопка у миникарты скрыта. Вернуть: /fl minimap",
    MSG_MM_SHOWN  = "|cff00ff96FarmLedger:|r кнопка у миникарты снова видна.",
    MSG_TT_MODE   = "|cff00ff96FarmLedger:|r цены в тултипе: %s",
    SES_START     = "Старт",
    SES_PAUSE     = "Пауза",
    SES_RESUME    = "Продолжить",
    SES_RESET     = "Сброс",
    SES_STATUS_ON = "|cff33ff66ИДЁТ ЗАПИСЬ ФАРМА|r",
    SES_STATUS_PA = "|cffffd100На паузе|r",
    SES_STATUS_OF = "|cffaaaaaaОстановлена (нажми Старт перед фармом)|r",
    SES_TIME      = "Время фарма:",
    SES_TOTAL     = "Добыто за сессию (чистыми):",
    SES_GPH       = "Золото в час (GPH чистыми):",
    SES_VEINS     = "Добыто жил:",
    SES_HERBS     = "Собрано трав:",
    SES_MOB_DROPS = "Убито мобов / дроп:",
    SES_SCARCE    = "Редких дропов (Scarce):",
    SES_NET_NOTE  = "|cff888888Цены сессии уже за вычетом %d%% комиссии аукциона|r",
    SES_LOOT_HDR  = "|cff00ff96Добыча за текущую сессию:|r",
    SES_CAT_MINING = "|cffffd700Руда и камни|r",
    SES_CAT_HERB   = "|cff33ff66Травы|r",
    SES_CAT_OTHER  = "|cffaaaaaaПрочий дроп|r",
    SES_CAT_LINE   = "%s  —  шт.: |cffffffff%d|r, чистыми %s",
    SES_ITEM_LINE  = "  |cffffffff%s|r   x%d   —   %s",
    SES_EMPTY     = "Пока пусто. Нажми «Старт» и собирай траву, руду или лут с мобов — статистика и золото в час посчитаются автоматически.",
    SES_MSG_START = "|cff00ff96FarmLedger:|r сессия фарма запущена! Считаем золото в час и редкие (Scarce) дропы.",
    SES_MSG_PAUSE = "|cffffd100FarmLedger:|r сессия фарма на паузе.",
    SES_MSG_RESET = "|cff00ff96FarmLedger:|r статистика сессии фарма обнулена.",
    SES_MSG_AUTO  = "|cffffd100FarmLedger:|r нет сбора и лута 5 минут — сессия автоматически поставлена на паузу.",
    SCALE_BTN     = "Масштаб %d%%",
    SCALE_TT      = "Масштаб окна: %d%%\nЛКМ — крупнее, ПКМ — мельче",
    MSG_SCALE     = "|cff00ff96FarmLedger:|r масштаб окна: %d%%",
    RESIZE_TT     = "Потяни за уголок, чтобы изменить размер окна\nДвойной клик — вернуть стандартный размер",
    MSG_RESIZE_OK = "|cff00ff96FarmLedger:|r размер окна сброшен к стандартному (%d×%d).",
} or {
    M_ALLIANCE    = "Alliance",
    M_HORDE       = "Horde",
    M_NEUTRAL     = "Neutral AH",
    M_SESSION     = "Farm Session",
    UNKNOWN       = "Unknown",
    UNKNOWN_ITEM  = "Item #%d",
    MONEY_G       = "|cffffd700g|r ",
    MONEY_S       = "|cffc7c7cfs|r ",
    MONEY_C       = "|cffeda55fc|r",
    MONEY_GPH     = "/hr",
    ADV_COLLECT   = "|cffaaaaaaGathering data (need 2+ scan days)|r",
    ADV_HIGH      = "|cff33ff66PROFITABLE (+%.0f%%)|r — list at %s, net %s",
    ADV_DUMP      = "|cffff5555MARKET LOW (%.0f%%)|r — undercut to %s or hold until %s",
    ADV_NORM      = "|cffffd100Normal (%.0f%%)|r — list at median %s, net %s",
    UI_TITLE      = "FarmLedger v2.0",
    UI_SUBTITLE   = "Market Analytics, Profit Advisor & Farm Tracker",
    THEME_BTN     = "Theme: %s",
    THEME_TT      = "Click to switch window theme",
    THEME_GOLD    = "Gold",
    THEME_SLATE   = "Slate",
    THEME_DARK    = "Dark",
    THEME_EMERALD = "Emerald",
    SLIDER_LOW    = "7 d.",
    SLIDER_HIGH   = "60 d.",
    SEARCH_PH     = "Search item in database...",
    LIST_HDR      = "|cff00ff96Items:|r",
    LIST_EMPTY    = "|cff888888Nothing matches the current filter.|r",
    FILTER_LABEL  = "Filter: %s",
    FILTER_TT     = "Click for the next filter, right click for previous",
    FILTER_ALL    = "All",
    FILTER_PROFIT = "Profitable",
    FILTER_DUMP   = "Market low",
    FILTER_FAV    = "Favorites",
    SORT_LABEL    = "Sort: %s",
    SORT_TT       = "Click for the next sort order, right click for previous",
    SORT_NAME     = "Name",
    SORT_MEDIAN   = "Median",
    SORT_PROFIT   = "Profit",
    FAV_ADD       = "Add to favorites",
    FAV_DEL       = "Remove from favorites",
    SEL_TITLE     = "Select an item on the left",
    SEL_BODY      = "Click any item on the left to view its median, market minimum, net profit after the auction cut and daily price history.",
    DET_MKT       = "|cffaaaaaaMarket:|r ",
    DET_CUR       = "|cffaaaaaaMarket minimum:|r ",
    DET_NO_DATA   = "no data",
    DET_MEDIAN    = "|cff00ff96Median (%d d.):|r %s",
    DET_PEAK      = "|cffffd700All-time peak:|r ",
    DET_FEE       = "|cffaaaaaaAuction cut:|r %d%%",
    DET_NET       = "|cff00ff96Net after cut:|r ",
    DET_UNDERCUT  = "|cffffd100Undercut by 1 copper:|r %s (net %s)",
    DET_ADVICE    = "|cffffffffAdvice:|r ",
    DET_HISTORY   = "|cff00ff96Daily history:|r",
    DET_HIST_MAX  = "  |cff888888%s|r   %s   |cff555555(peak %s)|r",
    STATS_FMT     = "%s  •  Items: |cff33ff66%d|r  •  Records: |cff33ff66%d|r",
    NO_AUC_WARN   = "  |cffff9900(Auctionator not loaded — history prices only)|r",
    KEEP_FMT      = "Keep: %d d.",
    MSG_PRUNED    = "|cff00ff96FarmLedger:|r removed old records: %d.",
    BTN_SCAN      = "Update Prices",
    MSG_SCANNED   = "|cff00ff96FarmLedger (%s):|r updated items: %d",
    BTN_PRUNE     = "Clean Old Data",
    MSG_PRUNE_OK  = "|cff00ff96FarmLedger:|r cleanup complete (records removed: %d).",
    BTN_ADD_ITEM  = "Add by ID",
    ADD_TITLE     = "Track item by link or ID",
    ADD_HINT      = "Paste a chat link (Shift+click an item) or type the numeric item ID.",
    ADD_PH        = "Item link or ID",
    BTN_ADD       = "Add",
    BTN_CANCEL    = "Cancel",
    MSG_ADDED     = "|cff00ff96FarmLedger:|r item %s is now tracked (%s).",
    MSG_ADD_BAD   = "|cffff5555FarmLedger:|r could not read the item. Paste a link or a numeric ID.",
    MSG_ADD_EXIST = "|cffffd100FarmLedger:|r this item is already tracked.",
    MM_ITEMS      = "Tracked items:",
    MM_RECORDS    = "History records:",
    MM_DAYS       = "Retention:",
    MM_DAYS_VAL   = "%d d.",
    MM_BAGS       = "Bags (%d stacks):",
    MM_BAGS_NET   = "Bags (net):",
    MM_SESSION_GH = "Active session (net GPH):",
    MM_LMB        = "|cff00ff00LMB:|r Open analytics & farm tracker",
    MM_RMB        = "|cff00ff00RMB:|r Sync prices from Auctionator",
    MM_DRAG       = "|cff888888Drag LMB: move around minimap|r",
    FEEDBACK_URL  = "Feedback: boosty.to/good_day_wow",
    TT_MEDIAN     = "|cff00ff96Median (%s, %d d.):|r",
    TT_PEAK       = "%s |cff888888(Peak: %s)|r",
    TT_ADVICE     = "Advice: ",
    TT_UNDERCUT   = "|cffffd100Undercut:|r %s",
    MSG_AUTO_SCAN = "|cff00ff96FarmLedger (%s):|r auction scan recorded (items updated: %d).",
    CMD_HELP      = "|cff00ff96FarmLedger v2.0|r: /fl | /fl scan | /fl days <7-60> | /fl minimap | /fl tooltip <always|shift|off> | /fl add <ID>",
    MSG_LOADED    = "|cff00ff96FarmLedger v2.0 loaded.|r Click the minimap coin or type /fl",
    TOOLTIP_LABEL = "Tooltip: %s",
    TOOLTIP_TT    = "Click to change how prices are shown in item tooltips",
    TOOLTIP_ALL   = "Always",
    TOOLTIP_SHIFT = "Shift only",
    TOOLTIP_OFF   = "Off",
    MM_BTN_LABEL  = "Minimap: %s",
    MM_BTN_TT     = "Show or hide the minimap button",
    ON            = "On",
    OFF           = "Off",
    MSG_MM_HIDDEN = "|cff00ff96FarmLedger:|r minimap button hidden. Bring it back with /fl minimap",
    MSG_MM_SHOWN  = "|cff00ff96FarmLedger:|r minimap button is visible again.",
    MSG_TT_MODE   = "|cff00ff96FarmLedger:|r tooltip prices: %s",
    SES_START     = "Start",
    SES_PAUSE     = "Pause",
    SES_RESUME    = "Resume",
    SES_RESET     = "Reset",
    SES_STATUS_ON = "|cff33ff66RECORDING FARM SESSION|r",
    SES_STATUS_PA = "|cffffd100Paused|r",
    SES_STATUS_OF = "|cffaaaaaaStopped (click Start before farming)|r",
    SES_TIME      = "Elapsed time:",
    SES_TOTAL     = "Session loot (net):",
    SES_GPH       = "Gold per hour (net GPH):",
    SES_VEINS     = "Veins mined:",
    SES_HERBS     = "Herbs gathered:",
    SES_MOB_DROPS = "Mob kills / drops:",
    SES_SCARCE    = "Scarce rare drops:",
    SES_NET_NOTE  = "|cff888888Session prices already exclude the %d%% auction cut|r",
    SES_LOOT_HDR  = "|cff00ff96Looted during this session:|r",
    SES_CAT_MINING = "|cffffd700Ore & Stones|r",
    SES_CAT_HERB   = "|cff33ff66Herbs|r",
    SES_CAT_OTHER  = "|cffaaaaaaOther loot|r",
    SES_CAT_LINE   = "%s  —  items: |cffffffff%d|r, net %s",
    SES_ITEM_LINE  = "  |cffffffff%s|r   x%d   —   %s",
    SES_EMPTY     = "Nothing yet. Click Start and gather herbs, ore, or mob drops — Gold/Hour and Scarce proc rate will track automatically.",
    SES_MSG_START = "|cff00ff96FarmLedger:|r farm session started! Tracking Gold/Hour and Scarce drops.",
    SES_MSG_PAUSE = "|cffffd100FarmLedger:|r farm session paused.",
    SES_MSG_RESET = "|cff00ff96FarmLedger:|r farm session stats reset.",
    SES_MSG_AUTO  = "|cffffd100FarmLedger:|r no gathering or loot for 5 minutes — session auto-paused.",
    SCALE_BTN     = "Scale %d%%",
    SCALE_TT      = "Window scale: %d%%\nLeft-click to enlarge, right-click to shrink",
    MSG_SCALE     = "|cff00ff96FarmLedger:|r window scale: %d%%",
    RESIZE_TT     = "Drag the corner to resize the window\nDouble-click to restore the default size",
    MSG_RESIZE_OK = "|cff00ff96FarmLedger:|r window size reset to the default (%d×%d).",
}
local THEMES = {
    gold = {
        label      = L.THEME_GOLD,
        mainBg     = { 0.07, 0.07, 0.09, 0.96 },
        mainBorder = { 0.72, 0.58, 0.25, 1.0 },
        headerBg   = { 0.16, 0.13, 0.08, 0.95 },
        subText    = { 0.85, 0.78, 0.60 },
        cardBg     = { 0.10, 0.10, 0.12, 0.95 },
        cardBg2    = { 0.11, 0.11, 0.14, 0.95 },
        cardBorder = { 0.32, 0.32, 0.36, 0.90 },
        detHdr     = { 0.16, 0.14, 0.10, 0.90 },
        tabIdleBg  = { 0.13, 0.13, 0.16, 0.95 },
        tabIdleBrd = { 0.35, 0.35, 0.40, 0.90 },
        tabActBg   = { 0.30, 0.22, 0.09, 1.0 },
        tabActBrd  = { 0.95, 0.78, 0.30, 1.0 },
        tabActTxt  = { 1.00, 0.92, 0.55 },
        rowBg      = { 0.14, 0.14, 0.17, 0.90 },
        rowBrd     = { 0.24, 0.24, 0.28, 0.80 },
        rowHoverBg = { 0.22, 0.20, 0.15, 0.98 },
        rowSelBg   = { 0.25, 0.20, 0.11, 0.98 },
        accent     = { 0.72, 0.58, 0.25, 1.0 },
    },
    slate = {
        label      = L.THEME_SLATE,
        mainBg     = { 0.06, 0.08, 0.11, 0.97 },
        mainBorder = { 0.14, 0.56, 0.68, 1.0 },
        headerBg   = { 0.09, 0.13, 0.18, 0.96 },
        subText    = { 0.62, 0.82, 0.90 },
        cardBg     = { 0.08, 0.11, 0.15, 0.95 },
        cardBg2    = { 0.09, 0.12, 0.17, 0.95 },
        cardBorder = { 0.18, 0.26, 0.35, 0.95 },
        detHdr     = { 0.10, 0.15, 0.21, 0.95 },
        tabIdleBg  = { 0.09, 0.12, 0.16, 0.95 },
        tabIdleBrd = { 0.20, 0.29, 0.38, 0.90 },
        tabActBg   = { 0.07, 0.34, 0.43, 1.0 },
        tabActBrd  = { 0.20, 0.78, 0.92, 1.0 },
        tabActTxt  = { 0.75, 0.96, 1.00 },
        rowBg      = { 0.10, 0.13, 0.18, 0.92 },
        rowBrd     = { 0.18, 0.25, 0.33, 0.85 },
        rowHoverBg = { 0.12, 0.22, 0.29, 0.98 },
        rowSelBg   = { 0.08, 0.28, 0.36, 0.98 },
        accent     = { 0.16, 0.68, 0.82, 1.0 },
    },
    dark = {
        label      = L.THEME_DARK,
        mainBg     = { 0.05, 0.05, 0.06, 0.97 },
        mainBorder = { 0.36, 0.36, 0.40, 1.0 },
        headerBg   = { 0.10, 0.10, 0.11, 0.96 },
        subText    = { 0.72, 0.72, 0.76 },
        cardBg     = { 0.08, 0.08, 0.09, 0.95 },
        cardBg2    = { 0.09, 0.09, 0.10, 0.95 },
        cardBorder = { 0.24, 0.24, 0.27, 0.90 },
        detHdr     = { 0.12, 0.12, 0.13, 0.95 },
        tabIdleBg  = { 0.10, 0.10, 0.11, 0.95 },
        tabIdleBrd = { 0.26, 0.26, 0.29, 0.90 },
        tabActBg   = { 0.20, 0.20, 0.23, 1.0 },
        tabActBrd  = { 0.62, 0.62, 0.68, 1.0 },
        tabActTxt  = { 1.00, 1.00, 1.00 },
        rowBg      = { 0.11, 0.11, 0.12, 0.92 },
        rowBrd     = { 0.20, 0.20, 0.22, 0.85 },
        rowHoverBg = { 0.17, 0.17, 0.19, 0.98 },
        rowSelBg   = { 0.21, 0.21, 0.24, 0.98 },
        accent     = { 0.55, 0.55, 0.60, 1.0 },
    },
    emerald = {
        label      = L.THEME_EMERALD,
        mainBg     = { 0.05, 0.09, 0.07, 0.97 },
        mainBorder = { 0.20, 0.68, 0.45, 1.0 },
        headerBg   = { 0.08, 0.15, 0.11, 0.96 },
        subText    = { 0.64, 0.88, 0.74 },
        cardBg     = { 0.07, 0.12, 0.09, 0.95 },
        cardBg2    = { 0.08, 0.13, 0.10, 0.95 },
        cardBorder = { 0.18, 0.34, 0.25, 0.95 },
        detHdr     = { 0.09, 0.17, 0.12, 0.95 },
        tabIdleBg  = { 0.08, 0.13, 0.10, 0.95 },
        tabIdleBrd = { 0.19, 0.36, 0.26, 0.90 },
        tabActBg   = { 0.10, 0.36, 0.23, 1.0 },
        tabActBrd  = { 0.28, 0.85, 0.56, 1.0 },
        tabActTxt  = { 0.80, 1.00, 0.88 },
        rowBg      = { 0.09, 0.14, 0.11, 0.92 },
        rowBrd     = { 0.17, 0.30, 0.22, 0.85 },
        rowHoverBg = { 0.12, 0.24, 0.17, 0.98 },
        rowSelBg   = { 0.11, 0.31, 0.20, 0.98 },
        accent     = { 0.22, 0.76, 0.48, 1.0 },
    },
}
local THEME_ORDER = { "gold", "slate", "dark", "emerald" }

-- Виджеты окна и справочники собраны в таблицы: так в главном чанке остаётся
-- мало активных local-переменных (в Lua 5.1 их лимит — 200 на функцию).
local UI = {}
local DATA = {}

local function GetCurrentTheme()
    local key = (FL.db and FL.db.theme) or "gold"
    return THEMES[key] or THEMES.gold
end

DATA.MarketLabels = {
    Alliance = L.M_ALLIANCE,
    Horde    = L.M_HORDE,
    Neutral  = L.M_NEUTRAL,
    Session  = L.M_SESSION,
}
DATA.MarketIcons = {
    Alliance = 132486,
    Horde    = 132485,
    Neutral  = 133785,
    Session  = 136065,
}
DATA.TabOrder = { "Alliance", "Horde", "Neutral", "Session" }
DATA.MarketOrder = { "Alliance", "Horde", "Neutral" }
DATA.Defaults = {
    maxDays = 30,
    theme = "gold",
    markets = { Alliance = {}, Horde = {}, Neutral = {} },
    favorites = {},
    minimap = { hide = false },
    minimapAngle = 215,
    filter = "all",
    sort = "name",
    tooltipMode = "always",
    scale = 1.0,
    windowWidth = 700,
    windowHeight = 544,
}
FL.db = DATA.Defaults

DATA.FilterOrder = { "all", "profit", "dump", "favorites" }
DATA.FilterNames = {
    all       = L.FILTER_ALL,
    profit    = L.FILTER_PROFIT,
    dump      = L.FILTER_DUMP,
    favorites = L.FILTER_FAV,
}
DATA.SortOrder = { "name", "median", "profit" }
DATA.SortNames = {
    name   = L.SORT_NAME,
    median = L.SORT_MEDIAN,
    profit = L.SORT_PROFIT,
}
DATA.TooltipOrder = { "always", "shift", "off" }
DATA.TooltipNames = {
    always = L.TOOLTIP_ALL,
    shift  = L.TOOLTIP_SHIFT,
    off    = L.TOOLTIP_OFF,
}

-- сумки + банк (банк доступен только при открытом банке)
DATA.ContainerBags = { 0, 1, 2, 3, 4, -1, 5, 6, 7, 8, 9, 10, 11 }
DATA.AutoPauseSeconds = 300

local selectedTab = "Alliance"
local selectedItemID = nil
local minimapButton = nil
local session = {
    running = false,
    elapsed = 0,
    lastTick = 0,
    totalCopper = 0,
    veinNodes = 0,
    herbNodes = 0,
    mobDrops = 0,
    scarceCount = 0,
    lastGatherTime = 0,
    lastActivity = 0,
    items = {},
    -- Учёт источников добычи: жилы/травы/мобы + защита от двойного счёта
    lootVersion = 0,
    pendingGather = {},
    gatherToken = 0,
    lastGatherCastAt = {},
    lastNodeCountAt = {},
    recentLootSources = {},
    lootSourceCategory = {},
    lastLootOpenedAt = 0,
    skinningUntil = 0,
    -- Кредиты дедупликации: один и тот же лут приходит и из чата, и из сумок.
    -- Храним «ожидающие подтверждения» количества с меткой времени.
    chatLootCredits = {},
    bagLootCredits = {},
}
local UpdateSessionUI
local BuildBagSnapshot
local sessionSnapshot

local function IsSecret(val)
    return issecretvalue and issecretvalue(val) or false
end

local function ApplySolidBox(f, bgR, bgG, bgB, bgA, borderR, borderG, borderB, borderA, borderSize)
    local bs = borderSize or 1
    f.bgTex = f:CreateTexture(nil, "BACKGROUND")
    f.bgTex:SetAllPoints()
    f.bgTex:SetColorTexture(bgR, bgG, bgB, bgA)
    f.borderTop = f:CreateTexture(nil, "BORDER")
    f.borderTop:SetPoint("TOPLEFT", 0, 0)
    f.borderTop:SetPoint("TOPRIGHT", 0, 0)
    f.borderTop:SetHeight(bs)
    f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA)
    f.borderBottom = f:CreateTexture(nil, "BORDER")
    f.borderBottom:SetPoint("BOTTOMLEFT", 0, 0)
    f.borderBottom:SetPoint("BOTTOMRIGHT", 0, 0)
    f.borderBottom:SetHeight(bs)
    f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA)
    f.borderLeft = f:CreateTexture(nil, "BORDER")
    f.borderLeft:SetPoint("TOPLEFT", 0, 0)
    f.borderLeft:SetPoint("BOTTOMLEFT", 0, 0)
    f.borderLeft:SetWidth(bs)
    f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA)
    f.borderRight = f:CreateTexture(nil, "BORDER")
    f.borderRight:SetPoint("TOPRIGHT", 0, 0)
    f.borderRight:SetPoint("BOTTOMRIGHT", 0, 0)
    f.borderRight:SetWidth(bs)
    f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA)
end

local function SetBoxColors(f, bgR, bgG, bgB, bgA, borderR, borderG, borderB, borderA)
    if f.bgTex then f.bgTex:SetColorTexture(bgR, bgG, bgB, bgA) end
    if borderR and f.borderTop then
        f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA)
    end
end

-- Безопасный HookScript: не падаем, если скрипта нет на фрейме/клиенте
local function SafeHookScript(frame, scriptName, handler)
    if not frame or type(scriptName) ~= "string" or type(handler) ~= "function" then
        return false
    end
    if frame.HasScript and not frame:HasScript(scriptName) then
        return false
    end
    local ok, hooked = pcall(frame.HookScript, frame, scriptName, handler)
    return ok and hooked and true or false
end

local function GetTodayKey()
    return date("%Y-%m-%d")
end

local function GetDayCutoffKey(daysAgo)
    return date("%Y-%m-%d", time() - (daysAgo * 86400))
end

local function GetPlayerFactionMarket()
    local faction = UnitFactionGroup("player")
    if faction == "Horde" then return "Horde" end
    return "Alliance"
end

-- Точки нейтрального аукциона: Пиратская бухта (Stranglethorn),
-- Круговзор (Winterspring) и Прибамбасск (Tanaris).
DATA.NeutralAHZones = {
    ["пиратская бухта"] = true,
    ["booty bay"]       = true,
    ["круговзор"]       = true,
    ["everlook"]        = true,
    ["прибамбасск"]     = true,
    ["gadgetzan"]       = true,
}

local function IsNeutralAuctionZone()
    if C_Map and C_Map.GetBestMapForUnit then
        local ok, mapID = pcall(C_Map.GetBestMapForUnit, "player")
        if ok and (mapID == 1434 or mapID == 1451 or mapID == 1452) then
            return true
        end
    end
    local zone = string.lower((GetZoneText and GetZoneText()) or "")
    local sub = string.lower((GetSubZoneText and GetSubZoneText()) or "")
    return (DATA.NeutralAHZones[zone] or DATA.NeutralAHZones[sub]) and true or false
end

-- На современном движке окно аукциона — AuctionHouseFrame,
-- на классическом шаблоне — AuctionFrame. Поддерживаем оба.
local function IsAuctionHouseOpen()
    if AuctionHouseFrame and AuctionHouseFrame.IsShown and AuctionHouseFrame:IsShown() then
        return true
    end
    if AuctionFrame and AuctionFrame.IsShown and AuctionFrame:IsShown() then
        return true
    end
    return false
end

local function GetActiveMarket()
    if IsAuctionHouseOpen() and IsNeutralAuctionZone() then
        return "Neutral"
    end
    return GetPlayerFactionMarket()
end

-- комиссия аукциона: 5% у фракционных, 15% у нейтрального
DATA.FeeRates = { Alliance = 0.05, Horde = 0.05, Neutral = 0.15 }

local function GetFeeRate(marketKey)
    return DATA.FeeRates[marketKey] or 0.05
end

local function GetNetPrice(copper, marketKey)
    if not copper or copper <= 0 then return 0 end
    return math.floor(copper * (1 - GetFeeRate(marketKey)) + 0.5)
end

local function FormatMoney(copper)
    if not copper or copper <= 0 then return "0" .. L.MONEY_C end
    copper = math.floor(copper + 0.5)
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    local out = ""
    if g > 0 then out = out .. g .. L.MONEY_G end
    if s > 0 or g > 0 then out = out .. s .. L.MONEY_S end
    out = out .. c .. L.MONEY_C
    return out
end

local function FormatDuration(sec)
    sec = math.floor(sec or 0)
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if h > 0 then
        return string.format("%02d:%02d:%02d", h, m, s)
    end
    return string.format("%02d:%02d", m, s)
end

local function GetItemNameSafe(itemID)
    if not itemID then return L.UNKNOWN end
    if C_Item and C_Item.GetItemNameByID then
        local ok, name = pcall(C_Item.GetItemNameByID, itemID)
        if ok and name and not IsSecret(name) then return name end
    end
    if GetItemInfo then
        local ok, name = pcall(GetItemInfo, itemID)
        if ok and name and not IsSecret(name) then return name end
    end
    return string.format(L.UNKNOWN_ITEM, itemID)
end

local function GetItemIconSafe(itemID)
    if not itemID then return 133785 end
    if C_Item and C_Item.GetItemIconByID then
        local ok, icon = pcall(C_Item.GetItemIconByID, itemID)
        if ok and icon then return icon end
    end
    if GetItemIcon then
        local ok, icon = pcall(GetItemIcon, itemID)
        if ok and icon then return icon end
    end
    return 133785
end

-- Иконка «Избранное»: стандартная текстура WoW (в ruRU-шрифте символ ★
-- рисуется пустым прямоугольником). Горит золотым, когда предмет в избранном.
local STAR_TEXTURE = "Interface\\COMMON\\ReputationStar"

local function SetStarState(tex, isFav)
    if not tex then return end
    tex:SetTexture(STAR_TEXTURE)
    if isFav then
        tex:SetDesaturated(false)
        tex:SetAlpha(1)
        tex:SetVertexColor(1.00, 0.82, 0.20)
    else
        tex:SetDesaturated(true)
        tex:SetAlpha(0.9)
        tex:SetVertexColor(0.45, 0.45, 0.45)
    end
end

local function PruneOldData()
    if not FL.db or not FL.db.markets then return 0 end
    local cutoff = GetDayCutoffKey(FL.db.maxDays or 30)
    local removed = 0
    for idx = 1, #DATA.MarketOrder do
        local mTable = FL.db.markets[DATA.MarketOrder[idx]]
        if mTable then
            for itemID, entry in pairs(mTable) do
                if type(entry) == "table" and entry.days then
                    local hasAny = false
                    for dayKey in pairs(entry.days) do
                        if tostring(dayKey) < cutoff then
                            entry.days[dayKey] = nil
                            removed = removed + 1
                        else
                            hasAny = true
                        end
                    end
                    local keep = (FL.db.favorites and FL.db.favorites[itemID]) or entry.manual
                    if not hasAny and not keep then
                        mTable[itemID] = nil
                    end
                end
            end
        end
    end
    return removed
end

local function GetDatabaseStats(marketKey)
    marketKey = marketKey or selectedTab
    if marketKey == "Session" then marketKey = GetActiveMarket() end
    local itemsCount, recordsCount = 0, 0
    local mTable = FL.db and FL.db.markets and FL.db.markets[marketKey]
    if mTable then
        for _id, entry in pairs(mTable) do
            itemsCount = itemsCount + 1
            if type(entry) == "table" and entry.days then
                for _d in pairs(entry.days) do
                    recordsCount = recordsCount + 1
                end
            end
        end
    end
    return itemsCount, recordsCount
end

local function EnsureItemEntry(marketKey, itemID)
    if not itemID or not FL.db or not FL.db.markets then return nil end
    local mTable = FL.db.markets[marketKey]
    if not mTable then return nil end
    local entry = mTable[itemID]
    if type(entry) ~= "table" then
        entry = { days = {} }
        mTable[itemID] = entry
    end
    if not entry.days then entry.days = {} end
    return entry
end

local function RecordItemPrice(marketKey, itemID, price)
    if not itemID or not price or price <= 0 or IsSecret(itemID) or IsSecret(price) then return end
    local entry = EnsureItemEntry(marketKey, itemID)
    if not entry then return end
    if not entry.name and GetItemInfo then
        local ok, name = pcall(GetItemInfo, itemID)
        if ok and name and not IsSecret(name) then entry.name = name end
    end
    local today = GetTodayKey()
    local existing = entry.days[today]
    if type(existing) == "table" then
        if price < (existing.min or price) then existing.min = price end
        if price > (existing.max or price) then existing.max = price end
        existing.last = price
    else
        entry.days[today] = price
    end
    entry.lastSeen = price
end

local function GetAuctionatorPrice(itemID)
    if not itemID then return nil end
    if Auctionator and Auctionator.API and Auctionator.API.v1 and Auctionator.API.v1.GetAuctionPriceByItemID then
        local ok, price = pcall(Auctionator.API.v1.GetAuctionPriceByItemID, ADDON_NAME, itemID)
        if ok and price and not IsSecret(price) and price > 0 then
            return price
        end
    end
    return nil
end

-- Качество предмета (0 — серый мусор); nil, если клиент ещё не знает предмет
local function GetItemQualityInfo(itemID)
    if not itemID or not GetItemInfo then return nil end
    local ok, _name, _link, quality = pcall(GetItemInfo, itemID)
    if ok and type(quality) == "number" and not IsSecret(quality) then
        return quality
    end
    return nil
end

-- Снимок известных предметов: сумки + банк + уже отслеживаемые товары рынка.
-- marketKey можно передать явно (иначе берём активный рынок), чтобы скан
-- сработал именно для того аукциона, у которого игрок стоит.
local function SnapshotKnownItems(marketKey, trackUnknown)
    marketKey = marketKey or GetActiveMarket()
    if not FL.db or not FL.db.markets or not FL.db.markets[marketKey] then return 0 end
    local updated = 0
    local seen = {}

    local function ProcessItem(itemID)
        if not itemID or IsSecret(itemID) or seen[itemID] then return end
        seen[itemID] = true
        local price = GetAuctionatorPrice(itemID)
        if price then
            RecordItemPrice(marketKey, itemID, price)
            updated = updated + 1
            return
        end
        -- В Auctionator истории ещё нет: по явному запросу всё равно запоминаем
        -- предмет, чтобы он появился в списке рынка (серый мусор не тащим).
        if trackUnknown then
            local quality = GetItemQualityInfo(itemID)
            if quality and quality >= 2 then
                local entry = EnsureItemEntry(marketKey, itemID)
                if entry and not entry.name then
                    entry.name = GetItemNameSafe(itemID)
                end
            end
        end
    end

    for i = 1, #DATA.ContainerBags do
        local bag = DATA.ContainerBags[i]
        local numSlots = (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerNumSlots(bag))
            or (GetContainerNumSlots and GetContainerNumSlots(bag)) or 0
        for slot = 1, numSlots do
            local itemID = (C_Container and C_Container.GetContainerItemID and C_Container.GetContainerItemID(bag, slot))
                or (GetContainerItemID and GetContainerItemID(bag, slot))
            ProcessItem(itemID)
        end
    end

    local mTable = FL.db.markets[marketKey]
    for itemID in pairs(mTable) do
        if not seen[itemID] then
            seen[itemID] = true
            local price = GetAuctionatorPrice(itemID)
            if price then
                RecordItemPrice(marketKey, itemID, price)
                updated = updated + 1
            end
        end
    end

    return updated
end
local function ExtractDayPrice(rec)
    if type(rec) == "number" then
        return rec, rec
    elseif type(rec) == "table" then
        local val = rec.last or rec.min or rec.max or 0
        local peak = rec.max or val
        return val, peak
    end
    return 0, 0
end

local function AnalyzeItem(itemID, marketKey, skipRecord)
    marketKey = marketKey or GetActiveMarket()
    if marketKey == "Session" then marketKey = GetActiveMarket() end
    if not itemID or not FL.db or not FL.db.markets or not FL.db.markets[marketKey] then return nil end

    local aucPrice = GetAuctionatorPrice(itemID)
    if aucPrice and not skipRecord then
        RecordItemPrice(marketKey, itemID, aucPrice)
    end

    local entry = FL.db.markets[marketKey][itemID]
    if not entry or type(entry) ~= "table" or not entry.days then return nil end

    local prices = {}
    local peak = 0
    local latestPrice = 0
    local latestDay = ""
    for dayKey, rec in pairs(entry.days) do
        local p, dayPeak = ExtractDayPrice(rec)
        if p and p > 0 then
            prices[#prices + 1] = p
            if dayPeak > peak then peak = dayPeak end
            if tostring(dayKey) >= latestDay then
                latestDay = tostring(dayKey)
                latestPrice = p
            end
        end
    end

    local count = #prices
    if count == 0 then return nil end

    table.sort(prices)
    local median
    if count % 2 == 1 then
        median = prices[math.ceil(count / 2)]
    else
        median = math.floor((prices[count / 2] + prices[count / 2 + 1]) / 2)
    end

    -- минимальная цена лота: свежий скан аукциона, иначе последняя записанная цена
    local minPrice = aucPrice
    if not minPrice or minPrice <= 0 then minPrice = entry.lastSeen or latestPrice end
    if not minPrice or minPrice <= 0 then minPrice = median end

    local feePct = math.floor(GetFeeRate(marketKey) * 100 + 0.5)
    local netCurrent = GetNetPrice(minPrice, marketKey)
    local netMedian = GetNetPrice(median, marketKey)
    local undercut = math.max(1, minPrice - 1)
    local netUndercut = GetNetPrice(undercut, marketKey)

    local diffPct = 0
    if netMedian > 0 then
        diffPct = ((netCurrent - netMedian) / netMedian) * 100
    end

    local adviceText = L.ADV_COLLECT
    local verdict = "COLLECT"
    if count >= 2 and netMedian > 0 then
        if diffPct >= 15 then
            adviceText = string.format(L.ADV_HIGH, diffPct, FormatMoney(undercut), FormatMoney(netUndercut))
            verdict = "HIGH"
        elseif diffPct <= -15 then
            adviceText = string.format(L.ADV_DUMP, diffPct, FormatMoney(undercut), FormatMoney(netMedian))
            verdict = "DUMP"
        else
            adviceText = string.format(L.ADV_NORM, diffPct, FormatMoney(median), FormatMoney(netMedian))
            verdict = "NORM"
        end
    end

    return {
        days        = count,
        current     = minPrice,
        median      = median,
        peak        = peak,
        advice      = adviceText,
        verdict     = verdict,
        undercut    = undercut,
        netCurrent  = netCurrent,
        netMedian   = netMedian,
        netUndercut = netUndercut,
        feePct      = feePct,
        diffPct     = diffPct,
    }
end
-- Возвращает цену за 1 шт. и источник: "auction" (цена рынка) или "vendor" (вендор).
-- Вендорская цена берётся напрямую из данных предмета и НЕ облагается комиссией.
local function GetItemUnitValue(itemID, marketKey)
    marketKey = marketKey or GetActiveMarket()
    local stats = AnalyzeItem(itemID, marketKey, true)
    if stats and stats.median and stats.median > 0 then
        return stats.median, "auction"
    end
    local aucPrice = GetAuctionatorPrice(itemID)
    if aucPrice and aucPrice > 0 then return aucPrice, "auction" end

    local sellPrice
    if GetItemInfo then
        local ok, _name, _link, _quality, _ilvl, _reqLevel, _itemType, _itemSubType,
            _stack, _equipLoc, _texture, vendorPrice = pcall(GetItemInfo, itemID)
        if ok and type(vendorPrice) == "number" and not IsSecret(vendorPrice) and vendorPrice > 0 then
            sellPrice = vendorPrice
        end
    end
    if not sellPrice and C_Item and C_Item.GetItemInfo then
        local ok, _name, _link, _quality, _ilvl, _reqLevel, _itemType, _itemSubType,
            _stack, _equipLoc, _texture, vendorPrice = pcall(C_Item.GetItemInfo, itemID)
        if ok and type(vendorPrice) == "number" and not IsSecret(vendorPrice) and vendorPrice > 0 then
            sellPrice = vendorPrice
        end
    end
    if sellPrice then return sellPrice, "vendor" end
    return 0, nil
end

-- ============================================================================
-- Сессия фарма: время, GPH (чистыми), автопауза
-- ============================================================================
local function GetSessionElapsed()
    if not session.elapsed then session.elapsed = 0 end
    if session.running then
        local now = GetTime()
        -- после перезахода GetTime() начинается с нуля: старый lastTick бесполезен
        if not session.lastTick or session.lastTick <= 0 or session.lastTick > now then
            session.lastTick = now
            return session.elapsed
        end
        return session.elapsed + (now - session.lastTick)
    end
    return session.elapsed
end

local function GetSessionGPH()
    local el = GetSessionElapsed()
    if el < 5 or session.totalCopper <= 0 then return 0 end
    return math.floor((session.totalCopper / el) * 3600)
end

local function MarkSessionActivity()
    session.lastActivity = GetTime()
end

local function GetBagsValue(marketKey)
    marketKey = marketKey or GetActiveMarket()
    local totalGross, totalNet, countedStacks = 0, 0, 0
    for i = 1, #DATA.ContainerBags do
        local bag = DATA.ContainerBags[i]
        local numSlots = (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerNumSlots(bag))
            or (GetContainerNumSlots and GetContainerNumSlots(bag)) or 0
        for slot = 1, numSlots do
            local itemID, stackCount, isBound
            if C_Container and C_Container.GetContainerItemInfo then
                local info = C_Container.GetContainerItemInfo(bag, slot)
                if info then
                    itemID = info.itemID
                    stackCount = info.stackCount or 1
                    isBound = info.isBound
                end
            elseif GetContainerItemInfo then
                local _t, count, _l, _q, _r, _lu, _lk, _f, _ns, id = GetContainerItemInfo(bag, slot)
                itemID = id
                stackCount = count or 1
                if ItemLocation and C_Item and C_Item.IsBound then
                    local loc = ItemLocation:CreateFromBagAndSlot(bag, slot)
                    if loc and loc:IsValid() then isBound = C_Item.IsBound(loc) end
                end
            end
            if not itemID and GetContainerItemID then
                itemID = GetContainerItemID(bag, slot)
            end
            if itemID and not IsSecret(itemID) and not isBound then
                local unit, priceSource = GetItemUnitValue(itemID, marketKey)
                if unit and unit > 0 then
                    -- Вендорская цена уже чистая: комиссию аукциона с неё не берём.
                    local netUnit = (priceSource == "vendor") and unit or GetNetPrice(unit, marketKey)
                    totalGross = totalGross + (unit * stackCount)
                    totalNet = totalNet + (netUnit * stackCount)
                    countedStacks = countedStacks + 1
                end
            end
        end
    end
    return totalGross, totalNet, countedStacks
end
-- ============================================================================
-- UI: главное окно FarmLedger v2.0
-- ============================================================================
UI.toolButtons = {}

local function RegisterToolButton(btn)
    UI.toolButtons[#UI.toolButtons + 1] = btn
end

local function CreateSmallButton(parent, width, text)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(width, 24)
    local t = GetCurrentTheme()
    ApplySolidBox(btn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95,
        t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], 0.9, 1)
    btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btn.text:SetPoint("LEFT", 6, 0)
    btn.text:SetPoint("RIGHT", -6, 0)
    btn.text:SetJustifyH("CENTER")
    btn.text:SetWordWrap(false)
    btn.text:SetText(text or "")
    btn:SetScript("OnEnter", function(self)
        local th = GetCurrentTheme()
        SetBoxColors(self, th.rowHoverBg[1], th.rowHoverBg[2], th.rowHoverBg[3], th.rowHoverBg[4],
            th.tabActBrd[1], th.tabActBrd[2], th.tabActBrd[3], 1)
    end)
    btn:SetScript("OnLeave", function(self)
        local th = GetCurrentTheme()
        SetBoxColors(self, th.tabIdleBg[1], th.tabIdleBg[2], th.tabIdleBg[3], 0.95,
            th.tabIdleBrd[1], th.tabIdleBrd[2], th.tabIdleBrd[3], 0.9)
    end)
    RegisterToolButton(btn)
    return btn
end

-- Масштаб окна: шаги переключения 100% -> 110% -> 120% -> 130% -> 90%
DATA.ScaleSteps = { 1.00, 1.10, 1.20, 1.30, 0.90 }
-- Границы ресайза и стандартный размер окна (в единицах фрейма, без учёта масштаба)
DATA.WindowLimits = {
    minWidth  = 680,
    minHeight = 480,
    maxWidth  = 1400,
    maxHeight = 1000,
    defWidth  = 700,
    defHeight = 544,
}

local function GetScaleIndex(scale)
    local cur = tonumber(scale) or 1.0
    for i = 1, #DATA.ScaleSteps do
        if math.abs(DATA.ScaleSteps[i] - cur) < 0.001 then return i end
    end
    return 1
end

local function GetScalePercent()
    local s = (FL.db and FL.db.scale) or 1.0
    return math.floor(s * 100 + 0.5)
end

UI.mainFrame = CreateFrame("Frame", "FarmLedgerMainFrame", UIParent)
UI.mainFrame:SetSize(DATA.WindowLimits.defWidth, DATA.WindowLimits.defHeight)
UI.mainFrame:SetPoint("CENTER")
UI.mainFrame:SetMovable(true)
UI.mainFrame:SetResizable(true)
UI.mainFrame:EnableMouse(true)
UI.mainFrame:RegisterForDrag("LeftButton")
UI.mainFrame:SetClampedToScreen(true)
-- Разумные границы изменения размера: не даём сложить окно в точку
if UI.mainFrame.SetResizeBounds then
    pcall(UI.mainFrame.SetResizeBounds, UI.mainFrame, DATA.WindowLimits.minWidth,
        DATA.WindowLimits.minHeight, DATA.WindowLimits.maxWidth, DATA.WindowLimits.maxHeight)
elseif UI.mainFrame.SetMinResize then
    pcall(UI.mainFrame.SetMinResize, UI.mainFrame, DATA.WindowLimits.minWidth, DATA.WindowLimits.minHeight)
end
-- Базовый слой окна — MEDIUM: GameTooltip живёт на слое TOOLTIP и будет сверху
UI.mainFrame:SetFrameStrata("MEDIUM")
UI.mainFrame:Hide()
tinsert(UISpecialFrames, "FarmLedgerMainFrame")
ApplySolidBox(UI.mainFrame, 0.07, 0.07, 0.09, 0.96, 0.72, 0.58, 0.25, 1, 2)
UI.mainFrame:SetScript("OnDragStart", UI.mainFrame.StartMoving)
UI.mainFrame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)

-- Сохранение текущего размера окна в FarmLedgerDB (вызывается при ресайзе)
local function SaveWindowSize()
    if not FL.db then return end
    local w, h = UI.mainFrame:GetWidth(), UI.mainFrame:GetHeight()
    if not w or not h then return end
    FL.db.windowWidth = math.floor(w + 0.5)
    FL.db.windowHeight = math.floor(h + 0.5)
end

UI.mainFrame:SetScript("OnSizeChanged", function()
    SaveWindowSize()
    if FL.UpdateWindowLayout then FL.UpdateWindowLayout() end
end)

UI.headerBg = UI.mainFrame:CreateTexture(nil, "ARTWORK")
UI.headerBg:SetPoint("TOPLEFT", 2, -2)
UI.headerBg:SetPoint("TOPRIGHT", -2, -2)
UI.headerBg:SetHeight(46)
UI.headerBg:SetColorTexture(0.16, 0.13, 0.08, 0.95)

UI.headerLine = UI.mainFrame:CreateTexture(nil, "OVERLAY")
UI.headerLine:SetPoint("TOPLEFT", 2, -48)
UI.headerLine:SetPoint("TOPRIGHT", -2, -48)
UI.headerLine:SetHeight(1)
UI.headerLine:SetColorTexture(0.72, 0.58, 0.25, 0.9)

UI.logoFrame = CreateFrame("Frame", nil, UI.mainFrame)
UI.logoFrame:SetSize(28, 28)
UI.logoFrame:SetPoint("TOPLEFT", 12, -9)
ApplySolidBox(UI.logoFrame, 0.05, 0.05, 0.07, 1, 0.72, 0.58, 0.25, 1, 1)

UI.logoIcon = UI.logoFrame:CreateTexture(nil, "ARTWORK")
UI.logoIcon:SetPoint("TOPLEFT", 2, -2)
UI.logoIcon:SetPoint("BOTTOMRIGHT", -2, 2)
UI.logoIcon:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
UI.logoIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

UI.titleText = UI.mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
UI.titleText:SetPoint("TOPLEFT", UI.logoFrame, "TOPRIGHT", 10, -1)
UI.titleText:SetText("|cff00ff96FarmLedger|r |cffffd700v2.0|r")

UI.subTitle = UI.mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.subTitle:SetPoint("TOPLEFT", UI.logoFrame, "TOPRIGHT", 10, -18)
UI.subTitle:SetText(L.UI_SUBTITLE)

UI.closeBtn = CreateFrame("Button", nil, UI.mainFrame, "UIPanelCloseButton")
UI.closeBtn:SetSize(24, 24)
UI.closeBtn:SetPoint("TOPRIGHT", -6, -6)

UI.themeBtn = CreateSmallButton(UI.mainFrame, 152, "")
UI.themeBtn:SetPoint("RIGHT", UI.closeBtn, "LEFT", -6, 0)
UI.themeBtn.swatch = UI.themeBtn:CreateTexture(nil, "ARTWORK")
UI.themeBtn.swatch:SetSize(10, 10)
UI.themeBtn.swatch:SetPoint("LEFT", 8, 0)
UI.themeBtn.swatch:SetColorTexture(0.72, 0.58, 0.25, 1)
UI.themeBtn.text:SetPoint("LEFT", UI.themeBtn.swatch, "RIGHT", 6, 0)
UI.themeBtn.text:SetJustifyH("LEFT")
UI.themeBtn:SetScript("OnEnter", function(self)
    local th = GetCurrentTheme()
    SetBoxColors(self, th.rowHoverBg[1], th.rowHoverBg[2], th.rowHoverBg[3], th.rowHoverBg[4],
        th.tabActBrd[1], th.tabActBrd[2], th.tabActBrd[3], 1)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(L.THEME_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
UI.themeBtn:SetScript("OnLeave", function(self)
    local th = GetCurrentTheme()
    SetBoxColors(self, th.tabIdleBg[1], th.tabIdleBg[2], th.tabIdleBg[3], 0.95,
        th.tabIdleBrd[1], th.tabIdleBrd[2], th.tabIdleBrd[3], 0.9)
    GameTooltip:Hide()
end)

-- ============================================================================
-- Переключатель масштаба окна (компактный, в шапке рядом с темой)
-- ============================================================================
UI.scaleBtn = CreateSmallButton(UI.mainFrame, 104, "")
UI.scaleBtn:SetPoint("RIGHT", UI.themeBtn, "LEFT", -6, 0)
-- ЛКМ — крупнее, ПКМ — мельче (130% -> 120% -> 110% -> 100% -> 90%)
UI.scaleBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")

local function ApplyWindowScale(scale)
    local s = DATA.ScaleSteps[GetScaleIndex(scale)]
    UI.mainFrame:SetScale(s)
    if FL.db then FL.db.scale = s end
    -- После смены масштаба окно может вылезти за экран — возвращаем его в рамки
    local point, relativeTo, relativePoint, x, y = UI.mainFrame:GetPoint(1)
    if point and relativeTo then
        UI.mainFrame:ClearAllPoints()
        UI.mainFrame:SetPoint(point, relativeTo, relativePoint or point, x or 0, y or 0)
    end
    local pct = math.floor(s * 100 + 0.5)
    if UI.scaleBtn and UI.scaleBtn.text then
        UI.scaleBtn.text:SetText(string.format(L.SCALE_BTN, pct))
    end
end
FL.ApplyWindowScale = ApplyWindowScale

local function CycleWindowScale(dir)
    local idx = GetScaleIndex(FL.db and FL.db.scale)
    idx = ((idx - 1 + (dir or 1)) % #DATA.ScaleSteps) + 1
    ApplyWindowScale(DATA.ScaleSteps[idx])
    print(string.format(L.MSG_SCALE, math.floor(DATA.ScaleSteps[idx] * 100 + 0.5)))
end

UI.scaleBtn:SetScript("OnClick", function(_self, button)
    CycleWindowScale(button == "RightButton" and -1 or 1)
end)
SafeHookScript(UI.scaleBtn, "OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(string.format(L.SCALE_TT, GetScalePercent()), 1, 1, 1, true)
    GameTooltip:Show()
end)
SafeHookScript(UI.scaleBtn, "OnLeave", function() GameTooltip:Hide() end)
UI.scaleBtn.text:SetText(string.format(L.SCALE_BTN, GetScalePercent()))

UI.marketTabs = {}
for i = 1, #DATA.TabOrder do
    local mKey = DATA.TabOrder[i]
    local tab = CreateFrame("Button", nil, UI.mainFrame)
    tab:SetSize(164, 24)
    if i == 1 then
        tab:SetPoint("TOPLEFT", 12, -54)
    else
        tab:SetPoint("LEFT", UI.marketTabs[DATA.TabOrder[i - 1]], "RIGHT", 6, 0)
    end
    ApplySolidBox(tab, 0.13, 0.13, 0.16, 0.95, 0.35, 0.35, 0.40, 0.9, 1)
    tab.icon = tab:CreateTexture(nil, "ARTWORK")
    tab.icon:SetSize(16, 16)
    tab.icon:SetPoint("LEFT", 6, 0)
    tab.icon:SetTexture(DATA.MarketIcons[mKey] or 133785)
    tab.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    tab.text = tab:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tab.text:SetPoint("LEFT", tab.icon, "RIGHT", 5, 0)
    tab.text:SetPoint("RIGHT", -34, 0)
    tab.text:SetJustifyH("LEFT")
    tab.text:SetWordWrap(false)
    tab.text:SetText(DATA.MarketLabels[mKey])
    tab.count = tab:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    tab.count:SetPoint("RIGHT", -6, 0)
    tab.count:SetJustifyH("RIGHT")
    UI.marketTabs[mKey] = tab
    tab:SetScript("OnClick", function()
        selectedTab = mKey
        selectedItemID = nil
        FL.RefreshList()
    end)
end
UI.searchBox = CreateFrame("EditBox", "FarmLedgerSearchBox", UI.mainFrame)
UI.searchBox:SetSize(200, 22)
UI.searchBox:SetPoint("TOPLEFT", 12, -85)
UI.searchBox:SetAutoFocus(false)
UI.searchBox:SetFontObject(GameFontHighlightSmall)
UI.searchBox:SetTextInsets(6, 6, 0, 0)
UI.searchBox:SetMaxLetters(60)
ApplySolidBox(UI.searchBox, 0.08, 0.08, 0.10, 0.95, 0.32, 0.32, 0.36, 0.90, 1)
UI.searchBox.ph = UI.searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
UI.searchBox.ph:SetPoint("LEFT", 7, 0)
UI.searchBox.ph:SetText(L.SEARCH_PH)
UI.searchBox:SetScript("OnEscapePressed", function(self)
    self:SetText("")
    self:ClearFocus()
end)
UI.searchBox:SetScript("OnEnterPressed", function(self)
    self:ClearFocus()
end)
UI.searchBox:SetScript("OnTextChanged", function(self)
    local txt = self:GetText() or ""
    if txt == "" then
        self.ph:Show()
    else
        self.ph:Hide()
    end
    if UI.mainFrame:IsShown() then FL.RefreshList() end
end)

UI.filterBtn = CreateSmallButton(UI.mainFrame, 132, "")
UI.filterBtn:SetPoint("LEFT", UI.searchBox, "RIGHT", 8, 0)
UI.sortBtn = CreateSmallButton(UI.mainFrame, 132, "")
UI.sortBtn:SetPoint("LEFT", UI.filterBtn, "RIGHT", 8, 0)
UI.addItemBtn = CreateSmallButton(UI.mainFrame, 150, L.BTN_ADD_ITEM)
UI.addItemBtn:SetPoint("LEFT", UI.sortBtn, "RIGHT", 8, 0)

UI.statsSummary = UI.mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.statsSummary:SetPoint("TOPLEFT", 14, -113)
UI.statsSummary:SetJustifyH("LEFT")

UI.daysSlider = CreateFrame("Slider", "FarmLedgerDaysSlider", UI.mainFrame, "OptionsSliderTemplate")
UI.daysSlider:SetSize(200, 16)
UI.daysSlider:SetPoint("TOPLEFT", 14, -136)
UI.daysSlider:SetMinMaxValues(7, 60)
UI.daysSlider:SetValueStep(1)
UI.daysSlider:SetObeyStepOnDrag(true)
UI.daysSlider:SetValue(30)
if _G["FarmLedgerDaysSliderLow"] then _G["FarmLedgerDaysSliderLow"]:SetText(L.SLIDER_LOW) end
if _G["FarmLedgerDaysSliderHigh"] then _G["FarmLedgerDaysSliderHigh"]:SetText(L.SLIDER_HIGH) end
if _G["FarmLedgerDaysSliderText"] then _G["FarmLedgerDaysSliderText"]:SetText("") end

UI.sliderLabel = UI.mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.sliderLabel:SetPoint("LEFT", UI.daysSlider, "RIGHT", 14, 0)
UI.sliderLabel:SetText(string.format(L.KEEP_FMT, 30))

-- ============================================================================
-- Список товаров (с избранным вверху)
-- ============================================================================
UI.listBg = CreateFrame("Frame", nil, UI.mainFrame)
UI.listBg:SetPoint("TOPLEFT", 12, -158)
UI.listBg:SetPoint("BOTTOMLEFT", 12, 90)
UI.listBg:SetWidth(300)
ApplySolidBox(UI.listBg, 0.10, 0.10, 0.12, 0.95, 0.32, 0.32, 0.36, 0.90, 1)

UI.listTitle = UI.listBg:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
UI.listTitle:SetPoint("TOPLEFT", 10, -8)
UI.listTitle:SetText(L.LIST_HDR)

UI.listEmpty = UI.listBg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.listEmpty:SetPoint("TOP", 0, -60)
UI.listEmpty:SetWidth(270)
UI.listEmpty:SetJustifyH("CENTER")
UI.listEmpty:SetText(L.LIST_EMPTY)
UI.listEmpty:Hide()

UI.scrollFrame = CreateFrame("ScrollFrame", "FarmLedgerScrollFrame", UI.listBg, "UIPanelScrollFrameTemplate")
UI.scrollFrame:SetPoint("TOPLEFT", 6, -26)
UI.scrollFrame:SetPoint("BOTTOMRIGHT", -28, 6)

UI.scrollChild = CreateFrame("Frame", nil, UI.scrollFrame)
UI.scrollChild:SetSize(264, 1)
UI.scrollFrame:SetScrollChild(UI.scrollChild)
UI.detailBg = CreateFrame("Frame", nil, UI.mainFrame)
UI.detailBg:SetPoint("TOPRIGHT", -12, -158)
UI.detailBg:SetPoint("BOTTOMRIGHT", -12, 90)
UI.detailBg:SetPoint("LEFT", UI.listBg, "RIGHT", 8, 0)
ApplySolidBox(UI.detailBg, 0.11, 0.11, 0.14, 0.95, 0.32, 0.32, 0.36, 0.90, 1)

UI.detailHeader = UI.detailBg:CreateTexture(nil, "ARTWORK")
UI.detailHeader:SetPoint("TOPLEFT", 1, -1)
UI.detailHeader:SetPoint("TOPRIGHT", -1, -1)
UI.detailHeader:SetHeight(52)
UI.detailHeader:SetColorTexture(0.16, 0.14, 0.10, 0.90)

UI.detailStripe = UI.detailBg:CreateTexture(nil, "ARTWORK")
UI.detailStripe:SetPoint("TOPLEFT", 1, -1)
UI.detailStripe:SetPoint("BOTTOMLEFT", 1, 1)
UI.detailStripe:SetWidth(3)
UI.detailStripe:SetColorTexture(0.72, 0.58, 0.25, 1)

UI.detailIconFrame = CreateFrame("Frame", nil, UI.detailBg)
UI.detailIconFrame:SetSize(40, 40)
UI.detailIconFrame:SetPoint("LEFT", UI.detailHeader, "LEFT", 10, 0)
ApplySolidBox(UI.detailIconFrame, 0.05, 0.05, 0.07, 1, 0.72, 0.58, 0.25, 1, 1)

UI.detailIcon = UI.detailIconFrame:CreateTexture(nil, "ARTWORK")
UI.detailIcon:SetPoint("TOPLEFT", 2, -2)
UI.detailIcon:SetPoint("BOTTOMRIGHT", -2, 2)
UI.detailIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
UI.detailIcon:SetTexture(133785)

UI.detailTitle = UI.detailBg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
UI.detailTitle:SetPoint("LEFT", UI.detailIconFrame, "RIGHT", 10, 0)
UI.detailTitle:SetPoint("RIGHT", -42, 0)
UI.detailTitle:SetJustifyH("LEFT")
UI.detailTitle:SetWordWrap(false)
UI.detailTitle:SetText(L.SEL_TITLE)

UI.detailFavBtn = CreateFrame("Button", nil, UI.detailBg)
UI.detailFavBtn:SetSize(24, 24)
UI.detailFavBtn:SetPoint("TOPRIGHT", -8, -14)
UI.detailFavBtn.star = UI.detailFavBtn:CreateTexture(nil, "ARTWORK")
UI.detailFavBtn.star:SetSize(16, 16)
UI.detailFavBtn.star:SetPoint("CENTER", 0, 0)
SetStarState(UI.detailFavBtn.star, false)

UI.detailBody = UI.detailBg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.detailBody:SetPoint("TOPLEFT", 14, -62)
UI.detailBody:SetPoint("BOTTOMRIGHT", -12, 10)
UI.detailBody:SetJustifyH("LEFT")
UI.detailBody:SetJustifyV("TOP")
UI.detailBody:SetSpacing(3)
UI.detailBody:SetText(L.SEL_BODY)

-- ============================================================================
-- Панель вкладки «Сессия фарма»
-- ============================================================================
UI.sessionPane = CreateFrame("Frame", nil, UI.mainFrame)
UI.sessionPane:SetPoint("TOPLEFT", 12, -158)
UI.sessionPane:SetPoint("BOTTOMRIGHT", -12, 90)
UI.sessionPane:Hide()

UI.sesTopCard = CreateFrame("Frame", nil, UI.sessionPane)
UI.sesTopCard:SetPoint("TOPLEFT", 0, 0)
UI.sesTopCard:SetPoint("TOPRIGHT", 0, 0)
UI.sesTopCard:SetHeight(128)
ApplySolidBox(UI.sesTopCard, 0.11, 0.11, 0.14, 0.95, 0.72, 0.58, 0.25, 0.90, 1)

UI.sesStatus = UI.sesTopCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
UI.sesStatus:SetPoint("TOPLEFT", 14, -10)
UI.sesStatus:SetText(L.SES_STATUS_OF)

UI.sesStartBtn = CreateFrame("Button", nil, UI.sesTopCard, "UIPanelButtonTemplate")
UI.sesStartBtn:SetSize(110, 22)
UI.sesStartBtn:SetPoint("TOPRIGHT", -106, -8)
UI.sesStartBtn:SetText(L.SES_START)

UI.sesResetBtn = CreateFrame("Button", nil, UI.sesTopCard, "UIPanelButtonTemplate")
UI.sesResetBtn:SetSize(90, 22)
UI.sesResetBtn:SetPoint("TOPRIGHT", -10, -8)
UI.sesResetBtn:SetText(L.SES_RESET)

UI.sesStatsLeft = UI.sesTopCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.sesStatsLeft:SetPoint("TOPLEFT", 14, -36)
UI.sesStatsLeft:SetJustifyH("LEFT")
UI.sesStatsLeft:SetSpacing(5)

UI.sesStatsRight = UI.sesTopCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.sesStatsRight:SetPoint("TOPLEFT", 350, -36)
UI.sesStatsRight:SetJustifyH("LEFT")
UI.sesStatsRight:SetSpacing(5)

UI.sesFeeNote = UI.sesTopCard:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
UI.sesFeeNote:SetPoint("TOPLEFT", 14, -110)
UI.sesFeeNote:SetText("")

UI.sesLootCard = CreateFrame("Frame", nil, UI.sessionPane)
UI.sesLootCard:SetPoint("TOPLEFT", 0, -136)
UI.sesLootCard:SetPoint("TOPRIGHT", 0, -136)
UI.sesLootCard:SetPoint("BOTTOMRIGHT", 0, 0)
ApplySolidBox(UI.sesLootCard, 0.10, 0.10, 0.12, 0.95, 0.32, 0.32, 0.36, 0.90, 1)

UI.sesLootTitle = UI.sesLootCard:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
UI.sesLootTitle:SetPoint("TOPLEFT", 14, -8)
UI.sesLootTitle:SetText(L.SES_LOOT_HDR)

UI.sesLootScroll = CreateFrame("ScrollFrame", "FarmLedgerSessionLootScroll", UI.sesLootCard, "UIPanelScrollFrameTemplate")
UI.sesLootScroll:SetPoint("TOPLEFT", 8, -24)
UI.sesLootScroll:SetPoint("BOTTOMRIGHT", -28, 8)

UI.sesLootChild = CreateFrame("Frame", nil, UI.sesLootScroll)
UI.sesLootChild:SetSize(300, 1)
UI.sesLootScroll:SetScrollChild(UI.sesLootChild)

UI.sesLootBody = UI.sesLootChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
UI.sesLootBody:SetPoint("TOPLEFT", 6, -2)
UI.sesLootBody:SetPoint("TOPRIGHT", -2, -2)
UI.sesLootBody:SetJustifyH("LEFT")
UI.sesLootBody:SetJustifyV("TOP")
UI.sesLootBody:SetSpacing(3)
-- ============================================================================
-- Нижняя панель: сканы, очистка, миникарта, тултип
-- ============================================================================
UI.scanBtn = CreateFrame("Button", nil, UI.mainFrame, "UIPanelButtonTemplate")
UI.scanBtn:SetSize(130, 24)
UI.scanBtn:SetPoint("BOTTOMLEFT", 12, 42)
UI.scanBtn:SetText(L.BTN_SCAN)

UI.pruneBtn = CreateFrame("Button", nil, UI.mainFrame, "UIPanelButtonTemplate")
UI.pruneBtn:SetSize(130, 24)
UI.pruneBtn:SetPoint("LEFT", UI.scanBtn, "RIGHT", 8, 0)
UI.pruneBtn:SetText(L.BTN_PRUNE)

UI.mmToggleBtn = CreateSmallButton(UI.mainFrame, 150, "")
UI.mmToggleBtn:SetPoint("LEFT", UI.pruneBtn, "RIGHT", 8, 0)
SafeHookScript(UI.mmToggleBtn, "OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.MM_BTN_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
SafeHookScript(UI.mmToggleBtn, "OnLeave", function() GameTooltip:Hide() end)

UI.ttModeBtn = CreateSmallButton(UI.mainFrame, 178, "")
UI.ttModeBtn:SetPoint("LEFT", UI.mmToggleBtn, "RIGHT", 8, 0)
SafeHookScript(UI.ttModeBtn, "OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.TOOLTIP_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
SafeHookScript(UI.ttModeBtn, "OnLeave", function() GameTooltip:Hide() end)

UI.feedbackText = UI.mainFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
UI.feedbackText:SetPoint("BOTTOMLEFT", 14, 16)
UI.feedbackText:SetText(L.FEEDBACK_URL)

-- ============================================================================
-- Ручка изменения размера окна (правый нижний угол)
-- ============================================================================
UI.resizeGrip = CreateFrame("Button", nil, UI.mainFrame)
UI.resizeGrip:SetSize(16, 16)
UI.resizeGrip:SetPoint("BOTTOMRIGHT", -3, 3)
UI.resizeGrip:RegisterForDrag("LeftButton")
ApplySolidBox(UI.resizeGrip, 0.13, 0.13, 0.16, 0.95, 0.35, 0.35, 0.40, 0.9, 1)

-- Три «ступеньки» по диагонали — простая и читаемая ручка без Backdrop
UI.resizeGrip.lines = {}
for i = 1, 3 do
    local line = UI.resizeGrip:CreateTexture(nil, "ARTWORK")
    line:SetHeight(2)
    line:SetWidth(4 + (i - 1) * 4)
    line:SetPoint("BOTTOMRIGHT", -2, 2 + (i - 1) * 4)
    line:SetColorTexture(0.72, 0.58, 0.25, 1)
    UI.resizeGrip.lines[i] = line
end

-- Перед ресайзом перевешиваем окно в TOPLEFT: у окна с якорем CENTER
-- оно иначе растягивается симметрично и уголок «убегает» из-под курсора.
local function AnchorWindowToTopLeft()
    local point, relativeTo, relativePoint, x, y = UI.mainFrame:GetPoint(1)
    point = point or "TOPLEFT"
    if point == "TOPLEFT" then return end
    relativeTo = relativeTo or UIParent
    relativePoint = relativePoint or "CENTER"
    x, y = x or 0, y or 0
    local w = UI.mainFrame:GetWidth() or DATA.WindowLimits.defWidth
    local h = UI.mainFrame:GetHeight() or DATA.WindowLimits.defHeight
    if point == "CENTER" then
        x, y = x - w / 2, y + h / 2
    elseif point == "LEFT" then
        y = y + h / 2
    elseif point == "TOP" then
        x = x - w / 2
    elseif point == "BOTTOMLEFT" then
        y = y + h
    elseif point == "BOTTOMRIGHT" then
        x, y = x - w, y + h
    elseif point == "RIGHT" then
        x, y = x - w, y + h / 2
    elseif point == "BOTTOM" then
        x, y = x - w / 2, y + h
    elseif point == "TOPRIGHT" then
        x = x - w
    end
    UI.mainFrame:ClearAllPoints()
    UI.mainFrame:SetPoint("TOPLEFT", relativeTo, relativePoint, x, y)
end

local function ResetWindowSize()
    UI.mainFrame:SetSize(DATA.WindowLimits.defWidth, DATA.WindowLimits.defHeight)
    -- Возвращаем окно в пределы экрана (после роста от левого верхнего угла)
    local point, relativeTo, relativePoint, x, y = UI.mainFrame:GetPoint(1)
    if point and relativeTo then
        UI.mainFrame:ClearAllPoints()
        UI.mainFrame:SetPoint(point, relativeTo, relativePoint or point, x or 0, y or 0)
    end
    if FL.db then
        FL.db.windowWidth = DATA.WindowLimits.defWidth
        FL.db.windowHeight = DATA.WindowLimits.defHeight
    end
    print(string.format(L.MSG_RESIZE_OK, DATA.WindowLimits.defWidth, DATA.WindowLimits.defHeight))
end

local gripLastClick = 0
UI.resizeGrip:SetScript("OnMouseDown", function(_self, button)
    if button ~= "LeftButton" then return end
    local now = GetTime()
    if (now - gripLastClick) < 0.3 then
        gripLastClick = 0
        ResetWindowSize()
        return
    end
    gripLastClick = now
    AnchorWindowToTopLeft()
end)
UI.resizeGrip:SetScript("OnDragStart", function()
    UI.mainFrame:StartSizing("BOTTOMRIGHT")
end)
UI.resizeGrip:SetScript("OnDragStop", function()
    UI.mainFrame:StopMovingOrSizing()
    SaveWindowSize()
end)
UI.resizeGrip:SetScript("OnEnter", function(self)
    local th = GetCurrentTheme()
    SetBoxColors(self, th.rowHoverBg[1], th.rowHoverBg[2], th.rowHoverBg[3], th.rowHoverBg[4],
        th.tabActBrd[1], th.tabActBrd[2], th.tabActBrd[3], 1)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(L.RESIZE_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
UI.resizeGrip:SetScript("OnLeave", function(self)
    local th = GetCurrentTheme()
    SetBoxColors(self, th.tabIdleBg[1], th.tabIdleBg[2], th.tabIdleBg[3], 0.95,
        th.tabIdleBrd[1], th.tabIdleBrd[2], th.tabIdleBrd[3], 0.9)
    GameTooltip:Hide()
end)

-- ============================================================================
-- Диалог «Добавить предмет по ссылке/ID»
-- ============================================================================
UI.addFrame = CreateFrame("Frame", "FarmLedgerAddFrame", UI.mainFrame)
UI.addFrame:SetSize(400, 154)
UI.addFrame:SetPoint("CENTER", UI.mainFrame, "CENTER", 0, 40)
-- Дочерний фрейм остаётся поверх окна за счёт родителя, но в пределах MEDIUM,
-- чтобы тултипы не прятались за диалогом
UI.addFrame:SetFrameStrata("MEDIUM")
UI.addFrame:EnableMouse(true)
ApplySolidBox(UI.addFrame, 0.10, 0.10, 0.12, 0.98, 0.72, 0.58, 0.25, 1, 2)
UI.addFrame:Hide()
tinsert(UISpecialFrames, "FarmLedgerAddFrame")

UI.addTitle = UI.addFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
UI.addTitle:SetPoint("TOPLEFT", 16, -12)
UI.addTitle:SetText(L.ADD_TITLE)

UI.addHint = UI.addFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
UI.addHint:SetPoint("TOPLEFT", 16, -34)
UI.addHint:SetJustifyH("LEFT")
UI.addHint:SetText(L.ADD_HINT)

UI.addEdit = CreateFrame("EditBox", "FarmLedgerAddEditBox", UI.addFrame)
UI.addEdit:SetSize(368, 22)
UI.addEdit:SetPoint("TOPLEFT", 16, -56)
UI.addEdit:SetAutoFocus(false)
UI.addEdit:SetFontObject(GameFontHighlightSmall)
UI.addEdit:SetTextInsets(6, 6, 0, 0)
UI.addEdit:SetMaxLetters(160)
ApplySolidBox(UI.addEdit, 0.06, 0.06, 0.08, 0.98, 0.32, 0.32, 0.36, 0.90, 1)
UI.addEdit.ph = UI.addEdit:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
UI.addEdit.ph:SetPoint("LEFT", 7, 0)
UI.addEdit.ph:SetText(L.ADD_PH)
UI.addEdit:SetScript("OnTextChanged", function(self)
    if (self:GetText() or "") == "" then
        self.ph:Show()
    else
        self.ph:Hide()
    end
end)
UI.addEdit:SetScript("OnEscapePressed", function() UI.addFrame:Hide() end)

UI.addOkBtn = CreateFrame("Button", nil, UI.addFrame, "UIPanelButtonTemplate")
UI.addOkBtn:SetSize(100, 22)
UI.addOkBtn:SetPoint("BOTTOMRIGHT", -16, 14)
UI.addOkBtn:SetText(L.BTN_ADD)

UI.addCancelBtn = CreateFrame("Button", nil, UI.addFrame, "UIPanelButtonTemplate")
UI.addCancelBtn:SetSize(100, 22)
UI.addCancelBtn:SetPoint("RIGHT", UI.addOkBtn, "LEFT", -8, 0)
UI.addCancelBtn:SetText(L.BTN_CANCEL)
-- ============================================================================
-- Тулбар: режимы, подписи, применение темы
-- ============================================================================
local function GetTooltipMode()
    local mode = FL.db and FL.db.tooltipMode
    if mode ~= "always" and mode ~= "shift" and mode ~= "off" then mode = "always" end
    return mode
end

function FL.UpdateToolbar()
    local fKey = FL.db.filter or "all"
    UI.filterBtn.text:SetText(string.format(L.FILTER_LABEL, DATA.FilterNames[fKey] or L.FILTER_ALL))
    local sKey = FL.db.sort or "name"
    UI.sortBtn.text:SetText(string.format(L.SORT_LABEL, DATA.SortNames[sKey] or L.SORT_NAME))
    local ttKey = GetTooltipMode()
    UI.ttModeBtn.text:SetText(string.format(L.TOOLTIP_LABEL, DATA.TooltipNames[ttKey] or L.TOOLTIP_ALL))
    local hideMM = FL.db.minimap and FL.db.minimap.hide
    UI.mmToggleBtn.text:SetText(string.format(L.MM_BTN_LABEL, hideMM and L.OFF or L.ON))
    UI.scaleBtn.text:SetText(string.format(L.SCALE_BTN, GetScalePercent()))
end

local function SetTooltipMode(mode)
    if mode ~= "always" and mode ~= "shift" and mode ~= "off" then return end
    FL.db.tooltipMode = mode
    FL.UpdateToolbar()
    print(string.format(L.MSG_TT_MODE, DATA.TooltipNames[mode] or mode))
end

local function CycleTooltipMode(dir)
    dir = dir or 1
    local cur = GetTooltipMode()
    local idx = 1
    for i = 1, #DATA.TooltipOrder do
        if DATA.TooltipOrder[i] == cur then idx = i break end
    end
    idx = ((idx - 1 + dir) % #DATA.TooltipOrder) + 1
    SetTooltipMode(DATA.TooltipOrder[idx])
end

local function CycleFilter(dir)
    dir = dir or 1
    local cur = FL.db.filter or "all"
    local idx = 1
    for i = 1, #DATA.FilterOrder do
        if DATA.FilterOrder[i] == cur then idx = i break end
    end
    idx = ((idx - 1 + dir) % #DATA.FilterOrder) + 1
    FL.db.filter = DATA.FilterOrder[idx]
    FL.UpdateToolbar()
    FL.RefreshList()
end

local function CycleSort(dir)
    dir = dir or 1
    local cur = FL.db.sort or "name"
    local idx = 1
    for i = 1, #DATA.SortOrder do
        if DATA.SortOrder[i] == cur then idx = i break end
    end
    idx = ((idx - 1 + dir) % #DATA.SortOrder) + 1
    FL.db.sort = DATA.SortOrder[idx]
    FL.UpdateToolbar()
    FL.RefreshList()
end

function FL.ApplyTheme()
    local t = GetCurrentTheme()

    SetBoxColors(UI.mainFrame, t.mainBg[1], t.mainBg[2], t.mainBg[3], t.mainBg[4],
        t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], t.mainBorder[4])
    UI.headerBg:SetColorTexture(t.headerBg[1], t.headerBg[2], t.headerBg[3], t.headerBg[4])
    UI.headerLine:SetColorTexture(t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
    UI.subTitle:SetTextColor(t.subText[1], t.subText[2], t.subText[3])
    SetBoxColors(UI.logoFrame, t.cardBg[1], t.cardBg[2], t.cardBg[3], 1,
        t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 1)

    for i = 1, #UI.toolButtons do
        local b = UI.toolButtons[i]
        SetBoxColors(b, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95,
            t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], 0.9)
        if b.text then b.text:SetTextColor(1, 1, 1) end
    end
    -- Ручка изменения размера: фон/рамка через хелперы, «ступеньки» — цветом акцента
    SetBoxColors(UI.resizeGrip, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95,
        t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], 0.9)
    for i = 1, #UI.resizeGrip.lines do
        UI.resizeGrip.lines[i]:SetColorTexture(t.accent[1], t.accent[2], t.accent[3], 1)
    end
    UI.themeBtn.swatch:SetColorTexture(t.accent[1], t.accent[2], t.accent[3], 1)
    UI.themeBtn.text:SetText(string.format(L.THEME_BTN, t.label))

    SetBoxColors(UI.searchBox, t.cardBg[1], t.cardBg[2], t.cardBg[3], 0.98,
        t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], 0.9)
    SetBoxColors(UI.listBg, t.cardBg[1], t.cardBg[2], t.cardBg[3], 0.95,
        t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], 0.9)
    SetBoxColors(UI.detailBg, t.cardBg2[1], t.cardBg2[2], t.cardBg2[3], 0.95,
        t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], 0.9)
    UI.detailHeader:SetColorTexture(t.detHdr[1], t.detHdr[2], t.detHdr[3], t.detHdr[4])
    UI.detailStripe:SetColorTexture(t.accent[1], t.accent[2], t.accent[3], 1)
    SetBoxColors(UI.detailIconFrame, t.cardBg[1], t.cardBg[2], t.cardBg[3], 1,
        t.accent[1], t.accent[2], t.accent[3], 1)

    SetBoxColors(UI.sesTopCard, t.cardBg2[1], t.cardBg2[2], t.cardBg2[3], 0.95,
        t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
    SetBoxColors(UI.sesLootCard, t.cardBg[1], t.cardBg[2], t.cardBg[3], 0.95,
        t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], 0.9)

    SetBoxColors(UI.addFrame, t.cardBg2[1], t.cardBg2[2], t.cardBg2[3], 0.98,
        t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 1)
    SetBoxColors(UI.addEdit, t.cardBg[1], t.cardBg[2], t.cardBg[3], 0.98,
        t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], 0.9)

    for i = 1, #DATA.TabOrder do
        local mKey = DATA.TabOrder[i]
        local tab = UI.marketTabs[mKey]
        if tab then
            if selectedTab == mKey then
                SetBoxColors(tab, t.tabActBg[1], t.tabActBg[2], t.tabActBg[3], 1,
                    t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
                tab.text:SetTextColor(t.tabActTxt[1], t.tabActTxt[2], t.tabActTxt[3])
            else
                SetBoxColors(tab, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95,
                    t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], 0.9)
                tab.text:SetTextColor(0.90, 0.90, 0.90)
            end
        end
    end

    -- GameTooltip всегда должен рисоваться поверх окна аддона
    if GameTooltip and GameTooltip.SetFrameStrata then
        pcall(GameTooltip.SetFrameStrata, GameTooltip, "TOOLTIP")
    end

    FL.UpdateToolbar()
    FL.UpdateMinimapButton()
    if UI.mainFrame:IsShown() then FL.RefreshList() end
end

-- ============================================================================
-- Кнопка у миникарты (чистые текстуры, без Backdrop)
-- ============================================================================
local function UpdateMinimapPos(angleDeg)
    if not minimapButton then return end
    local rad = math.rad(angleDeg or 215)
    local w = Minimap:GetWidth()
    local radius = (w and w > 50) and ((w / 2) + 8) or 80
    minimapButton:ClearAllPoints()
    minimapButton:SetPoint("CENTER", Minimap, "CENTER",
        math.cos(rad) * radius, math.sin(rad) * radius)
end

function FL.UpdateMinimapButton()
    FL.db.minimap = FL.db.minimap or { hide = false }
    if not minimapButton then return end
    if FL.db.minimap.hide then
        minimapButton:Hide()
    else
        minimapButton:Show()
        UpdateMinimapPos(FL.db.minimapAngle or 215)
    end
    if FL.UpdateToolbar then FL.UpdateToolbar() end
end

local function ToggleMinimapButton()
    FL.db.minimap = FL.db.minimap or { hide = false }
    FL.db.minimap.hide = not FL.db.minimap.hide
    FL.UpdateMinimapButton()
    print(FL.db.minimap.hide and L.MSG_MM_HIDDEN or L.MSG_MM_SHOWN)
end

local function CreateMinimapButton()
    if minimapButton then return minimapButton end
    local btn = CreateFrame("Button", "FarmLedgerMinimapButton", Minimap)
    btn:SetSize(32, 32)
    btn:SetFrameStrata("MEDIUM")
    btn:SetFrameLevel(8)
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:RegisterForDrag("LeftButton")

    btn.bg = btn:CreateTexture(nil, "BACKGROUND")
    btn.bg:SetSize(24, 24)
    btn.bg:SetPoint("CENTER", 0, 0)
    btn.bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

    btn.icon = btn:CreateTexture(nil, "ARTWORK")
    btn.icon:SetSize(20, 20)
    btn.icon:SetPoint("CENTER", 0, 0)
    btn.icon:SetTexture("Interface\\Icons\\INV_Misc_Coin_01")
    btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    btn.overlay = btn:CreateTexture(nil, "OVERLAY")
    btn.overlay:SetSize(54, 54)
    btn.overlay:SetPoint("TOPLEFT", 0, 0)
    btn.overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

    btn.hl = btn:CreateTexture(nil, "HIGHLIGHT")
    btn.hl:SetSize(32, 32)
    btn.hl:SetPoint("CENTER", 0, 0)
    btn.hl:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    btn.hl:SetBlendMode("ADD")

    local dragging = false
    btn:SetScript("OnDragStart", function()
        dragging = true
        btn:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            if not mx then return end
            local cx, cy = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            cx, cy = cx / scale, cy / scale
            local angle = math.deg(math.atan2(cy - my, cx - mx))
            FL.db.minimapAngle = angle
            UpdateMinimapPos(angle)
        end)
    end)
    btn:SetScript("OnDragStop", function()
        dragging = false
        btn.justDragged = true
        btn:SetScript("OnUpdate", nil)
    end)

    btn:SetScript("OnClick", function(_self, button)
        if dragging or btn.justDragged then
            btn.justDragged = nil
            return
        end
        if button == "RightButton" then
            local mKey = GetActiveMarket()
            local c = SnapshotKnownItems(mKey, true)
            if UI.mainFrame:IsShown() then FL.RefreshList() end
            print(string.format(L.MSG_SCANNED, DATA.MarketLabels[mKey] or mKey, c))
        else
            FL.ToggleWindow()
        end
    end)

    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        local mKey = GetActiveMarket()
        local itemsCount, recordsCount = GetDatabaseStats(mKey)
        local gross, net, stacks = GetBagsValue(mKey)
        GameTooltip:AddLine("|cff00ff96FarmLedger v2.0|r (" .. (DATA.MarketLabels[mKey] or mKey) .. ")")
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(L.MM_ITEMS, itemsCount, 0.8, 0.8, 0.8, 1, 1, 1)
        GameTooltip:AddDoubleLine(L.MM_RECORDS, recordsCount, 0.8, 0.8, 0.8, 1, 1, 1)
        GameTooltip:AddDoubleLine(L.MM_DAYS, string.format(L.MM_DAYS_VAL, FL.db.maxDays or 30),
            0.8, 0.8, 0.8, 0, 1, 0.6)
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(string.format(L.MM_BAGS, stacks), FormatMoney(gross),
            0.8, 0.8, 0.8, 1, 0.84, 0)
        GameTooltip:AddDoubleLine(L.MM_BAGS_NET, FormatMoney(net), 0.8, 0.8, 0.8, 0.2, 1, 0.4)
        if session.running or session.elapsed > 0 then
            local gphStr = FormatMoney(GetSessionGPH()) .. L.MONEY_GPH
            GameTooltip:AddDoubleLine(L.MM_SESSION_GH, gphStr, 0.8, 0.8, 0.8, 0.2, 1, 0.4)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L.MM_LMB)
        GameTooltip:AddLine(L.MM_RMB)
        GameTooltip:AddLine(L.MM_DRAG)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("|cff888888" .. L.FEEDBACK_URL .. "|r")
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    minimapButton = btn
    FL.UpdateMinimapButton()
    return btn
end
-- ============================================================================
-- Обработчики кнопок
-- ============================================================================
local SubmitAddItem

UI.themeBtn:SetScript("OnClick", function()
    local idx = 1
    for i = 1, #THEME_ORDER do
        if THEME_ORDER[i] == (FL.db.theme or "gold") then idx = i break end
    end
    local key = THEME_ORDER[(idx % #THEME_ORDER) + 1]
    FL.db.theme = key
    FL.ApplyTheme()
end)

UI.filterBtn:SetScript("OnClick", function(_self, button)
    CycleFilter(button == "RightButton" and -1 or 1)
end)
SafeHookScript(UI.filterBtn, "OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.FILTER_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
SafeHookScript(UI.filterBtn, "OnLeave", function() GameTooltip:Hide() end)

UI.sortBtn:SetScript("OnClick", function(_self, button)
    CycleSort(button == "RightButton" and -1 or 1)
end)
SafeHookScript(UI.sortBtn, "OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.SORT_TT, 1, 1, 1, true)
    GameTooltip:Show()
end)
SafeHookScript(UI.sortBtn, "OnLeave", function() GameTooltip:Hide() end)

UI.ttModeBtn:SetScript("OnClick", function(_self, button)
    CycleTooltipMode(button == "RightButton" and -1 or 1)
end)

UI.mmToggleBtn:SetScript("OnClick", function()
    ToggleMinimapButton()
end)

UI.scanBtn:SetScript("OnClick", function()
    local mKey = GetActiveMarket()
    local c = SnapshotKnownItems(mKey, true)
    if UI.mainFrame:IsShown() then FL.RefreshList() end
    print(string.format(L.MSG_SCANNED, DATA.MarketLabels[mKey] or mKey, c))
end)

UI.pruneBtn:SetScript("OnClick", function()
    local removed = PruneOldData()
    if UI.mainFrame:IsShown() then FL.RefreshList() end
    print(string.format(L.MSG_PRUNE_OK, removed))
end)

UI.addItemBtn:SetScript("OnClick", function()
    if UI.addFrame:IsShown() then
        UI.addFrame:Hide()
    else
        UI.addFrame:Show()
        UI.addEdit:SetText("")
        UI.addEdit.ph:Show()
        UI.addEdit:SetFocus()
    end
end)

UI.addCancelBtn:SetScript("OnClick", function() UI.addFrame:Hide() end)
UI.addOkBtn:SetScript("OnClick", function() SubmitAddItem() end)

local function ParseItemIDFromText(text)
    if type(text) ~= "string" or text == "" then return nil end
    local direct = text:match("^%s*(%d+)%s*$")
    if direct then return tonumber(direct) end
    local fromLink = text:match("item:(%d+)")
    if fromLink then return tonumber(fromLink) end
    local fromHLink = text:match("Hitem:(%d+)")
    if fromHLink then return tonumber(fromHLink) end
    return nil
end

local function ShowAddFrame()
    if not UI.mainFrame:IsShown() then
        UI.mainFrame:Show()
        FL.RefreshList()
    end
    UI.addFrame:Show()
    UI.addEdit:SetText("")
    UI.addEdit.ph:Show()
    UI.addEdit:SetFocus()
end

function SubmitAddItem()
    local itemID = ParseItemIDFromText(UI.addEdit:GetText())
    if not itemID then
        print(L.MSG_ADD_BAD)
        return
    end
    local marketKey = (selectedTab == "Session") and GetActiveMarket() or selectedTab
    if not FL.db.markets[marketKey] then marketKey = GetActiveMarket() end
    local mTable = FL.db.markets[marketKey]
    if not mTable then
        print(L.MSG_ADD_BAD)
        return
    end
    if mTable[itemID] then
        print(L.MSG_ADD_EXIST)
        UI.addFrame:Hide()
        selectedItemID = itemID
        FL.RefreshList()
        return
    end
    local entry = EnsureItemEntry(marketKey, itemID)
    if not entry then
        print(L.MSG_ADD_BAD)
        return
    end
    entry.manual = true
    entry.name = GetItemNameSafe(itemID)
    entry.addedAt = time()
    selectedTab = marketKey
    selectedItemID = itemID
    UI.addFrame:Hide()
    FL.RefreshList()
    print(string.format(L.MSG_ADDED, entry.name, DATA.MarketLabels[marketKey] or marketKey))
end

function FL.ToggleWindow()
    if UI.mainFrame:IsShown() then
        UI.mainFrame:Hide()
    else
        -- как в v1.5: при открытии сразу показываем рынок, у которого стоим
        -- (в Пиратской бухте откроется вкладка «Пиратская бухта»)
        if selectedTab ~= "Session" then
            selectedTab = GetActiveMarket()
            FL.ApplyTheme()
        end
        UI.mainFrame:Show()
        FL.RefreshList()
    end
end

-- ============================================================================
-- Список: строки, фильтр, сортировка, избранное
-- ============================================================================
UI.rows = {}

-- ============================================================================
-- Адаптивная раскладка: слева список товаров, справа карточка деталей
-- ============================================================================
DATA.ListLayout = { split = 0.45, minList = 220, minDetail = 300 }

function FL.UpdateWindowLayout()
    if not UI.mainFrame or not UI.listBg then return end
    local totalW = UI.mainFrame:GetWidth() or DATA.WindowLimits.defWidth
    local innerW = totalW - 32 -- 12 слева + 8 между панелями + 12 справа
    local listW = math.floor(innerW * DATA.ListLayout.split + 0.5)
    if listW < DATA.ListLayout.minList then listW = DATA.ListLayout.minList end
    if (innerW - listW) < DATA.ListLayout.minDetail then
        listW = math.max(DATA.ListLayout.minList, innerW - DATA.ListLayout.minDetail)
    end
    UI.listBg:SetWidth(listW)

    local childW = math.max(120, listW - 36)
    if UI.scrollChild then UI.scrollChild:SetWidth(childW) end
    for i = 1, #UI.rows do
        UI.rows[i]:SetWidth(math.max(100, childW - 6))
    end
    if UI.listEmpty then UI.listEmpty:SetWidth(math.max(100, listW - 30)) end

    -- Вкладки рынков тянем по ширине окна, чтобы они не вылезали за край
    local tabCount = #DATA.TabOrder
    if tabCount > 0 then
        local tabW = math.floor((totalW - 24 - 6 * (tabCount - 1)) / tabCount)
        if tabW < 96 then tabW = 96 end
        if tabW > 200 then tabW = 200 end
        for i = 1, tabCount do
            local tab = UI.marketTabs[DATA.TabOrder[i]]
            if tab then tab:SetWidth(tabW) end
        end
    end
end
FL.UpdateWindowLayout()

local function StyleTabs()
    local t = GetCurrentTheme()
    for i = 1, #DATA.TabOrder do
        local mKey = DATA.TabOrder[i]
        local tab = UI.marketTabs[mKey]
        if tab then
            if selectedTab == mKey then
                SetBoxColors(tab, t.tabActBg[1], t.tabActBg[2], t.tabActBg[3], 1,
                    t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
                tab.text:SetTextColor(t.tabActTxt[1], t.tabActTxt[2], t.tabActTxt[3])
            else
                SetBoxColors(tab, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95,
                    t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], 0.9)
                tab.text:SetTextColor(0.90, 0.90, 0.90)
            end
        end
    end
end

local function SetRowSelected(row, isSelected)
    local t = GetCurrentTheme()
    if isSelected then
        SetBoxColors(row, t.rowSelBg[1], t.rowSelBg[2], t.rowSelBg[3], t.rowSelBg[4],
            t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
    else
        SetBoxColors(row, t.rowBg[1], t.rowBg[2], t.rowBg[3], t.rowBg[4],
            t.rowBrd[1], t.rowBrd[2], t.rowBrd[3], t.rowBrd[4])
    end
    row.selected = isSelected
end

local function CreateRow(index)
    local row = CreateFrame("Button", nil, UI.scrollChild)
    row:SetPoint("TOPLEFT", 0, -((index - 1) * 26))
    row:SetSize(258, 24)
    local t = GetCurrentTheme()
    ApplySolidBox(row, t.rowBg[1], t.rowBg[2], t.rowBg[3], t.rowBg[4],
        t.rowBrd[1], t.rowBrd[2], t.rowBrd[3], t.rowBrd[4], 1)

    row.star = CreateFrame("Button", nil, row)
    row.star:SetSize(18, 18)
    row.star:SetPoint("LEFT", 3, 0)
    row.star.icon = row.star:CreateTexture(nil, "ARTWORK")
    row.star.icon:SetSize(14, 14)
    row.star.icon:SetPoint("CENTER", 0, 0)
    SetStarState(row.star.icon, false)
    row.star:SetScript("OnClick", function()
        if not row.itemID then return end
        FL.db.favorites = FL.db.favorites or {}
        if FL.db.favorites[row.itemID] then
            FL.db.favorites[row.itemID] = nil
        else
            FL.db.favorites[row.itemID] = true
        end
        FL.RefreshList()
    end)

    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(18, 18)
    row.icon:SetPoint("LEFT", 23, 0)
    row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.name:SetPoint("LEFT", 45, 0)
    row.name:SetPoint("RIGHT", -76, 0)
    row.name:SetJustifyH("LEFT")
    row.name:SetWordWrap(false)

    row.price = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.price:SetPoint("RIGHT", -5, 0)
    row.price:SetWidth(70)
    row.price:SetJustifyH("RIGHT")
    row.price:SetWordWrap(false)

    row:SetScript("OnClick", function()
        if not row.itemID then return end
        selectedItemID = row.itemID
        FL.RefreshList()
    end)

    row:SetScript("OnEnter", function(self)
        if not self.selected then
            local th = GetCurrentTheme()
            SetBoxColors(self, th.rowHoverBg[1], th.rowHoverBg[2], th.rowHoverBg[3], th.rowHoverBg[4],
                th.tabActBrd[1], th.tabActBrd[2], th.tabActBrd[3], 0.9)
        end
        if self.itemID then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            local stats = AnalyzeItem(self.itemID, self.marketKey, true)
            GameTooltip:AddLine(GetItemNameSafe(self.itemID), 1, 1, 1)
            if stats then
                GameTooltip:AddDoubleLine(string.format(L.TT_MEDIAN, DATA.MarketLabels[self.marketKey] or "", stats.days),
                    FormatMoney(stats.median), 0.8, 0.8, 0.8, 1, 1, 1)
                GameTooltip:AddDoubleLine(L.DET_PEAK, FormatMoney(stats.peak), 0.8, 0.8, 0.8, 1, 0.84, 0)
                GameTooltip:AddDoubleLine(L.DET_NET, FormatMoney(stats.netCurrent), 0.8, 0.8, 0.8, 0.2, 1, 0.4)
            else
                GameTooltip:AddLine(L.ADV_COLLECT, 0.7, 0.7, 0.7, true)
            end
            GameTooltip:Show()
        end
    end)
    row:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
        SetRowSelected(self, self.selected)
    end)

    UI.rows[index] = row
    return row
end

local function ToggleFavorite(itemID)
    if not itemID then return end
    FL.db.favorites = FL.db.favorites or {}
    if FL.db.favorites[itemID] then
        FL.db.favorites[itemID] = nil
    else
        FL.db.favorites[itemID] = true
    end
    FL.RefreshList()
end

local function UpdateDetailView()
    if selectedTab == "Session" then return end
    local marketKey = selectedTab
    local favorites = FL.db.favorites or {}

    if not selectedItemID then
        UI.detailIconFrame:SetAlpha(0.45)
        UI.detailIcon:SetTexture(133785)
        UI.detailTitle:SetText(L.SEL_TITLE)
        UI.detailBody:SetText(L.SEL_BODY)
        UI.detailFavBtn:Hide()
        return
    end

    local itemID = selectedItemID
    local isFav = favorites[itemID] and true or false
    local entry = FL.db.markets[marketKey] and FL.db.markets[marketKey][itemID]
    local name = (type(entry) == "table" and entry.name) or GetItemNameSafe(itemID)

    UI.detailIconFrame:SetAlpha(1)
    UI.detailIcon:SetTexture(GetItemIconSafe(itemID))
    UI.detailTitle:SetText(isFav and ("|cffffd700" .. name .. "|r") or name)

    UI.detailFavBtn:Show()
    SetStarState(UI.detailFavBtn.star, isFav)
    UI.detailFavBtn:SetScript("OnClick", function() ToggleFavorite(itemID) end)
    UI.detailFavBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine(isFav and L.FAV_DEL or L.FAV_ADD, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    UI.detailFavBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local stats = AnalyzeItem(itemID, marketKey, true)
    if not stats then
        UI.detailBody:SetText(string.format("%s%s\n\n%s", L.DET_MKT,
            DATA.MarketLabels[marketKey] or marketKey, L.ADV_COLLECT))
        return
    end

    local lines = {}
    lines[#lines + 1] = string.format("%s%s   |cff888888%s|r", L.DET_MKT,
        DATA.MarketLabels[marketKey] or marketKey, string.format(L.DET_FEE, stats.feePct))
    lines[#lines + 1] = L.DET_CUR .. FormatMoney(stats.current)
    lines[#lines + 1] = string.format(L.DET_MEDIAN, stats.days, FormatMoney(stats.median))
    lines[#lines + 1] = L.DET_PEAK .. FormatMoney(stats.peak)
    lines[#lines + 1] = L.DET_NET .. FormatMoney(stats.netCurrent)
    lines[#lines + 1] = string.format(L.DET_UNDERCUT, FormatMoney(stats.undercut),
        FormatMoney(stats.netUndercut))
    lines[#lines + 1] = L.DET_ADVICE .. stats.advice
    lines[#lines + 1] = " "

    lines[#lines + 1] = L.DET_HISTORY
    local hist = {}
    if type(entry) == "table" and entry.days then
        for dayKey, rec in pairs(entry.days) do
            local val, peak = ExtractDayPrice(rec)
            if val and val > 0 then
                hist[#hist + 1] = { day = tostring(dayKey), val = val, peak = peak }
            end
        end
    end
    table.sort(hist, function(a, b) return a.day > b.day end)
    for i = 1, math.min(#hist, 7) do
        local h = hist[i]
        lines[#lines + 1] = string.format(L.DET_HIST_MAX, h.day, FormatMoney(h.val), FormatMoney(h.peak))
    end
    if #hist == 0 then
        lines[#lines + 1] = "  |cff888888" .. L.DET_NO_DATA .. "|r"
    end

    UI.detailBody:SetText(table.concat(lines, "\n"))
end
function FL.RefreshList()
    if not UI.mainFrame then return end
    if FL.UpdateWindowLayout then FL.UpdateWindowLayout() end
    StyleTabs()

    local isSession = (selectedTab == "Session")
    UI.sessionPane:SetShown(isSession)
    UI.listBg:SetShown(not isSession)
    UI.detailBg:SetShown(not isSession)
    UI.statsSummary:SetShown(not isSession)
    UI.daysSlider:SetShown(not isSession)
    UI.sliderLabel:SetShown(not isSession)
    UI.searchBox:SetShown(not isSession)
    UI.filterBtn:SetShown(not isSession)
    UI.sortBtn:SetShown(not isSession)
    UI.addItemBtn:SetShown(not isSession)

    for i = 1, #DATA.MarketOrder do
        local key = DATA.MarketOrder[i]
        local cnt = 0
        local mt = FL.db.markets[key]
        if mt then
            for _ in pairs(mt) do cnt = cnt + 1 end
        end
        if UI.marketTabs[key] then
            UI.marketTabs[key].count:SetText(cnt > 0 and tostring(cnt) or "")
        end
    end
    if UI.marketTabs.Session then
        local sesCnt = #session.items
        UI.marketTabs.Session.count:SetText(sesCnt > 0 and tostring(sesCnt) or "")
    end

    if isSession then
        UpdateSessionUI()
        return
    end

    local marketKey = selectedTab
    local mTable = FL.db.markets[marketKey] or {}
    local search = string.lower(UI.searchBox:GetText() or "")
    local filterKey = FL.db.filter or "all"
    local sortKey = FL.db.sort or "name"
    local favorites = FL.db.favorites or {}

    local list = {}
    for itemID, entry in pairs(mTable) do
        if type(entry) == "table" then
            local name = entry.name or GetItemNameSafe(itemID)
            local stats = AnalyzeItem(itemID, marketKey, true)
            local isFav = favorites[itemID] and true or false
            local pass = true
            if search ~= "" and not string.find(string.lower(name), search, 1, true) then
                pass = false
            end
            if pass then
                if filterKey == "profit" then
                    pass = stats ~= nil and stats.days >= 2 and stats.diffPct >= 0
                elseif filterKey == "dump" then
                    pass = stats ~= nil and stats.verdict == "DUMP"
                elseif filterKey == "favorites" then
                    pass = isFav
                end
            end
            if pass then
                list[#list + 1] = { id = itemID, name = name, stats = stats, fav = isFav }
            end
        end
    end

    table.sort(list, function(a, b)
        if a.fav ~= b.fav then return a.fav end
        if sortKey == "median" then
            local am = (a.stats and a.stats.median) or 0
            local bm = (b.stats and b.stats.median) or 0
            if am ~= bm then return am > bm end
        elseif sortKey == "profit" then
            local ap = (a.stats and a.stats.diffPct) or -9999
            local bp = (b.stats and b.stats.diffPct) or -9999
            if ap ~= bp then return ap > bp end
        end
        return string.lower(a.name or "") < string.lower(b.name or "")
    end)

    for i = 1, #UI.rows do UI.rows[i]:Hide() end
    local total = #list
    for i = 1, math.min(total, 60) do
        local data = list[i]
        local row = UI.rows[i] or CreateRow(i)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -((i - 1) * 26))
        row:SetWidth(math.max(100, (UI.scrollChild:GetWidth() or 264) - 6))
        row.itemID = data.id
        row.marketKey = marketKey
        row.name:SetText(data.fav and ("|cffffd700" .. data.name .. "|r") or data.name)
        if data.stats then
            row.price:SetText(FormatMoney(data.stats.median))
        else
            row.price:SetText("|cff888888—|r")
        end
        SetStarState(row.star.icon, data.fav)
        row.icon:SetTexture(GetItemIconSafe(data.id))
        SetRowSelected(row, (selectedItemID == data.id))
        row:Show()
    end
    UI.scrollChild:SetHeight(math.max(1, total * 26))
    UI.listEmpty:SetShown(total == 0)

    local itemsCount, recordsCount = GetDatabaseStats(marketKey)
    local summary = string.format(L.STATS_FMT, DATA.MarketLabels[marketKey] or marketKey,
        itemsCount, recordsCount)
    if not Auctionator then summary = summary .. L.NO_AUC_WARN end
    UI.statsSummary:SetText(summary)
    UI.sliderLabel:SetText(string.format(L.KEEP_FMT, FL.db.maxDays or 30))

    UpdateDetailView()
end

-- ============================================================================
-- Сессия фарма: логика
-- ============================================================================
local function GetItemQualitySafe(itemID)
    if not itemID or not GetItemInfo then return 1 end
    local ok, quality = pcall(function() return select(3, GetItemInfo(itemID)) end)
    if ok and type(quality) == "number" then return quality end
    return 1
end

-- Классификация добычи: руда/камни, травы, всё остальное.
-- Подклассы 7/7 (руда и камни) и 7/9 (травы) работают на современном клиенте;
-- ID-таблицы страхуют, если предмет ещё не попал в кэш.
DATA.MiningItemIds = {
    [2770] = true, [2771] = true, [2772] = true, [2775] = true, [2776] = true,  -- медь/олово/железо/серебро/золото
    [3858] = true, [7911] = true, [10620] = true, [11370] = true,               -- мифрил/торий/чёрное железо
    [2835] = true, [2836] = true, [2838] = true, [7912] = true, [12365] = true, -- камни
    [12363] = true, [9262] = true,                                               -- аркан-кристалл, чёрный витриол
    [4278] = true, [5833] = true, [3340] = true,                                 -- квестовые жилы
    -- самоцветы и ювелирные материалы Classic
    [818] = true, [774] = true, [1210] = true, [1206] = true, [1705] = true,
    [1529] = true, [3864] = true, [7909] = true, [7910] = true,
    [12361] = true, [12364] = true, [12799] = true, [12800] = true,
    [5498] = true, [5500] = true, [7971] = true, [13926] = true,
}
DATA.HerbItemIds = {
    [2447] = true, [765] = true, [2449] = true, [785] = true, [2450] = true, [2452] = true,
    [2453] = true, [3820] = true, [3355] = true, [3369] = true, [3356] = true, [3357] = true,
    [3818] = true, [3821] = true, [3358] = true, [3819] = true, [4625] = true, [8831] = true,
    [8836] = true, [8838] = true, [8839] = true, [8845] = true, [8846] = true,
    [13464] = true, [13463] = true, [13465] = true, [13466] = true, [13467] = true, [13468] = true,
    [19726] = true,
}

local function GetItemInfoSafe(itemID)
    if not itemID then return nil end
    if GetItemInfo then
        local ok, name, link, quality, ilvl, reqLevel, itemType, itemSubType,
            stackCount, equipLoc, texture, sellPrice, classID, subclassID = pcall(GetItemInfo, itemID)
        if ok then
            return name, link, quality, ilvl, reqLevel, itemType, itemSubType,
                stackCount, equipLoc, texture, sellPrice, classID, subclassID
        end
    end
    if C_Item and C_Item.GetItemInfo then
        local ok, name, link, quality, ilvl, reqLevel, itemType, itemSubType,
            stackCount, equipLoc, texture, sellPrice, classID, subclassID = pcall(C_Item.GetItemInfo, itemID)
        if ok then
            return name, link, quality, ilvl, reqLevel, itemType, itemSubType,
                stackCount, equipLoc, texture, sellPrice, classID, subclassID
        end
    end
    return nil
end

-- Мгновенные данные предмета (без ожидания кэша сервера): тип/подтип и класс.
-- Нужны, чтобы трава и руда распознавались сразу при подборе, даже когда
-- GetItemInfo ещё возвращает nil. C_Item.GetItemInfoInstant — основной путь,
-- глобальный GetItemInfoInstant — фоллбэк для клиентов без C_Item.
local function GetItemInstantSafe(itemID)
    if not itemID then return nil end
    local getter = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
    if type(getter) ~= "function" then return nil end
    local ok, _itemID, itemType, itemSubType, _equipLoc, _icon, classID, subclassID
        = pcall(getter, itemID)
    if not ok then return nil end
    if IsSecret(itemType) then itemType = nil end
    if IsSecret(itemSubType) then itemSubType = nil end
    if IsSecret(classID) then classID = nil end
    if IsSecret(subclassID) then subclassID = nil end
    if type(classID) ~= "number" then classID = nil end
    if type(subclassID) ~= "number" then subclassID = nil end
    return classID, subclassID, itemType, itemSubType
end

local function GetItemClassSafe(itemID)
    local _, _, _, _, _, _, _, _, _, _, _, classID, subclassID = GetItemInfoSafe(itemID)
    if type(classID) == "number" and not IsSecret(classID) then
        return classID, subclassID
    end
    return GetItemInstantSafe(itemID)
end

local function GetItemCategory(itemID)
    if not itemID then return "other" end
    -- Травы и руда/камни сначала по ID: это работает даже до кэширования предмета.
    if DATA.HerbItemIds[itemID] then return "herb" end
    if DATA.MiningItemIds[itemID] then return "mining" end

    local classID, subclassID, _instantType, instantSubType = GetItemClassSafe(itemID)
    if classID then
        if classID == 7 and subclassID == 9 then return "herb" end   -- Trade Goods / Herb
        if classID == 7 and subclassID == 7 then return "mining" end -- Trade Goods / Metal & Stone
        if classID == 3 then return "mining" end                     -- Gem (самоцветы)
        if classID == 7 and subclassID == 4 then return "mining" end -- Trade Goods / Jewelcrafting
        return "other"
    end

    -- Класс не пришёл, но GetItemInfoInstant уже отдал подтип: этого достаточно.
    if instantSubType then
        local herbSub = _G.ITEM_SUBCLASS_HERB
        local miningSub = _G.ITEM_SUBCLASS_METAL_STONE
        if (herbSub and instantSubType == herbSub) or instantSubType == "Herb" then
            return "herb"
        end
        if (miningSub and instantSubType == miningSub) or instantSubType == "Metal & Stone" then
            return "mining"
        end
    end

    -- Если класс ещё неизвестен, помогаем себе по названию.
    local name = GetItemNameSafe(itemID)
    if name and not IsSecret(name) then
        local lower = string.lower(name)
        if string.find(lower, " ore", 1, true) or string.sub(lower, -3) == "ore"
            or string.find(lower, " stone", 1, true) or string.sub(lower, -5) == "stone" then
            return "mining"
        end
        if string.find(name, "руда", 1, true) or string.find(name, "руды", 1, true)
            or string.find(name, "камень", 1, true) then
            return "mining"
        end
    end
    return "other"
end

local function GetSessionItemCategory(itemID)
    -- Категорию всегда определяет сам предмет: травы -> Herbs,
    -- руда/камни/самоцветы -> Ore & Stones, всё остальное -> Other loot.
    local category = GetItemCategory(itemID)
    if category == "herb" or category == "mining" then return category end
    -- Для предметов, которые клиент ещё не закэшировал (класс неизвестен),
    -- допускаем подсказку из окна добычи, но только травы/руду — не любой лут.
    if not GetItemClassSafe(itemID) then
        local source = session.lootSourceCategory and session.lootSourceCategory[itemID]
        if source == "herb" or source == "mining" then return source end
    end
    return "other"
end

-- ============================================================================
-- Scarce-дропы: кастомная строка «Scarce» в первых строках тултипа предмета
-- ============================================================================
DATA.ScarceScanLines = 6
local scarceScanTooltip
local SCARCE_RESULT_CACHE = {}

local function StripColorCodes(text)
    if type(text) ~= "string" then return nil end
    local plain = text:gsub("|c%x%x%x%x%x%x%x%x", "")
    plain = plain:gsub("|r", "")
    plain = plain:gsub("|T.-\124t", "")
    return plain
end

local function TextHasScarce(text)
    local plain = StripColorCodes(text)
    if not plain then return false end
    return string.find(string.lower(plain), "scarce", 1, true) ~= nil
end

-- Основной путь: C_TooltipInfo.GetItemByID (клиент 16001). Отдаёт строки
-- тултипа без отрисовки, поэтому безопасен в бою и не мигает на экране.
local function GetTooltipInfoLines(itemID)
    if not (C_TooltipInfo and C_TooltipInfo.GetItemByID) then return nil end
    local ok, data = pcall(C_TooltipInfo.GetItemByID, itemID)
    if not ok or type(data) ~= "table" or type(data.lines) ~= "table" then return nil end
    local texts = {}
    for i = 1, math.min(#data.lines, DATA.ScarceScanLines) do
        local line = data.lines[i]
        local text = type(line) == "table" and (line.leftText or line.rightText) or line
        if type(text) == "string" then texts[#texts + 1] = text end
    end
    return texts
end

local function EnsureScarceScanTooltip()
    if scarceScanTooltip then return scarceScanTooltip end
    local ok, frame = pcall(CreateFrame, "GameTooltip", "FarmLedgerScarceScanTooltip",
        UIParent, "GameTooltipTemplate")
    if not ok or not frame then return nil end
    pcall(frame.SetOwner, frame, UIParent, "ANCHOR_NONE")
    scarceScanTooltip = frame
    return frame
end

-- Фоллбэк: скрытый GameTooltip, если C_TooltipInfo недоступен.
local function GetHiddenTooltipLines(itemID)
    local tip = EnsureScarceScanTooltip()
    if not tip then return nil end
    local set = false
    if tip.SetItemByID then
        local ok = pcall(tip.SetItemByID, tip, itemID)
        set = ok and true or false
    end
    if not set and tip.SetHyperlink then
        local ok = pcall(tip.SetHyperlink, tip, "item:" .. tostring(itemID))
        set = ok and true or false
    end
    if not set then return nil end
    local texts = {}
    local name = tip.GetName and tip:GetName()
    local num = (tip.NumLines and tip:NumLines()) or 0
    for i = 1, math.min(num, DATA.ScarceScanLines) do
        local line = name and _G[name .. "TextLeft" .. i]
        if line then
            local ok, value = pcall(line.GetText, line)
            if ok and type(value) == "string" and value ~= "" then
                texts[#texts + 1] = value
            end
        end
    end
    if tip.ClearLines then pcall(tip.ClearLines, tip) end
    return texts
end

local function ItemHasScarceLine(itemID)
    if not itemID or IsSecret(itemID) then return false end
    local infoLines = GetTooltipInfoLines(itemID)
    if infoLines then
        for i = 1, #infoLines do
            if TextHasScarce(infoLines[i]) then return true end
        end
    end
    local hiddenLines = GetHiddenTooltipLines(itemID)
    if hiddenLines then
        for i = 1, #hiddenLines do
            if TextHasScarce(hiddenLines[i]) then return true end
        end
    end
    return false
end

-- Дефицитный дроп = стандартное качество 4+ ИЛИ строка «Scarce» в тултипе
-- (на сервере WoW: Forever Pyrite и другие scarce-предметы бывают белыми/зелёными).
local function IsScarceDrop(itemID)
    if not itemID then return false end
    local quality = GetItemQualitySafe(itemID)
    if type(quality) == "number" and quality >= 4 then return true end
    local cached = SCARCE_RESULT_CACHE[itemID]
    if cached ~= nil then return cached end
    local scarce = ItemHasScarceLine(itemID)
    -- Кэшируем только достоверный результат: отрицательный — лишь когда
    -- предмет уже известен клиенту (иначе пустой тултип даст ложное «нет»).
    if scarce then
        SCARCE_RESULT_CACHE[itemID] = true
    elseif GetItemInfoSafe(itemID) then
        SCARCE_RESULT_CACHE[itemID] = false
    end
    return scarce
end

local function SessionAddItem(itemID, count)
    if not itemID or not count or count <= 0 then return end
    if IsSecret(itemID) or IsSecret(count) then return end
    count = math.floor(count)
    if count <= 0 then return end
    local marketKey = GetActiveMarket()
    local unit, priceSource = GetItemUnitValue(itemID, marketKey)
    if not unit or unit <= 0 then unit = 0 end
    -- Нет аукционной цены — берём цену вендора как есть, без вычета комиссии
    -- аукциона; нет и её — предмет всё равно попадает в список с ценой 0c.
    local netUnit
    if unit <= 0 then
        netUnit = 0
    elseif priceSource == "vendor" then
        netUnit = unit
    else
        netUnit = GetNetPrice(unit, marketKey)
    end
    session.marketKey = marketKey
    session.totalCopper = session.totalCopper + (netUnit * count)
    if IsScarceDrop(itemID) then
        session.scarceCount = session.scarceCount + count
    end
    local category = GetSessionItemCategory(itemID)
    local found
    for i = 1, #session.items do
        if session.items[i].id == itemID then
            found = session.items[i]
            break
        end
    end
    if found then
        found.count = found.count + count
        found.value = found.value + (netUnit * count)
        found.category = category
    else
        session.items[#session.items + 1] = {
            id = itemID,
            count = count,
            value = netUnit * count,
            category = category,
        }
    end
    session.lootVersion = (session.lootVersion or 0) + 1
    MarkSessionActivity()
    if selectedTab == "Session" and UI.mainFrame:IsShown() then UpdateSessionUI() end
end

-- ============================================================================
-- Дедупликация лута: чат и сумки сообщают об одном и том же предмете
-- ============================================================================
DATA.LootDedupeSeconds = 15

local function PruneLootCredits(credits, now)
    for id, entry in pairs(credits) do
        if (now - (entry.at or 0)) > DATA.LootDedupeSeconds then
            credits[id] = nil
        end
    end
end

-- Списываем count из «кредита» противоположного источника: если этот же
-- предмет уже посчитан из чата, обновление сумок его повторно не добавит.
local function ConsumeLootCredit(credits, itemID, count, now)
    PruneLootCredits(credits, now)
    local entry = credits[itemID]
    if not entry then return count end
    local used = math.min(count, entry.count or 0)
    entry.count = (entry.count or 0) - used
    if entry.count <= 0 then credits[itemID] = nil end
    return count - used
end

local function AddLootCredit(credits, itemID, count, now)
    local entry = credits[itemID]
    if entry and (now - (entry.at or 0)) <= DATA.LootDedupeSeconds then
        entry.count = (entry.count or 0) + count
        entry.at = now
    else
        credits[itemID] = { count = count, at = now }
    end
end

-- Записывает подобранный предмет в сессию ровно один раз, независимо от того,
-- пришло ли сообщение из чата раньше обновления сумок или наоборот.
local function RecordSessionLoot(itemID, count, fromChat)
    if not itemID or not count or count <= 0 then return end
    local now = GetTime()
    session.chatLootCredits = session.chatLootCredits or {}
    session.bagLootCredits = session.bagLootCredits or {}
    local sourceCredits = fromChat and session.bagLootCredits or session.chatLootCredits
    local targetCredits = fromChat and session.chatLootCredits or session.bagLootCredits
    local remaining = ConsumeLootCredit(sourceCredits, itemID, count, now)
    if remaining <= 0 then return end
    AddLootCredit(targetCredits, itemID, remaining, now)
    SessionAddItem(itemID, remaining)
end

local function StartOrResumeSession()
    if session.running then
        session.elapsed = GetSessionElapsed()
        session.running = false
        session.lastTick = 0
        -- Отменяем отложенные счётчики узлов: на паузе они не должны сработать.
        session.pendingGather = {}
        session.gatherToken = (session.gatherToken or 0) + 1
        print(L.SES_MSG_PAUSE)
    else
        if session.elapsed == 0 and #session.items == 0 then
            session.startedAt = time()
        end
        session.running = true
        session.lastTick = GetTime()
        MarkSessionActivity()
        session.chatLootCredits = {}
        session.bagLootCredits = {}
        sessionSnapshot = BuildBagSnapshot()
        print(L.SES_MSG_START)
    end
    UpdateSessionUI()
end

local function ResetSession()
    session.running = false
    session.elapsed = 0
    session.lastTick = 0
    session.totalCopper = 0
    session.veinNodes = 0
    session.herbNodes = 0
    session.mobDrops = 0
    session.scarceCount = 0
    session.lastGatherTime = 0
    session.lastActivity = 0
    session.startedAt = nil
    session.marketKey = nil
    session.items = {}
    session.lootVersion = (session.lootVersion or 0) + 1
    session.pendingGather = {}
    -- Не сбрасываем в 0: старые таймеры не должны совпасть с токенами новой сессии.
    session.gatherToken = (session.gatherToken or 0) + 1
    session.lastGatherCastAt = {}
    session.lastNodeCountAt = {}
    session.recentLootSources = {}
    session.lootSourceCategory = {}
    session.lastLootOpenedAt = 0
    session.skinningUntil = 0
    session.chatLootCredits = {}
    session.bagLootCredits = {}
    sessionSnapshot = BuildBagSnapshot()
    print(L.SES_MSG_RESET)
    if selectedTab == "Session" and UI.mainFrame:IsShown() then
        UpdateSessionUI()
    end
    if UI.mainFrame:IsShown() then FL.RefreshList() end
end

local lastSessionLootVersion = -1
local lastSessionLootWidth = -1
DATA.SessionCategoryOrder = { "mining", "herb", "other" }

local function GetSessionCategoryLabel(category)
    if category == "mining" then return L.SES_CAT_MINING end
    if category == "herb" then return L.SES_CAT_HERB end
    return L.SES_CAT_OTHER
end

function UpdateSessionUI()
    if not UI.mainFrame or not UI.sesStatus then return end
    if session.running then
        UI.sesStatus:SetText(L.SES_STATUS_ON)
    elseif session.elapsed > 0 then
        UI.sesStatus:SetText(L.SES_STATUS_PA)
    else
        UI.sesStatus:SetText(L.SES_STATUS_OF)
    end
    UI.sesStartBtn:SetText(session.running and L.SES_PAUSE
        or ((session.elapsed > 0) and L.SES_RESUME or L.SES_START))

    local elapsed = GetSessionElapsed()
    UI.sesStatsLeft:SetText(
        L.SES_TIME .. " |cffffffff" .. FormatDuration(elapsed) .. "|r\n" ..
        L.SES_TOTAL .. " |cffffd700" .. FormatMoney(session.totalCopper) .. "|r\n" ..
        L.SES_GPH .. " |cff33ff66" .. FormatMoney(GetSessionGPH()) .. L.MONEY_GPH .. "|r"
    )
    UI.sesStatsRight:SetText(
        L.SES_VEINS .. " |cffffffff" .. tostring(session.veinNodes or 0) .. "|r\n" ..
        L.SES_HERBS .. " |cff33ff66" .. tostring(session.herbNodes or 0) .. "|r\n" ..
        L.SES_MOB_DROPS .. " |cffaaaaaa" .. tostring(session.mobDrops or 0) .. "|r\n" ..
        L.SES_SCARCE .. " |cffff9900" .. tostring(session.scarceCount or 0) .. "|r"
    )

    local feePct = math.floor(GetFeeRate(session.marketKey or GetActiveMarket()) * 100 + 0.5)
    UI.sesFeeNote:SetText(string.format(L.SES_NET_NOTE, feePct))

    local lootWidth = math.floor((UI.sesLootScroll:GetWidth() or 0) - 16)
    if lootWidth <= 0 then lootWidth = 280 end
    if (session.lootVersion or 0) ~= lastSessionLootVersion or lootWidth ~= lastSessionLootWidth then
        lastSessionLootVersion = session.lootVersion or 0
        lastSessionLootWidth = lootWidth
        UI.sesLootChild:SetWidth(lootWidth)

        local lines = {}
        if #session.items == 0 then
            lines[1] = L.SES_EMPTY
        else
            local groups = { mining = {}, herb = {}, other = {} }
            for i = 1, #session.items do
                local rec = session.items[i]
                local category = GetSessionItemCategory(rec.id)
                local group = groups[category] or groups.other
                group[#group + 1] = rec
            end

            for i = 1, #DATA.SessionCategoryOrder do
                local category = DATA.SessionCategoryOrder[i]
                local group = groups[category]
                if #group > 0 then
                    table.sort(group, function(a, b) return (a.value or 0) > (b.value or 0) end)
                    local itemCount, groupValue = 0, 0
                    for j = 1, #group do
                        itemCount = itemCount + (group[j].count or 0)
                        groupValue = groupValue + (group[j].value or 0)
                    end
                    if #lines > 0 then lines[#lines + 1] = " " end
                    lines[#lines + 1] = string.format(L.SES_CAT_LINE,
                        GetSessionCategoryLabel(category), itemCount, FormatMoney(groupValue))
                    for j = 1, #group do
                        local rec = group[j]
                        lines[#lines + 1] = string.format(L.SES_ITEM_LINE,
                            GetItemNameSafe(rec.id), rec.count or 1, FormatMoney(rec.value or 0))
                    end
                end
            end
        end

        UI.sesLootBody:SetText(table.concat(lines, "\n"))
        local textHeight = 0
        if UI.sesLootBody.GetStringHeight then
            textHeight = UI.sesLootBody:GetStringHeight() or 0
        end
        if textHeight <= 0 then textHeight = #lines * 15 end
        UI.sesLootChild:SetHeight(math.max(1, textHeight + 12))
    end
end

UI.sesStartBtn:SetScript("OnClick", function() StartOrResumeSession() end)
UI.sesResetBtn:SetScript("OnClick", function() ResetSession() end)

-- ============================================================================
-- Учёт добычи: слежение за сумками и сбором
-- ============================================================================
-- 0-4 — рюкзак и сумки, 5 — реагентная сумка (травы/руда на Retail-движке)
DATA.SessionBags = { 0, 1, 2, 3, 4, 5 }

function BuildBagSnapshot()
    local snap = {}
    for i = 1, #DATA.SessionBags do
        local bag = DATA.SessionBags[i]
        local numSlots = (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerNumSlots(bag))
            or (GetContainerNumSlots and GetContainerNumSlots(bag)) or 0
        for slot = 1, numSlots do
            local itemID, stackCount
            if C_Container and C_Container.GetContainerItemInfo then
                local info = C_Container.GetContainerItemInfo(bag, slot)
                if info then
                    itemID = info.itemID
                    stackCount = info.stackCount or 1
                end
            elseif GetContainerItemInfo then
                local _t, count, _l, _q, _r, _lu, _lk, _f, _ns, id = GetContainerItemInfo(bag, slot)
                itemID = id
                stackCount = count or 1
            end
            if not itemID and GetContainerItemID then
                itemID = GetContainerItemID(bag, slot)
            end
            if itemID and not IsSecret(itemID) then
                snap[itemID] = (snap[itemID] or 0) + (stackCount or 1)
            end
        end
    end
    return snap
end

local function OnBagContentsChanged()
    if not session.running then
        sessionSnapshot = nil
        return
    end
    local snap = BuildBagSnapshot()
    if not sessionSnapshot then
        sessionSnapshot = snap
        return
    end
    for itemID, count in pairs(snap) do
        local prev = sessionSnapshot[itemID] or 0
        if count > prev then
            RecordSessionLoot(itemID, count - prev, false)
        end
    end
    sessionSnapshot = snap
end

-- Названия профессий могут отличаться на кастомном сервере, поэтому
-- определяем категорию и по ID, и по названию заклинания.
DATA.GatherSpellCategory = {
    -- Сбор трав (ранги)
    [2366] = "herb", [2367] = "herb", [3570] = "herb", [11993] = "herb", [28695] = "herb",
    -- Горное дело (ранги)
    [2575] = "mining", [2576] = "mining", [3564] = "mining", [10248] = "mining", [29354] = "mining",
    -- Снятие шкур: не жила и не трава, но активность сессии поддерживает
    [8613] = "skinning", [8617] = "skinning", [8618] = "skinning", [10768] = "skinning", [32678] = "skinning",
}

DATA.GatherSpellNameHints = {
    ["mining"] = "mining",
    ["горное дело"] = "mining",
    ["herb gathering"] = "herb",
    ["herbalism"] = "herb",
    ["сбор трав"] = "herb",
    ["травничество"] = "herb",
    ["skinning"] = "skinning",
    ["снятие шкур"] = "skinning",
}

-- Два узла одной профессии не могут быть собраны быстрее 3 сек
-- (горное дело 3.2 сек, травничество 5 сек), поэтому это безопасный дебаунс
-- от двойного счёта «заклинание + лут + чат».
DATA.NodeCountDebounce = 3.0

local function GetSpellNameSafe(spellID)
    if not spellID then return nil end
    if C_Spell and C_Spell.GetSpellName then
        local ok, name = pcall(C_Spell.GetSpellName, spellID)
        if ok and type(name) == "string" and not IsSecret(name) then return name end
    end
    if GetSpellInfo then
        local ok, name = pcall(GetSpellInfo, spellID)
        if ok and type(name) == "string" and not IsSecret(name) then return name end
    end
    return nil
end

local function GetProfessionSpellCategory(spellID)
    if not spellID then return nil end
    local category = DATA.GatherSpellCategory[spellID]
    if category then return category end

    local name = GetSpellNameSafe(spellID)
    if not name then return nil end
    local lower = string.lower(name)
    category = DATA.GatherSpellNameHints[lower]
    if category then return category end

    if string.find(lower, "mining", 1, true) or string.find(name, "Горное дело", 1, true) then
        return "mining"
    end
    if string.find(lower, "herb gathering", 1, true) or string.find(lower, "herbalism", 1, true)
        or string.find(name, "Сбор трав", 1, true) or string.find(name, "Травничество", 1, true) then
        return "herb"
    end
    if string.find(lower, "skinning", 1, true) or string.find(name, "Снятие шкур", 1, true) then
        return "skinning"
    end
    return nil
end

local function CountGatherNode(category, fromCast)
    if not session.running then return end
    if category ~= "mining" and category ~= "herb" then return end
    local now = GetTime()
    local last = session.lastNodeCountAt[category]
    -- Успешный каст профессии — главный источник: каждый каст = новый узел.
    -- Окно добычи и чат лишь подстраховывают и дебаунсятся от каста.
    if not fromCast and last and (now - last) < DATA.NodeCountDebounce then
        session.pendingGather[category] = nil
        return
    end
    session.pendingGather[category] = nil
    session.lastNodeCountAt[category] = now
    if category == "mining" then
        session.veinNodes = (session.veinNodes or 0) + 1
    else
        session.herbNodes = (session.herbNodes or 0) + 1
    end
    session.lastGatherTime = now
    MarkSessionActivity()
    if selectedTab == "Session" and UI.mainFrame:IsShown() then UpdateSessionUI() end
end

local function QueueGatherNode(category)
    if not session.running then return end
    local token = (session.gatherToken or 0) + 1
    session.gatherToken = token
    session.pendingGather[category] = token
    local function finish()
        if not session.running then
            if session.pendingGather[category] == token then
                session.pendingGather[category] = nil
            end
            return
        end
        if session.pendingGather[category] ~= token then return end
        session.pendingGather[category] = nil
        CountGatherNode(category, true)
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(1.5, finish)
    else
        finish()
    end
end

local function GetRecentGatherCategory(now, maxAge)
    local miningAt = session.lastGatherCastAt.mining
    local herbAt = session.lastGatherCastAt.herb
    local age = maxAge or 6
    local miningRecent = miningAt and (now - miningAt) <= age
    local herbRecent = herbAt and (now - herbAt) <= age
    if miningRecent and herbRecent then
        return (herbAt > miningAt) and "herb" or "mining"
    elseif miningRecent then
        return "mining"
    elseif herbRecent then
        return "herb"
    end
    return nil
end

local function CountMobDrop()
    if not session.running then return end
    session.mobDrops = (session.mobDrops or 0) + 1
    MarkSessionActivity()
    if selectedTab == "Session" and UI.mainFrame:IsShown() then UpdateSessionUI() end
end

-- Анализ окна добычи: GameObject = жила/трава, Creature = труп моба.
local function GetTrackedGuidPrefix(guid)
    if type(guid) ~= "string" or IsSecret(guid) then return nil end
    return guid:match("^(%a+)%-")
end

local function CollectLootSources()
    local sources = {}
    if not GetLootSourceInfo or not GetNumLootItems then return sources end
    local ok, num = pcall(GetNumLootItems)
    if not ok or type(num) ~= "number" or IsSecret(num) then return sources end
    for slot = 1, num do
        local okSlot, info = pcall(function() return { GetLootSourceInfo(slot) } end)
        if okSlot then
            for i = 1, #info, 2 do
                local guid = info[i]
                local prefix = GetTrackedGuidPrefix(guid)
                if prefix == "GameObject" or prefix == "Creature" or prefix == "Player" or prefix == "Item" then
                    sources[#sources + 1] = { guid = guid, prefix = prefix }
                end
            end
        end
    end
    return sources
end

local function GetLootSlotItemID(slot)
    if not GetLootSlotLink then return nil end
    local ok, link = pcall(GetLootSlotLink, slot)
    if not ok or type(link) ~= "string" or IsSecret(link) then return nil end
    return tonumber(link:match("item:(%d+)"))
end

local function CollectLootItems()
    local items = {}
    local counts = { mining = 0, herb = 0, other = 0 }
    if not GetNumLootItems then return items, counts end
    local ok, num = pcall(GetNumLootItems)
    if not ok or type(num) ~= "number" or IsSecret(num) then return items, counts end
    for slot = 1, num do
        local itemID = GetLootSlotItemID(slot)
        if itemID then
            local category = GetItemCategory(itemID)
            counts[category] = (counts[category] or 0) + 1
            items[#items + 1] = { id = itemID, category = category }
        end
    end
    return items, counts
end

local function PruneLootSources(now)
    local tracked = 0
    for guid, at in pairs(session.recentLootSources) do
        if (now - at) > 120 then
            session.recentLootSources[guid] = nil
        else
            tracked = tracked + 1
        end
    end
    if tracked > 200 then session.recentLootSources = {} end
end

local function OnLootOpened(_autoLoot, isFromItem)
    if not session.running then return end
    local now = GetTime()
    session.lastLootOpenedAt = now
    local items, counts = CollectLootItems()
    local sources = CollectLootSources()

    local sourceKind
    local anyNewSource = false
    for i = 1, #sources do
        local source = sources[i]
        if source.prefix == "GameObject" then
            sourceKind = "node"
        elseif (source.prefix == "Creature" or source.prefix == "Player") and sourceKind ~= "node" then
            sourceKind = "corpse"
        elseif source.prefix == "Item" and not sourceKind then
            sourceKind = "item"
        end
        local lastAt = session.recentLootSources[source.guid]
        if not lastAt or (now - lastAt) > 60 then
            anyNewSource = true
        end
        session.recentLootSources[source.guid] = now
    end
    if isFromItem and not sourceKind then sourceKind = "item" end
    local isDuplicateSource = (#sources > 0) and not anyNewSource

    local recentNodeCategory = GetRecentGatherCategory(now, 3)
    local hasNodeSource = (sourceKind == "node")
    local nodeTotal = counts.mining + counts.herb
    if not recentNodeCategory and (not sourceKind or sourceKind == "node")
        and nodeTotal > 0 and counts.other == 0 then
        -- Клиент не прислал каст профессии и/или источник добычи, но в окне
        -- только руда/трава: это почти наверняка жила или куст, а не сундук.
        recentNodeCategory = (counts.herb >= counts.mining) and "herb" or "mining"
    end

    -- GameObject или недавний каст = окно жилы/куста. Сундук тоже GameObject,
    -- поэтому без совпадающих предметов он не увеличивает счётчик жил.
    local nodeLoot = hasNodeSource or (not sourceKind and recentNodeCategory ~= nil)
    if nodeLoot then
        -- Подстраховываемся окном добычи: если каст уже стоит в очереди,
        -- он сам посчитает узел; иначе дебаунс отсечёт двойной счёт.
        if recentNodeCategory and not isDuplicateSource
            and not session.pendingGather[recentNodeCategory] then
            CountGatherNode(recentNodeCategory)
        end
        -- Всю добычу жилы/куста относим к её категории, включая камни и бонусные
        -- предметы; для сундука без недавнего каста категории нет — уйдёт в «прочее».
        local mapCategory = recentNodeCategory
        for i = 1, #items do
            session.lootSourceCategory[items[i].id] = mapCategory or "other"
        end
    else
        -- Снятие шкур и сундуки/лари из сумок не считаем убийством моба.
        local isSkinning = now < (session.skinningUntil or 0)
        if isSkinning then session.skinningUntil = 0 end
        if sourceKind ~= "item" and not isSkinning and not isDuplicateSource then
            CountMobDrop()
        end
        for i = 1, #items do
            session.lootSourceCategory[items[i].id] = "other"
        end
    end

    PruneLootSources(now)
end

local function BuildLootChatPrefixes()
    local prefixes = {}
    local function add(value)
        if type(value) ~= "string" then return end
        local prefix = value:match("^(.-)%%[sd]")
        if prefix and #prefix >= 2 then prefixes[prefix] = true end
    end
    add(_G.LOOT_ITEM_SELF)
    add(_G.LOOT_ITEM_SELF_MULTIPLE)
    if not next(prefixes) then
        prefixes["You receive loot: "] = true
        prefixes["Вы получаете добычу: "] = true
    end
    return prefixes
end

DATA.LootChatPrefixes = BuildLootChatPrefixes()

local function IsSamePlayerName(name)
    if type(name) ~= "string" or name == "" or IsSecret(name) then return false end
    local me = UnitName and UnitName("player")
    if type(me) ~= "string" or IsSecret(me) then return false end
    local short = name
    if Ambiguate then
        local ok, value = pcall(Ambiguate, name, "short")
        if ok and type(value) == "string" and not IsSecret(value) then short = value end
    end
    return short == me or name == me
end

local function IsSelfLootMessage(text, playerName)
    if type(text) ~= "string" or IsSecret(text) then return false end
    if playerName ~= nil and not IsSamePlayerName(playerName) then return false end
    for prefix in pairs(DATA.LootChatPrefixes) do
        if text:sub(1, #prefix) == prefix then return true end
    end
    return text:find("You receive loot:", 1, true) ~= nil
        or text:find("Вы получаете добычу", 1, true) ~= nil
        or text:find("Ваша добыча", 1, true) ~= nil
        or text:find("Получена добыча", 1, true) ~= nil
        or text:find("Получено добычу", 1, true) ~= nil
end

-- Разбор ссылок из CHAT_MSG_LOOT: |Hitem:1234:...|h[Название]|h|rx3
-- itemID берём прямо из ссылки, поэтому парсер работает и без кэша предмета.
-- Каждую ссылку разбираем отдельным сегментом, чтобы суффикс "x3" одной
-- ссылки не приклеился к предыдущей в сообщениях с несколькими предметами.
local function ParseLootLinks(text)
    local loots = {}
    if type(text) ~= "string" or IsSecret(text) then return loots end
    local starts = {}
    for pos in text:gmatch("()|Hitem:") do
        starts[#starts + 1] = pos
    end
    for i = 1, #starts do
        local segment = text:sub(starts[i], (starts[i + 1] and (starts[i + 1] - 1)) or #text)
        local itemID = tonumber(segment:match("^|Hitem:(%d+)"))
        if itemID then
            local count = 1
            local suffix = segment:match("|h%[.-%]|h|r?%s*x(%d+)")
            if suffix then
                local parsed = tonumber(suffix)
                if parsed and parsed > 0 then count = parsed end
            end
            loots[#loots + 1] = { id = itemID, count = count }
        end
    end
    return loots
end

-- Путь через чат: пишем предмет в добычу сессии сразу, не дожидаясь сумок,
-- поэтому трава всегда попадает в секцию «Травы», даже если её нет в базе
-- сканов аукциона (цена тогда берётся из вендора или 0c).
local function OnLootChat(text, playerName)
    if not session.running then return end
    if not IsSelfLootMessage(text, playerName) then return end
    local loots = ParseLootLinks(text)
    if #loots == 0 then return end

    local now = GetTime()
    local lootWindowRecent = session.lastLootOpenedAt
        and (now - session.lastLootOpenedAt) <= 5
    for i = 1, #loots do
        local itemID = loots[i].id
        local category = GetItemCategory(itemID)
        if category == "herb" or category == "mining" then
            session.lootSourceCategory[itemID] = category
            -- Резервный путь подсчёта узла: окно добычи не разобрали,
            -- но недавно был успешный каст профессии.
            local lastCast = session.lastGatherCastAt[category]
            local castRecent = lastCast and (now - lastCast) <= 6
            if not lootWindowRecent and castRecent
                and not session.pendingGather[category] then
                CountGatherNode(category)
            end
        end
        RecordSessionLoot(itemID, loots[i].count, true)
    end
end

local function OnSpellCastSucceeded(spellID)
    if not session.running then return end
    if type(spellID) ~= "number" or IsSecret(spellID) then return end
    local category = GetProfessionSpellCategory(spellID)
    if not category then return end
    local now = GetTime()

    if category == "skinning" then
        session.skinningUntil = now + 5
        MarkSessionActivity()
        return
    end

    session.lastGatherCastAt[category] = now
    -- Успешный каст = новый узел. Окно добычи и чат — лишь подстраховка:
    -- они не посчитают этот же узел повторно.
    QueueGatherNode(category)
    MarkSessionActivity()
end




-- ============================================================================
-- Тултип предмета: медиана, пик, совет, подрезка
-- ============================================================================
local function AddLedgerLines(tooltip, itemID)
    if not itemID or not FL.db then return end
    local mode = GetTooltipMode()
    if mode == "off" then return end
    if mode == "shift" and not IsShiftKeyDown() then return end
    local mKey = GetActiveMarket()
    -- второй аргумент = записываем историю при просмотре тултипа,
    -- поэтому даже только что выставленные предметы попадают в учёт
    local stats = AnalyzeItem(itemID, mKey, false)
    if not stats then return end

    tooltip:AddLine(" ")
    tooltip:AddLine("|cff00ff96FarmLedger|r |cff888888(" .. (DATA.MarketLabels[mKey] or mKey) .. ")|r")
    tooltip:AddLine(string.format(L.TT_MEDIAN, DATA.MarketLabels[mKey] or mKey, stats.days)
        .. " " .. FormatMoney(stats.median), 0.8, 1, 0.8)
    tooltip:AddLine(string.format(L.TT_PEAK, FormatMoney(stats.current), FormatMoney(stats.peak)),
        1, 1, 0.8)
    tooltip:AddLine(string.format(L.TT_UNDERCUT,
        FormatMoney(stats.undercut) .. " |cff888888(" .. FormatMoney(stats.netUndercut) .. ")|r"),
        1, 0.9, 0.5)
    tooltip:AddLine(L.TT_ADVICE .. stats.advice, 1, 1, 1, true)
end

local function OnTooltipItemSet(tooltip)
    if not tooltip then return end
    -- GetItem() -> name, link, quality, ...; pcall сдвигает результаты на статус
    local ok, _name, link = pcall(tooltip.GetItem, tooltip)
    if not ok or type(link) ~= "string" then return end
    local itemID = tonumber(link:match("item:(%d+)"))
    if not itemID then return end
    pcall(AddLedgerLines, tooltip, itemID)
end

-- Ставим хук на тултип «слоями», чтобы не ловить ошибку HookScript
-- на клиентах, где нет скрипта OnTooltipSetItem.
local function InstallTooltipHook()
    -- 1) Современный клиент: TooltipDataProcessor
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall
        and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
        local ok = pcall(TooltipDataProcessor.AddTooltipPostCall,
            Enum.TooltipDataType.Item, function(tooltip)
                if tooltip ~= GameTooltip then return end
                OnTooltipItemSet(tooltip)
            end)
        if ok then return end
    end

    -- 2) Классический клиент: OnTooltipSetItem (только если скрипт реально есть)
    if SafeHookScript(GameTooltip, "OnTooltipSetItem", OnTooltipItemSet) then
        return
    end

    -- 3) Запасной путь: хуки на сеттеры предмета (работает на любом клиенте)
    if hooksecurefunc then
        local setters = {
            "SetItem", "SetHyperlink", "SetInventoryItem", "SetBagItem",
            "SetMerchantItem", "SetAuctionItem", "SetLootItem", "SetQuestItem",
            "SetQuestLogItem", "SetTradeSkillItem", "SetTradePlayerItem", "SetTradeTargetItem",
        }
        for i = 1, #setters do
            local name = setters[i]
            if type(GameTooltip[name]) == "function" then
                pcall(hooksecurefunc, GameTooltip, name, OnTooltipItemSet)
            end
        end
    end
end

InstallTooltipHook()

-- ============================================================================
-- Ползунок «хранить N дней»
-- ============================================================================
UI.daysSlider:SetScript("OnValueChanged", function(_self, value)
    local days = math.floor((value or 30) + 0.5)
    if days < 7 then days = 7 end
    if days > 60 then days = 60 end
    FL.db.maxDays = days
    if UI.sliderLabel then UI.sliderLabel:SetText(string.format(L.KEEP_FMT, days)) end
end)

-- ============================================================================
-- Тикер: обновление времени сессии и автопауза
-- ============================================================================
UI.ticker = CreateFrame("Frame")
UI.ticker.acc = 0
UI.ticker:SetScript("OnUpdate", function(self, dt)
    self.acc = self.acc + (dt or 0)
    if self.acc < 1 then return end
    self.acc = 0

    local now = GetTime()
    if session.lastActivity and session.lastActivity > now then
        session.lastActivity = now
    end

    if session.running and session.lastActivity and session.lastActivity > 0
        and (now - session.lastActivity) > DATA.AutoPauseSeconds then
        session.elapsed = GetSessionElapsed()
        session.running = false
        session.lastTick = 0
        print(L.SES_MSG_AUTO)
        if UI.mainFrame:IsShown() then FL.RefreshList() end
    end

    if selectedTab == "Session" and UI.mainFrame:IsShown() then
        UpdateSessionUI()
    end
end)

-- ============================================================================
-- Slash-команды
-- ============================================================================
SLASH_FARMLEDGER1 = "/fl"
SLASH_FARMLEDGER2 = "/farmledger"
SlashCmdList["FARMLEDGER"] = function(msg)
    msg = msg or ""
    local cmd, rest = string.match(msg, "^%s*(%S*)%s*(.-)%s*$")
    cmd = string.lower(cmd or "")
    rest = rest or ""

    if cmd == "" then
        FL.ToggleWindow()
    elseif cmd == "scan" then
        local mKey = GetActiveMarket()
        local c = SnapshotKnownItems(mKey, true)
        if UI.mainFrame:IsShown() then FL.RefreshList() end
        print(string.format(L.MSG_SCANNED, DATA.MarketLabels[mKey] or mKey, c))
    elseif cmd == "days" then
        local days = tonumber(rest)
        if days and days >= 7 and days <= 60 then
            FL.db.maxDays = math.floor(days + 0.5)
            UI.daysSlider:SetValue(FL.db.maxDays)
            UI.sliderLabel:SetText(string.format(L.KEEP_FMT, FL.db.maxDays))
            if UI.mainFrame:IsShown() then FL.RefreshList() end
            print(string.format(L.KEEP_FMT, FL.db.maxDays))
        else
            print(L.CMD_HELP)
        end
    elseif cmd == "minimap" then
        ToggleMinimapButton()
    elseif cmd == "tooltip" then
        local mode = string.lower(rest)
        if mode == "always" or mode == "shift" or mode == "off" then
            SetTooltipMode(mode)
        else
            print(L.CMD_HELP)
        end
    elseif cmd == "add" then
        if rest ~= "" then
            UI.addEdit:SetText(rest)
            SubmitAddItem()
        else
            ShowAddFrame()
        end
    else
        print(L.CMD_HELP)
    end
end

-- ============================================================================
-- Инициализация SavedVariables и события
-- ============================================================================
local function InitDB()
    if type(FarmLedgerDB) ~= "table" then FarmLedgerDB = {} end
    local db = FarmLedgerDB
    if type(db.markets) ~= "table" then db.markets = {} end
    for i = 1, #DATA.MarketOrder do
        local key = DATA.MarketOrder[i]
        if type(db.markets[key]) ~= "table" then db.markets[key] = {} end
    end
    if type(db.maxDays) ~= "number" or db.maxDays < 7 or db.maxDays > 60 then
        db.maxDays = 30
    end
    if type(db.theme) ~= "string" or not THEMES[db.theme] then db.theme = "gold" end
    if type(db.favorites) ~= "table" then db.favorites = {} end
    if type(db.minimap) ~= "table" then db.minimap = { hide = false } end
    if type(db.minimap.hide) ~= "boolean" then db.minimap.hide = false end
    if type(db.minimapAngle) ~= "number" then db.minimapAngle = 215 end
    if type(db.scale) ~= "number" then db.scale = 1.0 end
    db.scale = DATA.ScaleSteps[GetScaleIndex(db.scale)]
    if type(db.windowWidth) ~= "number" or db.windowWidth < DATA.WindowLimits.minWidth
        or db.windowWidth > DATA.WindowLimits.maxWidth then
        db.windowWidth = DATA.WindowLimits.defWidth
    end
    if type(db.windowHeight) ~= "number" or db.windowHeight < DATA.WindowLimits.minHeight
        or db.windowHeight > DATA.WindowLimits.maxHeight then
        db.windowHeight = DATA.WindowLimits.defHeight
    end
    if type(db.filter) ~= "string" or not DATA.FilterNames[db.filter] then db.filter = "all" end
    if type(db.sort) ~= "string" or not DATA.SortNames[db.sort] then db.sort = "name" end
    if type(db.tooltipMode) ~= "string" or not DATA.TooltipNames[db.tooltipMode] then
        db.tooltipMode = "always"
    end
    -- Миграция: раньше по умолчанию стоял режим «С Shift», из-за чего цены
    -- не видели без зажатого шифта. Один раз переводим настройку на «Всегда».
    if not db.tooltipMigratedToAlways then
        db.tooltipMode = "always"
        db.tooltipMigratedToAlways = true
    end
    FL.db = db
    UI.mainFrame:SetSize(db.windowWidth, db.windowHeight)
    ApplyWindowScale(db.scale)
    FL.UpdateWindowLayout()
    UI.daysSlider:SetValue(db.maxDays)
    UI.sliderLabel:SetText(string.format(L.KEEP_FMT, db.maxDays))
    UI.searchBox.ph:SetText(L.SEARCH_PH)
end

-- Мягкий скан: молча обновляет базу активного рынка (чат — только по запросу)
local function LocalScanKnownItems(showChat)
    local mKey = GetActiveMarket()
    local count = SnapshotKnownItems(mKey)
    if UI.mainFrame:IsShown() then FL.RefreshList() end
    if showChat and count and count > 0 then
        print(string.format(L.MSG_AUTO_SCAN, DATA.MarketLabels[mKey] or mKey, count))
    end
    return count
end

-- Авто-синк с Auctionator: после его скана аукциона обновляем историю рынка.
-- Именно так наполняется вкладка «Пиратская бухта» (нейтральный аукцион).
local auctionatorSyncRegistered = false
local function RegisterAuctionatorSync()
    if auctionatorSyncRegistered then return true end
    if not (Auctionator and Auctionator.API and Auctionator.API.v1
        and Auctionator.API.v1.RegisterForDBUpdate) then
        return false
    end
    local ok = pcall(Auctionator.API.v1.RegisterForDBUpdate, ADDON_NAME, function()
        LocalScanKnownItems(true)
    end)
    auctionatorSyncRegistered = ok and true or false
    return auctionatorSyncRegistered
end

-- Аукцион открыли: через пару секунд снимаем цены того рынка, где стоим
local pendingAHScan = false
local function QueueAuctionHouseScan()
    if pendingAHScan then return end
    pendingAHScan = true
    local function doScan()
        pendingAHScan = false
        if IsAuctionHouseOpen() then
            SnapshotKnownItems(GetActiveMarket())
            if UI.mainFrame:IsShown() then FL.RefreshList() end
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(2, doScan)
    else
        doScan()
    end
end

UI.eventFrame = CreateFrame("Frame")
UI.eventFrame:RegisterEvent("ADDON_LOADED")
UI.eventFrame:RegisterEvent("PLAYER_LOGIN")
UI.eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
UI.eventFrame:RegisterEvent("AUCTION_HOUSE_SHOW")
UI.eventFrame:RegisterEvent("BAG_UPDATE_DELAYED")
UI.eventFrame:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")
UI.eventFrame:RegisterEvent("LOOT_OPENED")
UI.eventFrame:RegisterEvent("CHAT_MSG_LOOT")

-- отложенное обновление списка: сумки обновляются пачками, не душим FPS
local pendingRefresh = false
local function QueueListRefresh()
    if pendingRefresh then return end
    pendingRefresh = true
    local function doRefresh()
        pendingRefresh = false
        if UI.mainFrame:IsShown() and selectedTab ~= "Session" then
            FL.RefreshList()
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.5, doRefresh)
    else
        doRefresh()
    end
end

UI.eventFrame:SetScript("OnEvent", function(_self, event, arg1, arg2, arg3)
    if event == "ADDON_LOADED" then
        if arg1 == ADDON_NAME then
            InitDB()
            CreateMinimapButton()
            FL.ApplyTheme()
            RegisterAuctionatorSync()
            print(L.MSG_LOADED)
        end
    elseif event == "PLAYER_LOGIN" then
        -- первый тихий скан: подтягиваем цены из уже накопленной базы Auctionator
        LocalScanKnownItems(false)
        if not RegisterAuctionatorSync() and C_Timer and C_Timer.After then
            C_Timer.After(10, function() RegisterAuctionatorSync() end)
        end
    elseif event == "AUCTION_HOUSE_SHOW" then
        QueueAuctionHouseScan()
    elseif event == "PLAYER_ENTERING_WORLD" then
        sessionSnapshot = nil
        FL.UpdateMinimapButton()
        if UI.mainFrame:IsShown() then FL.RefreshList() end
    elseif event == "BAG_UPDATE_DELAYED" then
        OnBagContentsChanged()
        if UI.mainFrame:IsShown() and selectedTab ~= "Session" then
            QueueListRefresh()
        end
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        if arg1 == "player" then
            OnSpellCastSucceeded(arg3)
        end
    elseif event == "LOOT_OPENED" then
        OnLootOpened(arg1, arg2)
    elseif event == "CHAT_MSG_LOOT" then
        OnLootChat(arg1, arg2)
    end
end)

-- ============================================================================
-- Публичные хелперы (для отладки и будущих расширений)
-- ============================================================================
FL.OpenWindow = function() if not UI.mainFrame:IsShown() then FL.ToggleWindow() end end
FL.CloseWindow = function() if UI.mainFrame:IsShown() then UI.mainFrame:Hide() end end
FL.Scan = function()
    local mKey = GetActiveMarket()
    local c = SnapshotKnownItems(mKey, true)
    print(string.format(L.MSG_SCANNED, DATA.MarketLabels[mKey] or mKey, c))
    return c
end
FL.GetItemStats = function(itemID, marketKey)
    return AnalyzeItem(itemID, marketKey or GetActiveMarket(), true)
end
FL.AddItem = function(itemID)
    if not itemID then return false end
    local marketKey = (selectedTab == "Session") and GetActiveMarket() or selectedTab
    if not FL.db.markets[marketKey] then marketKey = GetActiveMarket() end
    if not FL.db.markets[marketKey] then return false end
    if FL.db.markets[marketKey][itemID] then return false end
    local entry = EnsureItemEntry(marketKey, itemID)
    if not entry then return false end
    entry.manual = true
    entry.name = GetItemNameSafe(itemID)
    entry.addedAt = time()
    if UI.mainFrame:IsShown() then FL.RefreshList() end
    return true
end

