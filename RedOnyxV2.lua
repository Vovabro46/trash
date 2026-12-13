pcall(function()
    if getgenv and type(getgenv().RedOnyxUnload) == "function" then
        getgenv().RedOnyxUnload()
    end
end)

local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local Stats            = game:GetService("Stats")
local SoundService     = game:GetService("SoundService")
local GuiService       = game:GetService("GuiService")

local Player = Players.LocalPlayer

local Library = {
    Flags = {},
    Items = {},
    Registry = {},
    ActivePopup = nil,
    IsDraggingControl = false,
    _LastDragEndClock = 0,
    CurrentThemeName = "Obsidian Gold",
    ConfigFolder = "RedOnyx_ImGui_Configs",
    ConfigExt = ".json",
    _Connections = {},
    _Guis = {},
    _ThemeBindings = {},
    _ThemeListeners = {},
    _LayoutCallbacks = {},
    _ToggleRefreshers = {},
    _Unloaded = false,
    _MenuOpen = true,
    _WatermarkGui = nil,
    _KeybindGui = nil,
    _KeybindRows = {},
    _KeybindRegistry = {},
    _NotifyGui = nil,
    _NotifyHolder = nil,

    Device = {
        Type = "PC", -- "Phone" | "Tablet" | "PC"
        IsTouch = false,
        IsPortrait = false,
        Compact = false
    },

    Settings = {
        Animations   = true,
        Sounds       = true,
        SoundVolume  = 0.18,
        Watermark    = false,
        KeybindList  = false,
        ToggleKey    = Enum.KeyCode.RightShift,
        DeviceMode   = "Auto", -- "Auto" | "Phone" | "Tablet" | "PC"
        UIScale      = 1.0,
        EdgeSnapBtn  = true,
        ToggleStyle  = "Switch" -- "Switch" | "Checkbox"
    },

    Icons = {
    ["a-arrow-down"] = 92867583610071,
    ["a-arrow-up"] = 132318504999733,
    ["a-large-small"] = 111491496660216,
    ["accessibility"] = 114029945302017,
    ["activity"] = 94212016861936,
    ["air-vent"] = 81517226012329,
    ["airplay"] = 115020759309179,
    ["alarm-clock-check"] = 76437352099157,
    ["alarm-clock-minus"] = 77364179863205,
    ["alarm-clock-off"] = 97904885874823,
    ["alarm-clock-plus"] = 80468822979214,
    ["alarm-clock"] = 126259032907535,
    ["alarm-smoke"] = 96965448419685,
    ["album"] = 127358331163602,
    ["align-center-horizontal"] = 81570549209434,
    ["align-center-vertical"] = 118470463752466,
    ["align-end-horizontal"] = 139502909745427,
    ["align-end-vertical"] = 96528869059554,
    ["align-horizontal-distribute-center"] = 97220086126656,
    ["align-horizontal-distribute-end"] = 106128590702022,
    ["align-horizontal-distribute-start"] = 76074660002997,
    ["align-horizontal-justify-center"] = 75732302772427,
    ["align-horizontal-justify-end"] = 129167626402283,
    ["align-horizontal-justify-start"] = 130161830325281,
    ["align-horizontal-space-around"] = 91646106782950,
    ["align-horizontal-space-between"] = 103886093046990,
    ["align-start-horizontal"] = 125674804697729,
    ["align-start-vertical"] = 105020230154823,
    ["align-vertical-distribute-center"] = 93791183635525,
    ["align-vertical-distribute-end"] = 139354223511433,
    ["align-vertical-distribute-start"] = 74961997822126,
    ["align-vertical-justify-center"] = 134754696166569,
    ["align-vertical-justify-end"] = 92569381441969,
    ["align-vertical-justify-start"] = 99692844572718,
    ["align-vertical-space-around"] = 96206012459190,
    ["align-vertical-space-between"] = 124998077349706,
    ["ambulance"] = 78599995190651,
    ["ampersand"] = 75272915739209,
    ["ampersands"] = 126947193455996,
    ["amphora"] = 137370389604364,
    ["anchor"] = 92181172123618,
    ["angry"] = 74237056000103,
    ["annoyed"] = 80064369052011,
    ["antenna"] = 99628923540956,
    ["anvil"] = 100203029845919,
    ["aperture"] = 83396154449972,
    ["app-window-mac"] = 79587216113811,
    ["app-window"] = 93142176757189,
    ["apple"] = 104349242902442,
    ["archive-restore"] = 78956681942188,
    ["archive-x"] = 75830115088395,
    ["archive"] = 122180020814574,
    ["armchair"] = 105384358373973,
    ["arrow-big-down-dash"] = 137987229582002,
    ["arrow-big-down"] = 81081164158885,
    ["arrow-big-left-dash"] = 97827621354677,
    ["arrow-big-left"] = 85973092492641,
    ["arrow-big-right-dash"] = 117825834972403,
    ["arrow-big-right"] = 82960676755590,
    ["arrow-big-up-dash"] = 99260194327483,
    ["arrow-big-up"] = 93136954756149,
    ["arrow-down-0-1"] = 120961896217875,
    ["arrow-down-1-0"] = 93474255891850,
    ["arrow-down-a-z"] = 99554596207900,
    ["arrow-down-from-line"] = 132045845807798,
    ["arrow-down-left"] = 102899325237364,
    ["arrow-down-narrow-wide"] = 129105261655061,
    ["arrow-down-right"] = 123109928624974,
    ["arrow-down-to-dot"] = 101675355931221,
    ["arrow-down-to-line"] = 87050478931254,
    ["arrow-down-up"] = 85780258549577,
    ["arrow-down-wide-narrow"] = 88461733425991,
    ["arrow-down-z-a"] = 76115279362232,
    ["arrow-down"] = 98764963621439,
    ["arrow-left-from-line"] = 87857914437603,
    ["arrow-left-right"] = 131324733048447,
    ["arrow-left-to-line"] = 118645136026970,
    ["arrow-left"] = 102531941843733,
    ["arrow-right-from-line"] = 74073639809355,
    ["arrow-right-left"] = 77015754304300,
    ["arrow-right-to-line"] = 78632510329852,
    ["arrow-right"] = 113692007244654,
    ["arrow-up-0-1"] = 105257823943016,
    ["arrow-up-1-0"] = 134175521693798,
    ["arrow-up-a-z"] = 77763416595160,
    ["arrow-up-down"] = 81019887641527,
    ["arrow-up-from-dot"] = 124408496673275,
    ["arrow-up-from-line"] = 95777664626453,
    ["arrow-up-left"] = 123490598231261,
    ["arrow-up-narrow-wide"] = 73006024672636,
    ["arrow-up-right"] = 129280608535523,
    ["arrow-up-to-line"] = 108818207813537,
    ["arrow-up-wide-narrow"] = 87437426951568,
    ["arrow-up-z-a"] = 107546173611884,
    ["arrow-up"] = 89282378235317,
    ["arrows-up-from-line"] = 133710016938621,
    ["asterisk"] = 88552752106723,
    ["at-sign"] = 79059152889146,
    ["atom"] = 73167696981648,
    ["audio-lines"] = 70930641819242,
    ["audio-waveform"] = 86462036665209,
    ["award"] = 132740088158419,
    ["axe"] = 132405197863294,
    ["axis-3d"] = 122438676546804,
    ["baby"] = 93472926933440,
    ["backpack"] = 140420225386018,
    ["badge-alert"] = 101829200081951,
    ["badge-cent"] = 133345018873154,
    ["badge-check"] = 76078495178149,
    ["badge-dollar-sign"] = 127139803581141,
    ["badge-euro"] = 120016477674659,
    ["badge-indian-rupee"] = 75659682309981,
    ["badge-info"] = 131995373201472,
    ["badge-japanese-yen"] = 99081574588615,
    ["badge-minus"] = 140321561183881,
    ["badge-percent"] = 121359224294885,
    ["badge-plus"] = 100325578561866,
    ["badge-pound-sterling"] = 119688217279444,
    ["badge-question-mark"] = 121464963737502,
    ["badge-russian-ruble"] = 108839463659864,
    ["badge-swiss-franc"] = 91447608372740,
    ["badge-turkish-lira"] = 137839965873529,
    ["badge-x"] = 122931434733842,
    ["badge"] = 116620312917084,
    ["baggage-claim"] = 86922213051957,
    ["ban"] = 90767043015246,
    ["banana"] = 140713420056179,
    ["bandage"] = 129660129590770,
    ["banknote-arrow-down"] = 139366449345199,
    ["banknote-arrow-up"] = 133758343082529,
    ["banknote-x"] = 95348701438065,
    ["banknote"] = 104840231536668,
    ["barcode"] = 118473018143689,
    ["barrel"] = 130647115622774,
    ["baseline"] = 124677132511270,
    ["bath"] = 76031400297942,
    ["battery-charging"] = 80139357470047,
    ["battery-full"] = 70906718268972,
    ["battery-low"] = 139659256984314,
    ["battery-medium"] = 105934079398915,
    ["battery-plus"] = 91931341486966,
    ["battery-warning"] = 115230083817257,
    ["battery"] = 70765800346189,
    ["beaker"] = 80902539995520,
    ["bean-off"] = 98164436608714,
    ["bean"] = 89491967076869,
    ["bed-double"] = 73820193212911,
    ["bed-single"] = 113423940880634,
    ["bed"] = 97726529032925,
    ["beef"] = 105850162318915,
    ["beer-off"] = 120333134736361,
    ["beer"] = 116404978807744,
    ["bell-dot"] = 93161277118810,
    ["bell-electric"] = 100277767266983,
    ["bell-minus"] = 126334890449727,
    ["bell-off"] = 78560046118930,
    ["bell-plus"] = 77014333795836,
    ["bell-ring"] = 94612128913941,
    ["bell"] = 97392696311902,
    ["between-horizontal-end"] = 81602774794322,
    ["between-horizontal-start"] = 76112384929846,
    ["between-vertical-end"] = 72817612571631,
    ["between-vertical-start"] = 85278312190301,
    ["biceps-flexed"] = 82004462003936,
    ["bike"] = 102930322246035,
    ["binary"] = 91751953950088,
    ["binoculars"] = 101460003267896,
    ["biohazard"] = 95956532900432,
    ["bird"] = 132284145117371,
    ["birdhouse"] = 83999157401433,
    ["bitcoin"] = 95459240442938,
    ["blend"] = 111679612185257,
    ["blinds"] = 71164165283925,
    ["blocks"] = 72212693357737,
    ["bluetooth-connected"] = 96315134002985,
    ["bluetooth-off"] = 80600044218117,
    ["bluetooth-searching"] = 100673019606426,
    ["bluetooth"] = 90506573139443,
    ["bold"] = 116141470019166,
    ["bolt"] = 102881251417484,
    ["bomb"] = 139223800924636,
    ["bone"] = 111242153474115,
    ["book-a"] = 104067275658465,
    ["book-alert"] = 124159928044853,
    ["book-audio"] = 109208148317037,
    ["book-check"] = 115999656081696,
    ["book-copy"] = 108543407492005,
    ["book-dashed"] = 127430784795958,
    ["book-down"] = 101011730128222,
    ["book-headphones"] = 108670200799574,
    ["book-heart"] = 112788845135284,
    ["book-image"] = 80808285757226,
    ["book-key"] = 116024426170705,
    ["book-lock"] = 118765061220571,
    ["book-marked"] = 73211024251780,
    ["book-minus"] = 112724962046282,
    ["book-open-check"] = 130848362492667,
    ["book-open-text"] = 100629528672195,
    ["book-open"] = 129845326810392,
    ["book-plus"] = 140267785051233,
    ["book-text"] = 94011772484232,
    ["book-type"] = 97817304725443,
    ["book-up-2"] = 130161620853665,
    ["book-up"] = 98640174079190,
    ["book-user"] = 128489189240523,
    ["book-x"] = 118754548186537,
    ["book"] = 125383279695672,
    ["bookmark-check"] = 93940443347986,
    ["bookmark-minus"] = 96807096039910,
    ["bookmark-plus"] = 121469724491615,
    ["bookmark-x"] = 112272342584706,
    ["bookmark"] = 121093149326239,
    ["boom-box"] = 99901322535868,
    ["bot-message-square"] = 96145330292478,
    ["bot-off"] = 140417690560013,
    ["bot"] = 80451686744860,
    ["bottle-wine"] = 131675403196921,
    ["bow-arrow"] = 124089655150375,
    ["box"] = 101768155599700,
    ["boxes"] = 136372617578355,
    ["braces"] = 117761094704041,
    ["brackets"] = 74368995728099,
    ["brain-circuit"] = 70547962410202,
    ["brain-cog"] = 132039205501538,
    ["brain"] = 92424107303177,
    ["brick-wall-fire"] = 92980588705520,
    ["brick-wall-shield"] = 75954432775071,
    ["brick-wall"] = 112878522258821,
    ["briefcase-business"] = 129135125207283,
    ["briefcase-conveyor-belt"] = 108665725653714,
    ["briefcase-medical"] = 119917756334087,
    ["briefcase"] = 96754188164225,
    ["bring-to-front"] = 132975903553748,
    ["brush-cleaning"] = 71728977448805,
    ["brush"] = 127035535799640,
    ["bubbles"] = 106183424168227,
    ["bug-off"] = 88020025049245,
    ["bug-play"] = 80107955888092,
    ["bug"] = 83626408925438,
    ["building-2"] = 77873775611951,
    ["building"] = 110616258983082,
    ["bus-front"] = 89863432456045,
    ["bus"] = 133798469717463,
    ["cable-car"] = 128643682205596,
    ["cable"] = 128449944504901,
    ["cake-slice"] = 136769828413242,
    ["cake"] = 103131590503275,
    ["calculator"] = 74915716529646,
    ["calendar-1"] = 98458364171044,
    ["calendar-arrow-down"] = 108415736543437,
    ["calendar-arrow-up"] = 70574654109118,
    ["calendar-check-2"] = 120231170248276,
    ["calendar-check"] = 71551019465748,
    ["calendar-clock"] = 119132152594595,
    ["calendar-cog"] = 122402172360287,
    ["calendar-days"] = 99072017568595,
    ["calendar-fold"] = 117368871270394,
    ["calendar-heart"] = 88839008103676,
    ["calendar-minus-2"] = 98846170279891,
    ["calendar-minus"] = 137354318924383,
    ["calendar-off"] = 109726151749217,
    ["calendar-plus-2"] = 112264562093883,
    ["calendar-plus"] = 125266115249843,
    ["calendar-range"] = 103641849247576,
    ["calendar-search"] = 92010083223634,
    ["calendar-sync"] = 78082218499697,
    ["calendar-x-2"] = 107518051061147,
    ["calendar-x"] = 106703374806500,
    ["calendar"] = 114792700814035,
    ["camera-off"] = 81057636835256,
    ["camera"] = 79950339943067,
    ["candy-cane"] = 71689468772492,
    ["candy-off"] = 110232752314832,
    ["candy"] = 107812129154678,
    ["cannabis"] = 98792006538601,
    ["captions-off"] = 105223545364193,
    ["captions"] = 104960225031445,
    ["car-front"] = 87380942739063,
    ["car-taxi-front"] = 122455403384057,
    ["car"] = 121065933462582,
    ["caravan"] = 120070979471783,
    ["card-sim"] = 134490550095771,
    ["carrot"] = 119118221444304,
    ["case-lower"] = 129303130603241,
    ["case-sensitive"] = 125410273293056,
    ["case-upper"] = 111633433531325,
    ["cassette-tape"] = 137065788934157,
    ["cast"] = 98202245922071,
    ["castle"] = 119275077187784,
    ["cat"] = 124252153404931,
    ["cctv"] = 99979894766624,
    ["chart-area"] = 123446436762366,
    ["chart-bar-big"] = 72336824986044,
    ["chart-bar-decreasing"] = 107217459044963,
    ["chart-bar-increasing"] = 88268905998571,
    ["chart-bar-stacked"] = 98478751113024,
    ["chart-bar"] = 105389816384108,
    ["chart-candlestick"] = 125676898615697,
    ["chart-column-big"] = 98598733210787,
    ["chart-column-decreasing"] = 73586137373563,
    ["chart-column-increasing"] = 120421615068601,
    ["chart-column-stacked"] = 86031449675105,
    ["chart-column"] = 97915995538580,
    ["chart-gantt"] = 88811660555940,
    ["chart-line"] = 101833156055618,
    ["chart-network"] = 104027882693561,
    ["chart-no-axes-column-decreasing"] = 123371717192542,
    ["chart-no-axes-column-increasing"] = 140383830943049,
    ["chart-no-axes-column"] = 94078751170351,
    ["chart-no-axes-combined"] = 121424233161912,
    ["chart-no-axes-gantt"] = 131936541106368,
    ["chart-pie"] = 113412261630136,
    ["chart-scatter"] = 108217585014571,
    ["chart-spline"] = 90307460742494,
    ["check-check"] = 95183312173858,
    ["check-line"] = 115122343485290,
    ["check"] = 93898873302694,
    ["chef-hat"] = 121744015002573,
    ["cherry"] = 139519182403183,
    ["chess-bishop"] = 121701705580238,
    ["chess-king"] = 90885687223462,
    ["chess-knight"] = 96467707042169,
    ["chess-pawn"] = 111318574652751,
    ["chess-queen"] = 98304702099749,
    ["chess-rook"] = 76223925830262,
    ["chevron-down"] = 134243273101015,
    ["chevron-first"] = 105243363790238,
    ["chevron-last"] = 89268452603731,
    ["chevron-left"] = 73780377692148,
    ["chevron-right"] = 92473583511724,
    ["chevron-up"] = 122444883127455,
    ["chevrons-down-up"] = 139404716013205,
    ["chevrons-down"] = 100524612205956,
    ["chevrons-left-right-ellipsis"] = 125035817741526,
    ["chevrons-left-right"] = 87910685945204,
    ["chevrons-left"] = 82617201744347,
    ["chevrons-right-left"] = 87149546686569,
    ["chevrons-right"] = 139121276490483,
    ["chevrons-up-down"] = 131833120209646,
    ["chevrons-up"] = 100463452364672,
    ["chromium"] = 128165143739006,
    ["church"] = 113714744350666,
    ["cigarette-off"] = 77797883078452,
    ["circle-alert"] = 83898160590116,
    ["circle-arrow-down"] = 95901860261344,
    ["circle-arrow-left"] = 102148876968988,
    ["circle-arrow-out-down-left"] = 140598097856694,
    ["circle-arrow-out-down-right"] = 119952801379305,
    ["circle-arrow-out-up-left"] = 132858212688303,
    ["circle-arrow-out-up-right"] = 81783743753173,
    ["circle-arrow-right"] = 70786767999559,
    ["circle-arrow-up"] = 84395128546494,
    ["circle-check-big"] = 93202927221730,
    ["circle-check"] = 85262178816537,
    ["circle-chevron-down"] = 137069490345718,
    ["circle-chevron-left"] = 130250009740827,
    ["circle-chevron-right"] = 125943696958495,
    ["circle-chevron-up"] = 111223574026321,
    ["circle-dashed"] = 126799443883746,
    ["circle-divide"] = 106398997754208,
    ["circle-dollar-sign"] = 91106238890387,
    ["circle-dot-dashed"] = 111451232827180,
    ["circle-dot"] = 82947033619201,
    ["circle-ellipsis"] = 91687150884779,
    ["circle-equal"] = 95133963751438,
    ["circle-fading-arrow-up"] = 104648212910336,
    ["circle-fading-plus"] = 91847890443490,
    ["circle-gauge"] = 108157549473765,
    ["circle-minus"] = 133556159576809,
    ["circle-off"] = 97923456918886,
    ["circle-parking-off"] = 128369410981252,
    ["circle-parking"] = 124034962915196,
    ["circle-pause"] = 139337739700879,
    ["circle-percent"] = 133311912860256,
    ["circle-play"] = 120408917249739,
    ["circle-plus"] = 113157136350384,
    ["circle-pound-sterling"] = 105476153083828,
    ["circle-power"] = 140676030155098,
    ["circle-question-mark"] = 97516698664325,
    ["circle-slash-2"] = 136766902186549,
    ["circle-slash"] = 125206439913049,
    ["circle-small"] = 73685402843600,
    ["circle-star"] = 120318414957104,
    ["circle-stop"] = 87400503942659,
    ["circle-user-round"] = 95489465399880,
    ["circle-user"] = 136220511671311,
    ["circle-x"] = 76821953846248,
    ["circle"] = 130359823580534,
    ["circuit-board"] = 107695264369312,
    ["citrus"] = 139018222976433,
    ["clapperboard"] = 132660667070200,
    ["clipboard-check"] = 92649798577170,
    ["clipboard-clock"] = 123957515687745,
    ["clipboard-copy"] = 125851897718493,
    ["clipboard-list"] = 96460215958908,
    ["clipboard-minus"] = 107968008485671,
    ["clipboard-paste"] = 74382068849983,
    ["clipboard-pen-line"] = 77711589791615,
    ["clipboard-pen"] = 75290966822953,
    ["clipboard-plus"] = 134285318675662,
    ["clipboard-type"] = 89949374318028,
    ["clipboard-x"] = 102222456890103,
    ["clipboard"] = 89601995828423,
    ["clock-1"] = 129363225422045,
    ["clock-10"] = 104332695855541,
    ["clock-11"] = 119023205186105,
    ["clock-12"] = 117789618723068,
    ["clock-2"] = 134710777209413,
    ["clock-3"] = 136385631189327,
    ["clock-4"] = 121808839832144,
    ["clock-5"] = 85082019959457,
    ["clock-6"] = 71009733505593,
    ["clock-7"] = 103111188546225,
    ["clock-8"] = 110059272125337,
    ["clock-9"] = 77610027126437,
    ["clock-alert"] = 97157344465162,
    ["clock-arrow-down"] = 92349314416042,
    ["clock-arrow-up"] = 111484286332629,
    ["clock-check"] = 85231630218857,
    ["clock-fading"] = 93205297285245,
    ["clock-plus"] = 93367709263150,
    ["clock"] = 121808839832144,
    ["closed-caption"] = 99832644030788,
    ["cloud-alert"] = 91967273658626,
    ["cloud-check"] = 97318598202432,
    ["cloud-cog"] = 96497764065749,
    ["cloud-download"] = 121435581993566,
    ["cloud-drizzle"] = 139525315752605,
    ["cloud-fog"] = 76650233148776,
    ["cloud-hail"] = 72320462748242,
    ["cloud-lightning"] = 133517088924849,
    ["cloud-moon-rain"] = 127667837827018,
    ["cloud-moon"] = 71938114737914,
    ["cloud-off"] = 131907154501444,
    ["cloud-rain-wind"] = 107414583736721,
    ["cloud-rain"] = 105547081967408,
    ["cloud-snow"] = 72307126270226,
    ["cloud-sun-rain"] = 99041604425705,
    ["cloud-sun"] = 86114208148727,
    ["cloud-upload"] = 93307473217005,
    ["cloud"] = 121226497050352,
    ["cloudy"] = 105360479023346,
    ["clover"] = 74925550436750,
    ["club"] = 108490365816628,
    ["code-xml"] = 130150477351734,
    ["code"] = 107380207681249,
    ["codepen"] = 135643965971885,
    ["codesandbox"] = 106911852964823,
    ["coffee"] = 106864403231093,
    ["cog"] = 116544501716299,
    ["coins"] = 116510979641930,
    ["columns-2"] = 113004100221850,
    ["columns-3-cog"] = 121589691981064,
    ["columns-3"] = 115223357399375,
    ["columns-4"] = 130807991968419,
    ["combine"] = 79908476334048,
    ["command"] = 93648221906330,
    ["compass"] = 115123411028382,
    ["component"] = 110027788875080,
    ["computer"] = 77480056459407,
    ["concierge-bell"] = 140384259310436,
    ["cone"] = 97759550688437,
    ["construction"] = 106539489968173,
    ["contact-round"] = 71907624112229,
    ["contact"] = 75868297719012,
    ["container"] = 91507237573499,
    ["contrast"] = 112796643981497,
    ["cookie"] = 73159504540002,
    ["cooking-pot"] = 94959783129799,
    ["copy-check"] = 91177247988892,
    ["copy-minus"] = 109524509933035,
    ["copy-plus"] = 113618379616952,
    ["copy-slash"] = 93805787810390,
    ["copy-x"] = 106557557978061,
    ["copy"] = 78979572434545,
    ["copyleft"] = 78559055698593,
    ["copyright"] = 129433635747111,
    ["corner-down-left"] = 90473561177832,
    ["corner-down-right"] = 86512767702085,
    ["corner-left-down"] = 139876989150630,
    ["corner-left-up"] = 126228268096099,
    ["corner-right-down"] = 89237035551302,
    ["corner-right-up"] = 112851237026705,
    ["corner-up-left"] = 84669279763024,
    ["corner-up-right"] = 115099889693145,
    ["cpu"] = 77549309870247,
    ["creative-commons"] = 90408210735312,
    ["credit-card"] = 99163352872346,
    ["croissant"] = 130710485559420,
    ["crop"] = 116344601101413,
    ["cross"] = 101833377863588,
    ["crosshair"] = 134242818164054,
    ["crown"] = 127843403295538,
    ["cuboid"] = 75618807946111,
    ["cup-soda"] = 121098640829562,
    ["currency"] = 90551250119972,
    ["cylinder"] = 90569677179169,
    ["dam"] = 76874486231393,
    ["database-backup"] = 103403210984699,
    ["database-zap"] = 131199921258418,
    ["database"] = 126791525623846,
    ["decimals-arrow-left"] = 120198500638749,
    ["decimals-arrow-right"] = 118263047146797,
    ["delete"] = 126279426372342,
    ["dessert"] = 71508133278830,
    ["diameter"] = 97429051503783,
    ["diamond-minus"] = 128989071438290,
    ["diamond-percent"] = 107717860105959,
    ["diamond-plus"] = 134701163723675,
    ["diamond"] = 105846996304890,
    ["dice-1"] = 112650149591038,
    ["dice-2"] = 112278274566793,
    ["dice-3"] = 118526270626312,
    ["dice-4"] = 113365650364004,
    ["dice-5"] = 72768312430593,
    ["dice-6"] = 85376239182543,
    ["dices"] = 81268120302865,
    ["diff"] = 135052708609715,
    ["disc-2"] = 91419420404185,
    ["disc-3"] = 135470554736048,
    ["disc-album"] = 74693460404344,
    ["disc"] = 101908120120777,
    ["divide"] = 136678191878278,
    ["dna-off"] = 89612426361540,
    ["dna"] = 74007982981741,
    ["dock"] = 121997427160252,
    ["dog"] = 71920105558570,
    ["dollar-sign"] = 127320961224019,
    ["donut"] = 72204922742657,
    ["door-closed-locked"] = 74027613267551,
    ["door-closed"] = 136249099949073,
    ["door-open"] = 91306356501736,
    ["dot"] = 137321056643916,
    ["download"] = 134814648082393,
    ["drafting-compass"] = 99701976182841,
    ["drama"] = 110297795801577,
    ["dribbble"] = 80231809663849,
    ["drill"] = 108644821412796,
    ["drone"] = 117299095794783,
    ["droplet-off"] = 119365002225172,
    ["droplet"] = 100597455015098,
    ["droplets"] = 140111846025180,
    ["drum"] = 136979060344890,
    ["drumstick"] = 104662462521709,
    ["dumbbell"] = 80277236776212,
    ["ear-off"] = 87421916192807,
    ["ear"] = 121894949934209,
    ["earth-lock"] = 88814147073745,
    ["earth"] = 76231597751076,
    ["eclipse"] = 114829622118222,
    ["egg-fried"] = 90622538210545,
    ["egg-off"] = 92288321309285,
    ["egg"] = 117851493400222,
    ["ellipsis-vertical"] = 117978708573781,
    ["ellipsis"] = 140019550645825,
    ["equal-approximately"] = 105382689698323,
    ["equal-not"] = 76864449458032,
    ["equal"] = 123467780715624,
    ["eraser"] = 133957773112410,
    ["ethernet-port"] = 75391715149314,
    ["euro"] = 72229646524456,
    ["ev-charger"] = 97906158859623,
    ["expand"] = 137492887754537,
    ["external-link"] = 129331830773832,
    ["eye-closed"] = 111063268625789,
    ["eye-off"] = 135928786788378,
    ["eye"] = 100033680381365,
    ["facebook"] = 72098528632192,
    ["factory"] = 102170024318039,
    ["fan"] = 78391400440696,
    ["fast-forward"] = 121615540167909,
    ["feather"] = 91872927606406,
    ["fence"] = 123451565578029,
    ["ferris-wheel"] = 79729205796176,
    ["figma"] = 134182122852301,
    ["file-archive"] = 77018106869967,
    ["file-axis-3d"] = 133912328009885,
    ["file-badge"] = 74564895394477,
    ["file-box"] = 119264004071690,
    ["file-braces-corner"] = 77253337986109,
    ["file-braces"] = 95314128621234,
    ["file-chart-column-increasing"] = 134449481172067,
    ["file-chart-column"] = 82048481252560,
    ["file-chart-line"] = 71954360551345,
    ["file-chart-pie"] = 81072193564497,
    ["file-check-corner"] = 76295552859171,
    ["file-check"] = 82604001452455,
    ["file-clock"] = 102325208830990,
    ["file-code-corner"] = 78293841184371,
    ["file-code"] = 130978036895504,
    ["file-cog"] = 101385347151368,
    ["file-diff"] = 96147216772241,
    ["file-digit"] = 89220220354580,
    ["file-down"] = 120650154178290,
    ["file-exclamation-point"] = 102821865889635,
    ["file-headphone"] = 100533735901986,
    ["file-heart"] = 132214916401696,
    ["file-image"] = 123334057511782,
    ["file-input"] = 124728604166044,
    ["file-key"] = 118790255921100,
    ["file-lock"] = 72170228691242,
    ["file-minus-corner"] = 119263271735124,
    ["file-minus"] = 111014798459222,
    ["file-music"] = 134948051536671,
    ["file-output"] = 92146832572911,
    ["file-pen-line"] = 104622936345006,
    ["file-pen"] = 79556179730240,
    ["file-play"] = 89006821567838,
    ["file-plus-corner"] = 76544604043974,
    ["file-plus"] = 78881710800060,
    ["file-question-mark"] = 127617422859576,
    ["file-scan"] = 129480105228213,
    ["file-search-corner"] = 90974165234008,
    ["file-search"] = 97780235974933,
    ["file-signal"] = 122070252538165,
    ["file-sliders"] = 85787771732439,
    ["file-spreadsheet"] = 134501869359270,
    ["file-stack"] = 138929929862605,
    ["file-symlink"] = 91865722036510,
    ["file-terminal"] = 116757454755476,
    ["file-text"] = 90496405707281,
    ["file-type-corner"] = 124902230275209,
    ["file-type"] = 115272552799361,
    ["file-up"] = 131173039312748,
    ["file-user"] = 99552018455009,
    ["file-video-camera"] = 81719056173960,
    ["file-volume"] = 111264764438958,
    ["file-x-corner"] = 87554136773609,
    ["file-x"] = 107333775515154,
    ["file"] = 74748492079329,
    ["files"] = 102806336233202,
    ["film"] = 120978945609706,
    ["fingerprint"] = 112173305232811,
    ["fire-extinguisher"] = 111643493006960,
    ["fish-off"] = 89756724887508,
    ["fish-symbol"] = 118475177681618,
    ["fish"] = 124360663785796,
    ["flag-off"] = 112944528856799,
    ["flag-triangle-left"] = 88045221285272,
    ["flag-triangle-right"] = 108292480304566,
    ["flag"] = 78183383236196,
    ["flame-kindling"] = 139728976917928,
    ["flame"] = 98218034436456,
    ["flashlight-off"] = 79780362871740,
    ["flashlight"] = 100286985600444,
    ["flask-conical-off"] = 112597970025298,
    ["flask-conical"] = 128406680901165,
    ["flask-round"] = 127508287324940,
    ["flip-horizontal-2"] = 103726993598186,
    ["flip-horizontal"] = 122937530107837,
    ["flip-vertical-2"] = 103836358956328,
    ["flip-vertical"] = 108003917346888,
    ["flower-2"] = 72934574245145,
    ["flower"] = 86129438272762,
    ["focus"] = 87493973153317,
    ["fold-horizontal"] = 92835712442240,
    ["fold-vertical"] = 108873727253656,
    ["folder-archive"] = 97312009460206,
    ["folder-check"] = 128492920904557,
    ["folder-clock"] = 111964836738545,
    ["folder-closed"] = 118286209350843,
    ["folder-code"] = 70624096349370,
    ["folder-cog"] = 85299519462846,
    ["folder-dot"] = 138687772725278,
    ["folder-down"] = 118044108459225,
    ["folder-git-2"] = 101394054141166,
    ["folder-git"] = 121885778095158,
    ["folder-heart"] = 79104747211105,
    ["folder-input"] = 90699920697871,
    ["folder-kanban"] = 78313285104072,
    ["folder-key"] = 85270407596791,
    ["folder-lock"] = 119201572260567,
    ["folder-minus"] = 85648718999010,
    ["folder-open-dot"] = 74741494767354,
    ["folder-open"] = 76018996254888,
    ["folder-output"] = 101532447937612,
    ["folder-pen"] = 112770491173911,
    ["folder-plus"] = 91865663406119,
    ["folder-root"] = 103333751154693,
    ["folder-search-2"] = 71276453442655,
    ["folder-search"] = 110568075123861,
    ["folder-symlink"] = 127485747227189,
    ["folder-sync"] = 91544602659796,
    ["folder-tree"] = 85577554337861,
    ["folder-up"] = 72008269765857,
    ["folder-x"] = 91699618247635,
    ["folder"] = 80846616596607,
    ["folders"] = 110351216219061,
    ["footprints"] = 139192589041315,
    ["forklift"] = 72030930983101,
    ["forward"] = 97545944739523,
    ["frame"] = 109080612832751,
    ["framer"] = 108384807262391,
    ["frown"] = 124407301067982,
    ["fuel"] = 106447647274511,
    ["fullscreen"] = 77793665526178,
    ["funnel-plus"] = 100780233821928,
    ["funnel-x"] = 70984385812555,
    ["funnel"] = 108829540827529,
    ["gallery-horizontal-end"] = 74672430161161,
    ["gallery-horizontal"] = 80004001442122,
    ["gallery-thumbnails"] = 136219289862706,
    ["gallery-vertical-end"] = 106461402088317,
    ["gallery-vertical"] = 119299431466725,
    ["gamepad-2"] = 92483947987410,
    ["gamepad-directional"] = 84342305212226,
    ["gamepad"] = 121607283959010,
    ["gauge"] = 110273524101447,
    ["gavel"] = 78952298198456,
    ["gem"] = 112904952151156,
    ["georgian-lari"] = 98084432591687,
    ["ghost"] = 113822048130017,
    ["gift"] = 109855212076373,
    ["git-branch-minus"] = 97385010649411,
    ["git-branch-plus"] = 125944221134316,
    ["git-branch"] = 90490195516649,
    ["git-commit-horizontal"] = 133646041800147,
    ["git-commit-vertical"] = 122098032990350,
    ["git-compare-arrows"] = 84874426520216,
    ["git-compare"] = 91945124438792,
    ["git-fork"] = 89954992404765,
    ["git-graph"] = 86166832019304,
    ["git-merge"] = 131833355158059,
    ["git-pull-request-arrow"] = 94507974577439,
    ["git-pull-request-closed"] = 78070600389091,
    ["git-pull-request-create-arrow"] = 127422677061091,
    ["git-pull-request-create"] = 105929577383926,
    ["git-pull-request-draft"] = 76173459869943,
    ["git-pull-request"] = 138463010991471,
    ["github"] = 120349554354380,
    ["gitlab"] = 114054627192933,
    ["glass-water"] = 115526102400988,
    ["glasses"] = 87936407455373,
    ["globe-lock"] = 134065526704402,
    ["globe"] = 114238209622913,
    ["goal"] = 120517954878160,
    ["gpu"] = 95577823614219,
    ["graduation-cap"] = 93771896340220,
    ["grape"] = 134760640415561,
    ["grid-2x2-check"] = 138468840220821,
    ["grid-2x2-plus"] = 91811610580247,
    ["grid-2x2-x"] = 72407303981388,
    ["grid-2x2"] = 99050491897640,
    ["grid-3x2"] = 95528684210010,
    ["grid-3x3"] = 70419024781206,
    ["grip-horizontal"] = 136255899715930,
    ["grip-vertical"] = 137183678565296,
    ["grip"] = 109058783556768,
    ["group"] = 107643418926671,
    ["guitar"] = 75915531867926,
    ["ham"] = 74465607934635,
    ["hamburger"] = 93086916815495,
    ["hammer"] = 83545120140895,
    ["hand-coins"] = 126990543175462,
    ["hand-fist"] = 83341608917591,
    ["hand-grab"] = 88867162163985,
    ["hand-heart"] = 117507367668412,
    ["hand-helping"] = 89897738419446,
    ["hand-metal"] = 113619498548713,
    ["hand-platter"] = 88594727743168,
    ["hand"] = 130703864968637,
    ["handbag"] = 135675846264061,
    ["handshake"] = 78442115255814,
    ["hard-drive-download"] = 73913801230614,
    ["hard-drive-upload"] = 85762133615118,
    ["hard-drive"] = 88183305858463,
    ["hard-hat"] = 128050846767382,
    ["hash"] = 82890331678520,
    ["hat-glasses"] = 101165538224815,
    ["haze"] = 108857561768901,
    ["hdmi-port"] = 103693661037020,
    ["heading-1"] = 118129315662110,
    ["heading-2"] = 110209069670094,
    ["heading-3"] = 90267885237062,
    ["heading-4"] = 129625620307602,
    ["heading-5"] = 120386663181267,
    ["heading-6"] = 90959079775093,
    ["heading"] = 129254312067735,
    ["headphone-off"] = 85038251615641,
    ["headphones"] = 118833729589183,
    ["headset"] = 129269236787694,
    ["heart-crack"] = 110987638564119,
    ["heart-handshake"] = 111483078692002,
    ["heart-minus"] = 96827380163326,
    ["heart-off"] = 89748414415617,
    ["heart-plus"] = 94877796283249,
    ["heart-pulse"] = 129352925579546,
    ["heart"] = 116559368303288,
    ["heater"] = 140478466880916,
    ["helicopter"] = 111557171735930,
    ["hexagon"] = 127592089339199,
    ["highlighter"] = 77411555641113,
    ["history"] = 123980022019922,
    ["hop-off"] = 103386036934034,
    ["hop"] = 82778923997672,
    ["hospital"] = 105868763850707,
    ["hotel"] = 132283390859718,
    ["hourglass"] = 86160434939203,
    ["house-heart"] = 136054771868597,
    ["house-plug"] = 71438263712075,
    ["house-plus"] = 118495165208309,
    ["house-wifi"] = 126495519725698,
    ["house"] = 98755624629571,
    ["ice-cream-bowl"] = 124867218454386,
    ["ice-cream-cone"] = 90751397288639,
    ["id-card-lanyard"] = 90761480469224,
    ["id-card"] = 75354294622640,
    ["image-down"] = 78972295741235,
    ["image-minus"] = 101066016918565,
    ["image-off"] = 81934811700938,
    ["image-play"] = 129501806784210,
    ["image-plus"] = 70391970623917,
    ["image-up"] = 126610009605241,
    ["image-upscale"] = 106963545024679,
    ["images"] = 79350649395557,
    ["import"] = 116545008906029,
    ["inbox"] = 112591360302868,
    ["indian-rupee"] = 113038778381805,
    ["infinity"] = 98083086936965,
    ["info"] = 124560466474914,
    ["inspection-panel"] = 70905313146088,
    ["instagram"] = 119864798614855,
    ["italic"] = 96220378864282,
    ["iteration-ccw"] = 140221832794083,
    ["iteration-cw"] = 95534489554662,
    ["japanese-yen"] = 106362863465813,
    ["joystick"] = 99416790224739,
    ["kanban"] = 125934100055431,
    ["kayak"] = 136107544609389,
    ["key-round"] = 83619031955390,
    ["key-square"] = 94621420033649,
    ["key"] = 96510194465420,
    ["keyboard-music"] = 121058541758636,
    ["keyboard-off"] = 92466375369772,
    ["keyboard"] = 121474456068237,
    ["lamp-ceiling"] = 80032758469141,
    ["lamp-desk"] = 85290686983238,
    ["lamp-floor"] = 104585881375892,
    ["lamp-wall-down"] = 91271394132073,
    ["lamp-wall-up"] = 132141464337445,
    ["lamp"] = 110730830653382,
    ["land-plot"] = 96449039620294,
    ["landmark"] = 76885079756393,
    ["languages"] = 90816903776498,
    ["laptop-minimal-check"] = 114352019833865,
    ["laptop-minimal"] = 136705765566068,
    ["laptop"] = 111387063244975,
    ["lasso-select"] = 105609719912753,
    ["lasso"] = 121072936884007,
    ["laugh"] = 104491311361166,
    ["layers-2"] = 70536710516357,
    ["layers"] = 81973586053257,
    ["layout-dashboard"] = 139929981863901,
    ["layout-grid"] = 81344910161871,
    ["layout-list"] = 87462136296578,
    ["layout-panel-left"] = 125092469751491,
    ["layout-panel-top"] = 91943941515944,
    ["layout-template"] = 115564446417985,
    ["leaf"] = 119951075637174,
    ["leafy-green"] = 105146290493154,
    ["lectern"] = 106166425183862,
    ["library-big"] = 106794530191412,
    ["library"] = 114334671982047,
    ["life-buoy"] = 81168450671956,
    ["ligature"] = 111397873269411,
    ["lightbulb-off"] = 83795722296178,
    ["lightbulb"] = 103871245626488,
    ["line-squiggle"] = 109555164424447,
    ["link-2-off"] = 76885956296867,
    ["link-2"] = 86072351557466,
    ["link"] = 131607023382430,
    ["linkedin"] = 132842789255788,
    ["list-check"] = 72374358471156,
    ["list-checks"] = 99809353635593,
    ["list-chevrons-down-up"] = 137409641500711,
    ["list-chevrons-up-down"] = 81825351389084,
    ["list-collapse"] = 124505247702401,
    ["list-end"] = 77650610048119,
    ["list-filter-plus"] = 96385120752336,
    ["list-filter"] = 103321376129527,
    ["list-indent-decrease"] = 137879979228193,
    ["list-indent-increase"] = 79051053161201,
    ["list-minus"] = 138507965142671,
    ["list-music"] = 126380635781840,
    ["list-ordered"] = 83212528113913,
    ["list-plus"] = 112384738137814,
    ["list-restart"] = 91703153577421,
    ["list-start"] = 84828348299727,
    ["list-todo"] = 132980603752108,
    ["list-tree"] = 97685396239010,
    ["list-video"] = 93648525452489,
    ["list-x"] = 113025303988861,
    ["list"] = 113179976918783,
    ["loader-circle"] = 116535712789945,
    ["loader-pinwheel"] = 108513357940900,
    ["loader"] = 78408734580845,
    ["locate-fixed"] = 137367361548433,
    ["locate-off"] = 73729216338137,
    ["locate"] = 84467676590391,
    ["lock-keyhole-open"] = 110863509313073,
    ["lock-keyhole"] = 78672912777756,
    ["lock-open"] = 93597915325122,
    ["lock"] = 134724289526879,
    ["log-in"] = 103768533135201,
    ["log-out"] = 84895399304975,
    ["logs"] = 89772091251787,
    ["lollipop"] = 84681611583044,
    ["luggage"] = 76619236486400,
    ["magnet"] = 135162361226972,
    ["mail-check"] = 86921536259917,
    ["mail-minus"] = 81989813236553,
    ["mail-open"] = 122785416858638,
    ["mail-plus"] = 104886401588341,
    ["mail-question-mark"] = 126540170949819,
    ["mail-search"] = 135616173775287,
    ["mail-warning"] = 81495303676089,
    ["mail-x"] = 74607841705644,
    ["mail"] = 103945161245599,
    ["mailbox"] = 82765503320335,
    ["mails"] = 90673453450080,
    ["map-minus"] = 129525760577747,
    ["map-pin-check-inside"] = 107130529843809,
    ["map-pin-check"] = 118110914690154,
    ["map-pin-house"] = 80546885029816,
    ["map-pin-minus-inside"] = 79005529692964,
    ["map-pin-minus"] = 74518762643623,
    ["map-pin-off"] = 82474689391020,
    ["map-pin-pen"] = 113515395277504,
    ["map-pin-plus-inside"] = 134639656514430,
    ["map-pin-plus"] = 91875228967029,
    ["map-pin-x-inside"] = 126235934252379,
    ["map-pin-x"] = 101085273547316,
    ["map-pin"] = 84279202219901,
    ["map-pinned"] = 103963788475034,
    ["map-plus"] = 129388826743495,
    ["map"] = 95107167260947,
    ["mars-stroke"] = 131973193186828,
    ["mars"] = 111287112372511,
    ["martini"] = 82977695401058,
    ["maximize-2"] = 73085922906397,
    ["maximize"] = 76045941763188,
    ["medal"] = 79016002264450,
    ["megaphone-off"] = 124280774193935,
    ["megaphone"] = 118759541854879,
    ["meh"] = 132197867028557,
    ["memory-stick"] = 93212591343119,
    ["menu"] = 77021539815611,
    ["merge"] = 126201866476775,
    ["message-circle-code"] = 112865244991651,
    ["message-circle-dashed"] = 81525157881897,
    ["message-circle-heart"] = 101990756073677,
    ["message-circle-more"] = 92856823884663,
    ["message-circle-off"] = 134955643890328,
    ["message-circle-plus"] = 106562979649273,
    ["message-circle-question-mark"] = 107700302759934,
    ["message-circle-reply"] = 137071749508334,
    ["message-circle-warning"] = 119020096067894,
    ["message-circle-x"] = 126843387725536,
    ["message-circle"] = 127255077587058,
    ["message-square-code"] = 110968863152123,
    ["message-square-dashed"] = 107653455516238,
    ["message-square-diff"] = 75472190472625,
    ["message-square-dot"] = 127806382463916,
    ["message-square-heart"] = 75612811742074,
    ["message-square-lock"] = 81268215619563,
    ["message-square-more"] = 120139782405970,
    ["message-square-off"] = 99961019005789,
    ["message-square-plus"] = 76934450256199,
    ["message-square-quote"] = 116670768629340,
    ["message-square-reply"] = 130985622754637,
    ["message-square-share"] = 131017005324026,
    ["message-square-text"] = 94899503194205,
    ["message-square-warning"] = 138432903962261,
    ["message-square-x"] = 137285463279462,
    ["message-square"] = 83881670383280,
    ["messages-square"] = 97532166733358,
    ["mic-off"] = 82123034444822,
    ["mic-vocal"] = 99082286164362,
    ["mic"] = 89640799126523,
    ["microchip"] = 73937907669903,
    ["microscope"] = 116875530102782,
    ["microwave"] = 108411735353008,
    ["milestone"] = 101618292325920,
    ["milk-off"] = 72388480962742,
    ["milk"] = 96221903896918,
    ["minimize-2"] = 116269596042539,
    ["minimize"] = 121304296213645,
    ["minus"] = 118026365011536,
    ["monitor-check"] = 86651948439229,
    ["monitor-cloud"] = 85931096038318,
    ["monitor-cog"] = 94345128715799,
    ["monitor-dot"] = 130394010063680,
    ["monitor-down"] = 97466933743423,
    ["monitor-off"] = 74395526657953,
    ["monitor-pause"] = 76002184067562,
    ["monitor-play"] = 133018824306217,
    ["monitor-smartphone"] = 84335680433378,
    ["monitor-speaker"] = 81744810060380,
    ["monitor-stop"] = 98708958984757,
    ["monitor-up"] = 96035360858377,
    ["monitor-x"] = 126265210441423,
    ["monitor"] = 72664649203050,
    ["moon-star"] = 82782200506348,
    ["moon"] = 83380517901735,
    ["motorbike"] = 94580787368233,
    ["mountain-snow"] = 105315495740588,
    ["mountain"] = 73269957566415,
    ["mouse-off"] = 75267871697595,
    ["mouse-pointer-2-off"] = 104701076865632,
    ["mouse-pointer-2"] = 117093892862228,
    ["mouse-pointer-ban"] = 106849413057133,
    ["mouse-pointer-click"] = 107150227368485,
    ["mouse-pointer"] = 72322454962935,
    ["mouse"] = 73096068864710,
    ["move-3d"] = 103365982054003,
    ["move-diagonal-2"] = 117298577948096,
    ["move-diagonal"] = 101433481954184,
    ["move-down-left"] = 102819433534567,
    ["move-down-right"] = 101479760041877,
    ["move-down"] = 70510115135583,
    ["move-horizontal"] = 88513523439149,
    ["move-left"] = 137614740247980,
    ["move-right"] = 132455779472989,
    ["move-up-left"] = 139079815540148,
    ["move-up-right"] = 105885140592646,
    ["move-up"] = 84505444262658,
    ["move-vertical"] = 86234730730899,
    ["move"] = 116138709011735,
    ["music-2"] = 134397426600888,
    ["music-3"] = 94466120066498,
    ["music-4"] = 132459323665838,
    ["music"] = 113343203848535,
    ["navigation-2-off"] = 116569611780763,
    ["navigation-2"] = 81889066747907,
    ["navigation-off"] = 87003270290777,
    ["navigation"] = 79308213542922,
    ["network"] = 127410729922644,
    ["newspaper"] = 123479530460544,
    ["nfc"] = 76822396542242,
    ["non-binary"] = 78442360386235,
    ["notebook-pen"] = 140380614761023,
    ["notebook-tabs"] = 127371085570083,
    ["notebook-text"] = 93061585217270,
    ["notebook"] = 136132108664987,
    ["notepad-text-dashed"] = 135793446376219,
    ["notepad-text"] = 93404682958966,
    ["nut-off"] = 78795397311573,
    ["nut"] = 127146410705656,
    ["octagon-alert"] = 140438367956051,
    ["octagon-minus"] = 74720436795421,
    ["octagon-pause"] = 103161463909039,
    ["octagon-x"] = 90498161006311,
    ["octagon"] = 120803515514852,
    ["omega"] = 70414080018786,
    ["option"] = 100776883894054,
    ["orbit"] = 108926136860562,
    ["origami"] = 136020626667101,
    ["package-2"] = 70394974762575,
    ["package-check"] = 102374216055130,
    ["package-minus"] = 114492858789692,
    ["package-open"] = 132890233237818,
    ["package-plus"] = 129261988138366,
    ["package-search"] = 95465120894145,
    ["package-x"] = 70818501607442,
    ["package"] = 97261141732706,
    ["paint-bucket"] = 124275586663284,
    ["paint-roller"] = 115248074358348,
    ["paintbrush-vertical"] = 105151296591292,
    ["paintbrush"] = 125572663700289,
    ["palette"] = 86350350950064,
    ["panda"] = 132509022802512,
    ["panel-bottom-close"] = 74287004071159,
    ["panel-bottom-dashed"] = 131084651621603,
    ["panel-bottom-open"] = 107768659586540,
    ["panel-bottom"] = 132127145048511,
    ["panel-left-close"] = 126579818823552,
    ["panel-left-dashed"] = 75536606374585,
    ["panel-left-open"] = 111075816195767,
    ["panel-left-right-dashed"] = 110100707973959,
    ["panel-left"] = 97419752870313,
    ["panel-right-close"] = 139528655524132,
    ["panel-right-dashed"] = 94959793877311,
    ["panel-right-open"] = 118114419142794,
    ["panel-right"] = 116365035443156,
    ["panel-top-bottom-dashed"] = 134737235653344,
    ["panel-top-close"] = 83578325777808,
    ["panel-top-dashed"] = 70522913169237,
    ["panel-top-open"] = 137959875507454,
    ["panel-top"] = 75838479462875,
    ["panels-left-bottom"] = 72996856149149,
    ["panels-right-bottom"] = 90659068960726,
    ["panels-top-left"] = 79858853850600,
    ["paperclip"] = 92088291163453,
    ["parentheses"] = 78950955173096,
    ["parking-meter"] = 84652733960568,
    ["party-popper"] = 111626795712193,
    ["pause"] = 74873705394436,
    ["paw-print"] = 112218825427601,
    ["pc-case"] = 122978648019101,
    ["pen-line"] = 109108135755303,
    ["pen-off"] = 84807123119438,
    ["pen-tool"] = 106145404953445,
    ["pen"] = 72037878096321,
    ["pencil-line"] = 88392917053533,
    ["pencil-off"] = 103330927652832,
    ["pencil-ruler"] = 110120288284597,
    ["pencil"] = 137986121120732,
    ["pentagon"] = 79184802179890,
    ["percent"] = 130155041032013,
    ["person-standing"] = 125020872044147,
    ["philippine-peso"] = 91173798254675,
    ["phone-call"] = 70555587592860,
    ["phone-forwarded"] = 113269614319737,
    ["phone-incoming"] = 82863576359288,
    ["phone-missed"] = 130156165198376,
    ["phone-off"] = 133318623553383,
    ["phone-outgoing"] = 104576478735825,
    ["phone"] = 128804946640049,
    ["pi"] = 74936036243146,
    ["piano"] = 85008880789520,
    ["pickaxe"] = 105888023317688,
    ["picture-in-picture-2"] = 112803319544468,
    ["picture-in-picture"] = 80579597835123,
    ["piggy-bank"] = 79498575790721,
    ["pilcrow-left"] = 103803000849583,
    ["pilcrow-right"] = 104881733911870,
    ["pilcrow"] = 139512780392871,
    ["pill-bottle"] = 118394692404597,
    ["pill"] = 73280534813448,
    ["pin-off"] = 127696372451750,
    ["pin"] = 120978111007514,
    ["pipette"] = 133167932934404,
    ["pizza"] = 126964453193501,
    ["plane-landing"] = 122555692211889,
    ["plane-takeoff"] = 117179478829575,
    ["plane"] = 126985561580989,
    ["play"] = 135609604299893,
    ["plug-2"] = 97912386476366,
    ["plug-zap"] = 74506269884055,
    ["plug"] = 99782373064495,
    ["plus"] = 111774323017047,
    ["pocket-knife"] = 134075428063965,
    ["pocket"] = 136686762542964,
    ["podcast"] = 109577075549215,
    ["pointer-off"] = 95488389312794,
    ["pointer"] = 92615117311099,
    ["popcorn"] = 139446511232750,
    ["popsicle"] = 112696318077073,
    ["pound-sterling"] = 127482649469130,
    ["power-off"] = 118768311012214,
    ["power"] = 96479131758775,
    ["presentation"] = 106134583757890,
    ["printer-check"] = 130273549443689,
    ["printer"] = 76080649734247,
    ["projector"] = 103281856385283,
    ["proportions"] = 130046855997237,
    ["puzzle"] = 136837798892463,
    ["pyramid"] = 107811442374127,
    ["qr-code"] = 105329945723350,
    ["quote"] = 103271711590001,
    ["rabbit"] = 98580518804206,
    ["radar"] = 138528222906635,
    ["radiation"] = 104499586848433,
    ["radical"] = 132758286926047,
    ["radio-receiver"] = 129598303378835,
    ["radio-tower"] = 93958663130054,
    ["radio"] = 85611589536956,
    ["radius"] = 89814505307129,
    ["rail-symbol"] = 134295386306962,
    ["rainbow"] = 132488862841895,
    ["rat"] = 127400975953159,
    ["ratio"] = 126369423897295,
    ["receipt-cent"] = 91557573925201,
    ["receipt-euro"] = 94015722210295,
    ["receipt-indian-rupee"] = 89718170439990,
    ["receipt-japanese-yen"] = 132472560758851,
    ["receipt-pound-sterling"] = 73934967569625,
    ["receipt-russian-ruble"] = 105164576936853,
    ["receipt-swiss-franc"] = 72503668620116,
    ["receipt-text"] = 138483536013737,
    ["receipt-turkish-lira"] = 91950765836342,
    ["receipt"] = 77877895901792,
    ["rectangle-circle"] = 100642423153903,
    ["rectangle-ellipsis"] = 112919953980965,
    ["rectangle-goggles"] = 98605436666727,
    ["rectangle-horizontal"] = 90224199814966,
    ["rectangle-vertical"] = 117277050590967,
    ["recycle"] = 140417023381961,
    ["redo-2"] = 70451039017914,
    ["redo-dot"] = 94252981719732,
    ["redo"] = 116150342119054,
    ["refresh-ccw-dot"] = 106702246753270,
    ["refresh-ccw"] = 117913330389477,
    ["refresh-cw-off"] = 140179498843054,
    ["refresh-cw"] = 138133190015277,
    ["refrigerator"] = 102614042652753,
    ["regex"] = 100727200791841,
    ["remove-formatting"] = 112833162022628,
    ["repeat-1"] = 130144534857095,
    ["repeat-2"] = 85927537182704,
    ["repeat"] = 121886242955173,
    ["replace-all"] = 127862728198635,
    ["replace"] = 128404082279430,
    ["reply-all"] = 71723137343562,
    ["reply"] = 109788633497028,
    ["rewind"] = 95205297521988,
    ["ribbon"] = 94265331526851,
    ["rocket"] = 87412317685854,
    ["rocking-chair"] = 110420269495360,
    ["roller-coaster"] = 112426178972099,
    ["rose"] = 126336840238769,
    ["rotate-3d"] = 76300551576392,
    ["rotate-ccw-key"] = 74976035240976,
    ["rotate-ccw-square"] = 90515853170424,
    ["rotate-ccw"] = 110116685948665,
    ["rotate-cw-square"] = 77095448159303,
    ["rotate-cw"] = 84183336178654,
    ["route-off"] = 106350402024079,
    ["route"] = 89968303228953,
    ["router"] = 102130331994471,
    ["rows-2"] = 112556185960101,
    ["rows-3"] = 117215586961375,
    ["rows-4"] = 125646021959055,
    ["rss"] = 131789058984793,
    ["ruler-dimension-line"] = 70673861371412,
    ["ruler"] = 81432445547423,
    ["russian-ruble"] = 126357936542156,
    ["sailboat"] = 87110567187540,
    ["salad"] = 128864507821603,
    ["sandwich"] = 104573187458917,
    ["satellite-dish"] = 136742443888305,
    ["satellite"] = 134967053164645,
    ["saudi-riyal"] = 102282769104635,
    ["save-all"] = 116946975799440,
    ["save-off"] = 87085435778560,
    ["save"] = 126116963775616,
    ["scale-3d"] = 72414199620352,
    ["scale"] = 108203682317477,
    ["scaling"] = 122360365318466,
    ["scan-barcode"] = 96889457154761,
    ["scan-eye"] = 99244790601968,
    ["scan-face"] = 109959345069668,
    ["scan-heart"] = 106280819776142,
    ["scan-line"] = 126544908146540,
    ["scan-qr-code"] = 105409149549927,
    ["scan-search"] = 80009010551347,
    ["scan-text"] = 73702396787766,
    ["scan"] = 123104789658180,
    ["school"] = 76351530290068,
    ["scissors-line-dashed"] = 122237447974173,
    ["scissors"] = 118665510911274,
    ["screen-share-off"] = 107677572669805,
    ["screen-share"] = 85137895705653,
    ["scroll-text"] = 97321022666868,
    ["scroll"] = 74072101474951,
    ["search-check"] = 75442076191356,
    ["search-code"] = 117114794592802,
    ["search-slash"] = 96483932261041,
    ["search-x"] = 137319957522951,
    ["search"] = 121018724060431,
    ["section"] = 91732188298948,
    ["send-horizontal"] = 111734392411664,
    ["send-to-back"] = 75340312862253,
    ["send"] = 127751956873796,
    ["separator-horizontal"] = 84864453699927,
    ["separator-vertical"] = 84031801478581,
    ["server-cog"] = 138470287250966,
    ["server-crash"] = 132810618000212,
    ["server-off"] = 114048751507723,
    ["server"] = 92188766517878,
    ["settings-2"] = 135684703553372,
    ["settings"] = 80758916183665,
    ["shapes"] = 129989433311409,
    ["share-2"] = 71210767962065,
    ["share"] = 87340985053299,
    ["sheet"] = 134902122480171,
    ["shell"] = 140212943563599,
    ["shield-alert"] = 114995877719925,
    ["shield-ban"] = 108765041044649,
    ["shield-check"] = 87354736164608,
    ["shield-ellipsis"] = 114794739892123,
    ["shield-half"] = 117842634172647,
    ["shield-minus"] = 89965059528921,
    ["shield-off"] = 133426959132690,
    ["shield-plus"] = 100664857995498,
    ["shield-question-mark"] = 135722075265150,
    ["shield-user"] = 124832775645347,
    ["shield-x"] = 73370117343811,
    ["shield"] = 110987169760162,
    ["ship-wheel"] = 130797795829448,
    ["ship"] = 83995100553930,
    ["shirt"] = 106579555405966,
    ["shopping-bag"] = 71885477293226,
    ["shopping-basket"] = 138646411956433,
    ["shopping-cart"] = 128420521375441,
    ["shovel"] = 102465000512056,
    ["shower-head"] = 75884944024117,
    ["shredder"] = 122125164414463,
    ["shrimp"] = 102625900815307,
    ["shrink"] = 90953687918880,
    ["shrub"] = 127326280714343,
    ["shuffle"] = 132382786975101,
    ["sigma"] = 126884244870899,
    ["signal-high"] = 130436670012270,
    ["signal-low"] = 73674683500458,
    ["signal-medium"] = 125003021367019,
    ["signal-zero"] = 130045332414754,
    ["signal"] = 78424889355261,
    ["signature"] = 114402748013000,
    ["signpost-big"] = 115780185675001,
    ["signpost"] = 106584743791433,
    ["siren"] = 134210267818039,
    ["skip-back"] = 70466132711334,
    ["skip-forward"] = 124844823753990,
    ["skull"] = 137726256442333,
    ["slack"] = 96089719516736,
    ["slash"] = 117792185664263,
    ["slice"] = 95810504278179,
    ["sliders-horizontal"] = 85538382643347,
    ["sliders-vertical"] = 101190569086853,
    ["smartphone-charging"] = 102837532613995,
    ["smartphone-nfc"] = 82326425754446,
    ["smartphone"] = 96623008834511,
    ["smile-plus"] = 131981881472144,
    ["smile"] = 105880397565283,
    ["snail"] = 70904536548363,
    ["snowflake"] = 101235206534566,
    ["soap-dispenser-droplet"] = 77258480479465,
    ["sofa"] = 114427687218324,
    ["solar-panel"] = 132448188047921,
    ["soup"] = 115092551871618,
    ["space"] = 87072088914178,
    ["spade"] = 131444449466462,
    ["sparkle"] = 111044800239623,
    ["sparkles"] = 138635884129147,
    ["speaker"] = 96227183003618,
    ["speech"] = 87013139446349,
    ["spell-check-2"] = 81556731785534,
    ["spell-check"] = 91913483031334,
    ["spline-pointer"] = 84842840956804,
    ["spline"] = 129406685807412,
    ["split"] = 105112438805988,
    ["spool"] = 124541981347743,
    ["spotlight"] = 77571742539344,
    ["spray-can"] = 128372039366326,
    ["sprout"] = 100091687832508,
    ["square-activity"] = 89496630185293,
    ["square-arrow-down-left"] = 108194680296901,
    ["square-arrow-down-right"] = 99403846801050,
    ["square-arrow-down"] = 135962519626588,
    ["square-arrow-left"] = 111671474549238,
    ["square-arrow-out-down-left"] = 125714881756353,
    ["square-arrow-out-down-right"] = 89971003001390,
    ["square-arrow-out-up-left"] = 103759986579087,
    ["square-arrow-out-up-right"] = 91221896066807,
    ["square-arrow-right"] = 113920471701361,
    ["square-arrow-up-left"] = 112424670290693,
    ["square-arrow-up-right"] = 76602291406940,
    ["square-arrow-up"] = 106998604646718,
    ["square-asterisk"] = 89186832353625,
    ["square-bottom-dashed-scissors"] = 79076980104803,
    ["square-chart-gantt"] = 104034017316411,
    ["square-check-big"] = 115320390907184,
    ["square-check"] = 134682053539509,
    ["square-chevron-down"] = 91032307924592,
    ["square-chevron-left"] = 73143404829510,
    ["square-chevron-right"] = 90612077729930,
    ["square-chevron-up"] = 85565910197337,
    ["square-code"] = 81604576616881,
    ["square-dashed-bottom-code"] = 100354801563230,
    ["square-dashed-bottom"] = 101102319625624,
    ["square-dashed-kanban"] = 90388067649847,
    ["square-dashed-mouse-pointer"] = 121016142178467,
    ["square-dashed-top-solid"] = 117157577548540,
    ["square-dashed"] = 136905537847606,
    ["square-divide"] = 99894657101970,
    ["square-dot"] = 116613421354866,
    ["square-equal"] = 110283363706707,
    ["square-function"] = 86075219551088,
    ["square-kanban"] = 114537101260131,
    ["square-library"] = 73810931222081,
    ["square-m"] = 117662700410577,
    ["square-menu"] = 104067089444415,
    ["square-minus"] = 116764432015770,
    ["square-mouse-pointer"] = 76141850603920,
    ["square-parking-off"] = 100857293535141,
    ["square-parking"] = 133116656122387,
    ["square-pause"] = 86608552787615,
    ["square-pen"] = 120239476110475,
    ["square-percent"] = 87111930314567,
    ["square-pi"] = 75383328781618,
    ["square-pilcrow"] = 131854284699367,
    ["square-play"] = 108186325238481,
    ["square-plus"] = 114713264461873,
    ["square-power"] = 129240437805187,
    ["square-radical"] = 132645931868292,
    ["square-round-corner"] = 104592745113567,
    ["square-scissors"] = 110601255612411,
    ["square-sigma"] = 113231244246816,
    ["square-slash"] = 105477013908757,
    ["square-split-horizontal"] = 76095370148660,
    ["square-split-vertical"] = 88589192032058,
    ["square-square"] = 136555087357875,
    ["square-stack"] = 100463396619394,
    ["square-star"] = 94506958703720,
    ["square-stop"] = 80018708472943,
    ["square-terminal"] = 83969264476798,
    ["square-user-round"] = 86484997229302,
    ["square-user"] = 70771214183445,
    ["square-x"] = 125136183850190,
    ["square"] = 86304921356806,
    ["squares-exclude"] = 102345385822324,
    ["squares-intersect"] = 120869602570119,
    ["squares-subtract"] = 131484650948795,
    ["squares-unite"] = 96673080107843,
    ["squircle-dashed"] = 129936702532522,
    ["squircle"] = 82426632573807,
    ["squirrel"] = 112864252085343,
    ["stamp"] = 92370779813368,
    ["star-half"] = 117449275562979,
    ["star-off"] = 75742832732503,
    ["star"] = 136141469398409,
    ["step-back"] = 108672750005121,
    ["step-forward"] = 126131872136145,
    ["stethoscope"] = 122331031702148,
    ["sticker"] = 79938203791608,
    ["sticky-note"] = 111894074643919,
    ["store"] = 90338129673705,
    ["stretch-horizontal"] = 87665042192343,
    ["stretch-vertical"] = 95265463417122,
    ["strikethrough"] = 103417324549613,
    ["subscript"] = 74553514785183,
    ["sun-dim"] = 129141645592715,
    ["sun-medium"] = 130278807964710,
    ["sun-moon"] = 75752898854559,
    ["sun-snow"] = 112791898014579,
    ["sun"] = 110150589884127,
    ["sunrise"] = 134705665494098,
    ["sunset"] = 75904872203588,
    ["superscript"] = 96887696590118,
    ["swatch-book"] = 126786244872453,
    ["swiss-franc"] = 113497920041625,
    ["switch-camera"] = 76841154349737,
    ["sword"] = 124448418211665,
    ["swords"] = 81872698913435,
    ["syringe"] = 123891270479254,
    ["table-2"] = 95751552281545,
    ["table-cells-merge"] = 95363715175258,
    ["table-cells-split"] = 114799086088649,
    ["table-columns-split"] = 111011625447949,
    ["table-of-contents"] = 135044763275414,
    ["table-properties"] = 125062886015372,
    ["table-rows-split"] = 96443733673997,
    ["table"] = 109109148250737,
    ["tablet-smartphone"] = 133680859813404,
    ["tablet"] = 128403991264386,
    ["tablets"] = 80835787970735,
    ["tag"] = 129104970103940,
    ["tags"] = 107179263080798,
    ["tally-1"] = 115301298241643,
    ["tally-2"] = 110363186864027,
    ["tally-3"] = 97655344572540,
    ["tally-4"] = 102633494371890,
    ["tally-5"] = 88031817475886,
    ["tangent"] = 123263132981724,
    ["target"] = 87563802520297,
    ["telescope"] = 91755049143647,
    ["tent-tree"] = 76698322463977,
    ["tent"] = 109779587826330,
    ["terminal"] = 106783148545356,
    ["test-tube-diagonal"] = 75662704378840,
    ["test-tube"] = 98801015650164,
    ["test-tubes"] = 92555361447433,
    ["text-align-center"] = 84051028246390,
    ["text-align-end"] = 130041738343555,
    ["text-align-justify"] = 80279880143030,
    ["text-align-start"] = 134489585487649,
    ["text-cursor-input"] = 107551944047171,
    ["text-cursor"] = 115984654447300,
    ["text-initial"] = 129458097472087,
    ["text-quote"] = 139278366448736,
    ["text-search"] = 92345384671606,
    ["text-select"] = 117087320884956,
    ["text-wrap"] = 114804318314018,
    ["theater"] = 108558145549163,
    ["thermometer-snowflake"] = 121876188028425,
    ["thermometer-sun"] = 106693240074310,
    ["thermometer"] = 106546011492311,
    ["thumbs-down"] = 87794009914015,
    ["thumbs-up"] = 111137070767020,
    ["ticket-check"] = 105428777212507,
    ["ticket-minus"] = 78966299769328,
    ["ticket-percent"] = 80834774406405,
    ["ticket-plus"] = 110086734392189,
    ["ticket-slash"] = 89045681172265,
    ["ticket-x"] = 88674114109926,
    ["ticket"] = 126527071492145,
    ["tickets-plane"] = 100367018248695,
    ["tickets"] = 135268612687833,
    ["timer-off"] = 110916370767271,
    ["timer-reset"] = 110052125369932,
    ["timer"] = 85473888890506,
    ["toggle-left"] = 85887872573050,
    ["toggle-right"] = 90411952142550,
    ["toilet"] = 80930782432931,
    ["tool-case"] = 87533537832522,
    ["tornado"] = 88358291515768,
    ["torus"] = 70855707283051,
    ["touchpad-off"] = 78784008075456,
    ["touchpad"] = 74882354908014,
    ["tower-control"] = 95937619060532,
    ["toy-brick"] = 86293483924633,
    ["tractor"] = 103376704722051,
    ["traffic-cone"] = 74110220470369,
    ["train-front-tunnel"] = 105194827005114,
    ["train-front"] = 125237934215370,
    ["train-track"] = 77451032453723,
    ["tram-front"] = 93315182364998,
    ["transgender"] = 135530817673639,
    ["trash-2"] = 109843431391323,
    ["trash"] = 106723740584310,
    ["tree-deciduous"] = 123124389219004,
    ["tree-palm"] = 103846705893963,
    ["tree-pine"] = 124662547202594,
    ["trees"] = 121203841375919,
    ["trello"] = 130987241149527,
    ["trending-down"] = 139309232226438,
    ["trending-up-down"] = 85083293981691,
    ["trending-up"] = 81819858538839,
    ["triangle-alert"] = 125920361880643,
    ["triangle-dashed"] = 124324079103935,
    ["triangle-right"] = 116930791412791,
    ["triangle"] = 126330486745540,
    ["trophy"] = 131545003268773,
    ["truck-electric"] = 111873446387359,
    ["truck"] = 86662707764771,
    ["turkish-lira"] = 114589876174070,
    ["turntable"] = 129870346487856,
    ["turtle"] = 118295081560334,
    ["tv-minimal-play"] = 99201833426972,
    ["tv-minimal"] = 100382201729427,
    ["tv"] = 135687724791776,
    ["twitch"] = 71383308134888,
    ["twitter"] = 88791703276842,
    ["type-outline"] = 80108627791690,
    ["type"] = 133543553793564,
    ["umbrella-off"] = 72395143739955,
    ["umbrella"] = 127502210274589,
    ["underline"] = 123709229216544,
    ["undo-2"] = 113885292059932,
    ["undo-dot"] = 132055277744844,
    ["undo"] = 111258459077271,
    ["unfold-horizontal"] = 117128358526398,
    ["unfold-vertical"] = 116593025265499,
    ["ungroup"] = 106674800451003,
    ["university"] = 84652528263642,
    ["unlink-2"] = 128131898892572,
    ["unlink"] = 139835795227752,
    ["unplug"] = 90171381619874,
    ["upload"] = 138212042425501,
    ["usb"] = 117230058949613,
    ["user-check"] = 81775205032725,
    ["user-cog"] = 92795491530865,
    ["user-lock"] = 78892639693821,
    ["user-minus"] = 126976941957511,
    ["user-pen"] = 87445472574836,
    ["user-plus"] = 118514469915884,
    ["user-round-check"] = 118794737621941,
    ["user-round-cog"] = 78239503290053,
    ["user-round-minus"] = 98944176636447,
    ["user-round-pen"] = 108155244324878,
    ["user-round-plus"] = 113301899567470,
    ["user-round-search"] = 71565774381870,
    ["user-round-x"] = 122367980560930,
    ["user-round"] = 136485052187963,
    ["user-search"] = 101335649828115,
    ["user-star"] = 98777846316000,
    ["user-x"] = 139748155894754,
    ["user"] = 81589895647169,
    ["users-round"] = 103005444008339,
    ["users"] = 115398113982385,
    ["utensils-crossed"] = 109520762270383,
    ["utensils"] = 139952569804235,
    ["utility-pole"] = 101965541238242,
    ["variable"] = 104743088438151,
    ["vault"] = 108049164599845,
    ["vector-square"] = 86713728565344,
    ["vegan"] = 119489190688082,
    ["venetian-mask"] = 102636443033920,
    ["venus-and-mars"] = 120227752103771,
    ["venus"] = 82891342220859,
    ["vibrate-off"] = 113446447326246,
    ["vibrate"] = 108330910738733,
    ["video-off"] = 132239189859305,
    ["video"] = 107587444636945,
    ["videotape"] = 114816894323398,
    ["view"] = 118717253976805,
    ["voicemail"] = 134313454010227,
    ["volleyball"] = 83889351124153,
    ["volume-1"] = 98514588731639,
    ["volume-2"] = 89344380902620,
    ["volume-off"] = 103047478058767,
    ["volume-x"] = 139252359189540,
    ["volume"] = 103236289817396,
    ["vote"] = 89409762851246,
    ["wallet-cards"] = 129728715308337,
    ["wallet-minimal"] = 137800448816116,
    ["wallet"] = 132331555762628,
    ["wallpaper"] = 74682121235494,
    ["wand-sparkles"] = 82546429942392,
    ["wand"] = 114580617777835,
    ["warehouse"] = 78388887451080,
    ["washing-machine"] = 104194127573858,
    ["watch"] = 130544621618405,
    ["waves-ladder"] = 101808619355514,
    ["waves"] = 96340135183647,
    ["waypoints"] = 102450133666017,
    ["webcam"] = 104148487911129,
    ["webhook-off"] = 96370548093471,
    ["webhook"] = 112812457747322,
    ["weight"] = 103860559844854,
    ["wheat-off"] = 133294844612307,
    ["wheat"] = 85261952080359,
    ["whole-word"] = 90111083954485,
    ["wifi-cog"] = 110500263326209,
    ["wifi-high"] = 81954601342139,
    ["wifi-low"] = 138217335635913,
    ["wifi-off"] = 74113634330106,
    ["wifi-pen"] = 91290205064712,
    ["wifi-sync"] = 84043971055177,
    ["wifi-zero"] = 124286465246123,
    ["wifi"] = 104669375183960,
    ["wind-arrow-down"] = 127753987414870,
    ["wind"] = 114551690399915,
    ["wine-off"] = 108294164302317,
    ["wine"] = 115743721332829,
    ["workflow"] = 99186544029189,
    ["worm"] = 115752311548091,
    ["wrench"] = 112148279212860,
    ["x"] = 110786993356448,
    ["youtube"] = 123663668456341,
    ["zap-off"] = 81385483183652,
    ["zap"] = 130551565616516,
    ["zoom-in"] = 127956924984803,
    ["zoom-out"] = 108334162607319
},

    Theme = {
        Window       = Color3.fromRGB(10, 9, 13),
        Header       = Color3.fromRGB(15, 13, 19),
        Panel        = Color3.fromRGB(17, 15, 22),
        PanelHeader  = Color3.fromRGB(23, 20, 29),
        Control      = Color3.fromRGB(26, 23, 33),
        ControlHover = Color3.fromRGB(35, 31, 44),
        Border       = Color3.fromRGB(54, 46, 64),
        Accent       = Color3.fromRGB(255, 162, 32),
        Text         = Color3.fromRGB(244, 242, 248),
        TextMuted    = Color3.fromRGB(152, 145, 164),
        TextDim      = Color3.fromRGB(98, 92, 112),
        Success      = Color3.fromRGB(46, 204, 113),
        Warning      = Color3.fromRGB(245, 166, 35),
        Danger       = Color3.fromRGB(235, 58, 66)
    },

    ThemePresets = {
        ["Obsidian Gold"] = {
            Window       = Color3.fromRGB(10, 9, 13),
            Header       = Color3.fromRGB(15, 13, 19),
            Panel        = Color3.fromRGB(17, 15, 22),
            PanelHeader  = Color3.fromRGB(23, 20, 29),
            Control      = Color3.fromRGB(26, 23, 33),
            ControlHover = Color3.fromRGB(35, 31, 44),
            Border       = Color3.fromRGB(54, 46, 64),
            Accent       = Color3.fromRGB(255, 162, 32),
            Text         = Color3.fromRGB(244, 242, 248),
            TextMuted    = Color3.fromRGB(152, 145, 164),
            TextDim      = Color3.fromRGB(98, 92, 112)
        },
        ["Crimson Dark"] = {
            Window       = Color3.fromRGB(14, 13, 16),
            Header       = Color3.fromRGB(19, 17, 21),
            Panel        = Color3.fromRGB(21, 19, 24),
            PanelHeader  = Color3.fromRGB(26, 23, 29),
            Control      = Color3.fromRGB(31, 28, 35),
            ControlHover = Color3.fromRGB(39, 35, 45),
            Border       = Color3.fromRGB(48, 43, 54),
            Accent       = Color3.fromRGB(232, 67, 74),
            Text         = Color3.fromRGB(240, 238, 244),
            TextMuted    = Color3.fromRGB(144, 138, 152),
            TextDim      = Color3.fromRGB(92, 86, 100)
        },
        ["Ember Carbon"] = {
            Window       = Color3.fromRGB(13, 13, 16),
            Header       = Color3.fromRGB(17, 17, 21),
            Panel        = Color3.fromRGB(19, 19, 24),
            PanelHeader  = Color3.fromRGB(24, 24, 30),
            Control      = Color3.fromRGB(27, 27, 34),
            ControlHover = Color3.fromRGB(34, 34, 43),
            Border       = Color3.fromRGB(40, 40, 50),
            Accent       = Color3.fromRGB(255, 92, 26),
            Text         = Color3.fromRGB(236, 238, 242),
            TextMuted    = Color3.fromRGB(134, 138, 152),
            TextDim      = Color3.fromRGB(86, 90, 104)
        },
        ["Xeon Mono"] = {
            Window       = Color3.fromRGB(12, 12, 14),
            Header       = Color3.fromRGB(16, 16, 18),
            Panel        = Color3.fromRGB(18, 18, 21),
            PanelHeader  = Color3.fromRGB(23, 23, 27),
            Control      = Color3.fromRGB(28, 28, 33),
            ControlHover = Color3.fromRGB(36, 36, 42),
            Border       = Color3.fromRGB(44, 44, 52),
            Accent       = Color3.fromRGB(228, 232, 240),
            Text         = Color3.fromRGB(242, 244, 248),
            TextMuted    = Color3.fromRGB(136, 140, 150),
            TextDim      = Color3.fromRGB(84, 88, 98)
        },
        ["Violet Pulse"] = {
            Window       = Color3.fromRGB(13, 12, 17),
            Header       = Color3.fromRGB(18, 16, 23),
            Panel        = Color3.fromRGB(20, 18, 26),
            PanelHeader  = Color3.fromRGB(25, 23, 33),
            Control      = Color3.fromRGB(30, 27, 40),
            ControlHover = Color3.fromRGB(39, 35, 52),
            Border       = Color3.fromRGB(48, 43, 64),
            Accent       = Color3.fromRGB(162, 92, 255),
            Text         = Color3.fromRGB(238, 236, 246),
            TextMuted    = Color3.fromRGB(142, 138, 162),
            TextDim      = Color3.fromRGB(92, 88, 112)
        },
        ["Cobalt Steel"] = {
            Window       = Color3.fromRGB(12, 14, 19),
            Header       = Color3.fromRGB(16, 19, 25),
            Panel        = Color3.fromRGB(18, 22, 29),
            PanelHeader  = Color3.fromRGB(23, 28, 37),
            Control      = Color3.fromRGB(27, 33, 44),
            ControlHover = Color3.fromRGB(34, 41, 55),
            Border       = Color3.fromRGB(43, 52, 68),
            Accent       = Color3.fromRGB(64, 148, 255),
            Text         = Color3.fromRGB(234, 240, 248),
            TextMuted    = Color3.fromRGB(132, 144, 164),
            TextDim      = Color3.fromRGB(84, 96, 116)
        },
        ["Emerald Grid"] = {
            Window       = Color3.fromRGB(11, 15, 14),
            Header       = Color3.fromRGB(15, 20, 18),
            Panel        = Color3.fromRGB(17, 23, 21),
            PanelHeader  = Color3.fromRGB(21, 29, 26),
            Control      = Color3.fromRGB(25, 35, 31),
            ControlHover = Color3.fromRGB(32, 44, 39),
            Border       = Color3.fromRGB(40, 56, 50),
            Accent       = Color3.fromRGB(34, 197, 94),
            Text         = Color3.fromRGB(234, 246, 240),
            TextMuted    = Color3.fromRGB(130, 152, 142),
            TextDim      = Color3.fromRGB(82, 102, 92)
        },
        ["Amber Oxide"] = {
            Window       = Color3.fromRGB(15, 14, 12),
            Header       = Color3.fromRGB(20, 18, 15),
            Panel        = Color3.fromRGB(23, 21, 17),
            PanelHeader  = Color3.fromRGB(29, 26, 21),
            Control      = Color3.fromRGB(34, 31, 25),
            ControlHover = Color3.fromRGB(43, 39, 31),
            Border       = Color3.fromRGB(54, 49, 39),
            Accent       = Color3.fromRGB(245, 158, 11),
            Text         = Color3.fromRGB(246, 242, 234),
            TextMuted    = Color3.fromRGB(156, 148, 132),
            TextDim      = Color3.fromRGB(102, 96, 84)
        },
        ["Rose Graphite"] = {
            Window       = Color3.fromRGB(15, 13, 15),
            Header       = Color3.fromRGB(20, 17, 20),
            Panel        = Color3.fromRGB(23, 19, 23),
            PanelHeader  = Color3.fromRGB(29, 24, 29),
            Control      = Color3.fromRGB(34, 28, 35),
            ControlHover = Color3.fromRGB(43, 36, 44),
            Border       = Color3.fromRGB(54, 44, 56),
            Accent       = Color3.fromRGB(244, 63, 118),
            Text         = Color3.fromRGB(246, 236, 242),
            TextMuted    = Color3.fromRGB(156, 138, 148),
            TextDim      = Color3.fromRGB(102, 88, 96)
        },
        ["Nordic Slate"] = {
            Window       = Color3.fromRGB(20, 24, 31),
            Header       = Color3.fromRGB(25, 30, 39),
            Panel        = Color3.fromRGB(28, 34, 44),
            PanelHeader  = Color3.fromRGB(34, 41, 53),
            Control      = Color3.fromRGB(39, 47, 61),
            ControlHover = Color3.fromRGB(48, 58, 75),
            Border       = Color3.fromRGB(58, 70, 89),
            Accent       = Color3.fromRGB(118, 194, 218),
            Text         = Color3.fromRGB(236, 240, 245),
            TextMuted    = Color3.fromRGB(148, 160, 178),
            TextDim      = Color3.fromRGB(98, 110, 128)
        },
        ["Ash Light"] = {
            Window       = Color3.fromRGB(238, 240, 244),
            Header       = Color3.fromRGB(230, 233, 239),
            Panel        = Color3.fromRGB(246, 247, 250),
            PanelHeader  = Color3.fromRGB(235, 238, 244),
            Control      = Color3.fromRGB(226, 230, 238),
            ControlHover = Color3.fromRGB(216, 221, 231),
            Border       = Color3.fromRGB(198, 204, 216),
            Accent       = Color3.fromRGB(224, 64, 72),
            Text         = Color3.fromRGB(24, 26, 32),
            TextMuted    = Color3.fromRGB(104, 110, 124),
            TextDim      = Color3.fromRGB(142, 148, 162)
        }
    }
}

--// ========================================================================= //--
--// CORE UTILITIES
--// ========================================================================= //--
local function GetSafeParent()
    if RunService:IsStudio() then
        return Player:WaitForChild("PlayerGui")
    end
    local ok, parent = pcall(function()
        if gethui then return gethui() end
        return CoreGui
    end)
    if ok and parent then return parent end
    return Player:WaitForChild("PlayerGui")
end

local function ResolveIcon(id)
    if not id or id == "" then return "" end
    local s = tostring(id)
    if s:find("rbxassetid://") then return s end
    local mapped = Library.Icons[s]
    if mapped then return "rbxassetid://" .. tostring(mapped) end
    return "rbxassetid://" .. s
end

local function GetViewport()
    local cam = workspace.CurrentCamera
    if cam then return cam.ViewportSize end
    return Vector2.new(1280, 720)
end

local function TrackConn(c)
    if c then table.insert(Library._Connections, c) end
    return c
end

local function TrackGui(g)
    if g then table.insert(Library._Guis, g) end
    return g
end

local function Tween(obj, props, dur, style, dir)
    if not obj then return nil end
    if not Library.Settings.Animations or (dur or 0) <= 0 then
        for k, v in pairs(props) do
            pcall(function() obj[k] = v end)
        end
        return nil
    end
    local t = TweenService:Create(
        obj,
        TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

local function ContrastOnColor(col)
    local lum = 0.299 * col.R + 0.587 * col.G + 0.114 * col.B
    return lum > 0.68 and Color3.fromRGB(16, 16, 20) or Color3.fromRGB(255, 255, 255)
end

local LastSoundClock = 0
local function PlaySound(kind)
    if not Library.Settings.Sounds then return end
    local now = os.clock()
    if kind == "slider" and (now - LastSoundClock < 0.055) then return end
    LastSoundClock = now
    pcall(function()
        local vol = math.clamp(tonumber(Library.Settings.SoundVolume) or 0.18, 0, 1)
        if vol <= 0 then return end
        local pitch = 1.05
        local id = "rbxassetid://6895079853"
        if kind == "toggle" then pitch = 1.24
        elseif kind == "slider" then pitch = 1.42; vol = vol * 0.42
        elseif kind == "notify" then id = "rbxassetid://6026984224"; pitch = 1.06
        elseif kind == "error" then id = "rbxassetid://6026984224"; pitch = 0.78
        end
        local s = Instance.new("Sound")
        s.SoundId = id
        s.Volume = vol
        s.PlaybackSpeed = pitch
        s.Parent = SoundService
        s:Play()
        task.delay(1.0, function()
            if s and s.Parent then s:Destroy() end
        end)
    end)
end

function Library:ToHex(c)
    return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end

function Library:FromHex(hex)
    if type(hex) ~= "string" then return nil end
    hex = hex:gsub("#", ""):gsub("%s+", "")
    if #hex == 3 then
        hex = hex:sub(1,1):rep(2) .. hex:sub(2,2):rep(2) .. hex:sub(3,3):rep(2)
    end
    if #hex ~= 6 then return nil end
    local r = tonumber("0x" .. hex:sub(1, 2))
    local g = tonumber("0x" .. hex:sub(3, 4))
    local b = tonumber("0x" .. hex:sub(5, 6))
    if r and g and b then return Color3.fromRGB(r, g, b) end
    return nil
end

local function BindTheme(obj, prop, key, cond)
    if not Library._ThemeBindings[key] then Library._ThemeBindings[key] = {} end
    table.insert(Library._ThemeBindings[key], {Obj = obj, Prop = prop, Cond = cond})
    if not cond or cond() then
        pcall(function() obj[prop] = Library.Theme[key] end)
    end
end

function Library:OnThemeChanged(fn)
    table.insert(Library._ThemeListeners, fn)
end

function Library:UpdateTheme(key, col)
    Library.Theme[key] = col
    local list = Library._ThemeBindings[key]
    if list then
        for i = #list, 1, -1 do
            local b = list[i]
            if not b.Obj or not b.Obj.Parent then
                table.remove(list, i)
            elseif not b.Cond or b.Cond() then
                pcall(function() Tween(b.Obj, {[b.Prop] = col}, 0.16, Enum.EasingStyle.Quad) end)
            end
        end
    end
    for i = #Library._ThemeListeners, 1, -1 do
        local ok = pcall(Library._ThemeListeners[i], key, col)
        if not ok then table.remove(Library._ThemeListeners, i) end
    end
end

function Library:SetTheme(name)
    local preset = Library.ThemePresets[name]
    if not preset then return end
    Library.CurrentThemeName = name
    for k, v in pairs(preset) do
        Library:UpdateTheme(k, v)
    end
end

local function DetectDevice()
    local vp = GetViewport()
    local mode = Library.Settings.DeviceMode or "Auto"
    local hasTouch = UserInputService.TouchEnabled
    local portrait = vp.Y > vp.X
    local dType = "PC"

    if mode == "Phone" or mode == "Tablet" or mode == "PC" then
        dType = mode
    else
        local minSide = math.min(vp.X, vp.Y)
        local maxSide = math.max(vp.X, vp.Y)
        if hasTouch and (minSide < 540 or maxSide < 920) then
            dType = "Phone"
        elseif hasTouch and maxSide < 1280 then
            dType = "Tablet"
        elseif vp.X < 620 then
            dType = "Phone"
        elseif vp.X < 920 then
            dType = "Tablet"
        else
            dType = "PC"
        end
    end

    Library.Device.Type = dType
    Library.Device.IsTouch = hasTouch or (dType == "Phone") or (dType == "Tablet")
    Library.Device.IsPortrait = portrait
    Library.Device.Compact = (dType == "Phone")
    return Library.Device
end

function Library:SetDeviceMode(mode)
    if mode == "Auto" or mode == "Phone" or mode == "Tablet" or mode == "PC" then
        Library.Settings.DeviceMode = mode
        DetectDevice()
        for i = #Library._LayoutCallbacks, 1, -1 do
            local ok = pcall(Library._LayoutCallbacks[i], true)
            if not ok then table.remove(Library._LayoutCallbacks, i) end
        end
    end
end

function Library:SetUIScale(scale)
    Library.Settings.UIScale = math.clamp(tonumber(scale) or 1.0, 0.70, 1.30)
    for i = #Library._LayoutCallbacks, 1, -1 do
        local ok = pcall(Library._LayoutCallbacks[i], false)
        if not ok then table.remove(Library._LayoutCallbacks, i) end
    end
end

function Library:SetToggleStyle(style)
    if style == "Switch" or style == "Checkbox" then
        Library.Settings.ToggleStyle = style
        for i = #Library._ToggleRefreshers, 1, -1 do
            local ok = pcall(Library._ToggleRefreshers[i])
            if not ok then table.remove(Library._ToggleRefreshers, i) end
        end
    end
end

local function CloseActivePopup()
    if Library.ActivePopup then
        local fn = Library.ActivePopup
        Library.ActivePopup = nil
        pcall(fn)
    end
end

local function MakeStroke(parent, thickness, key, trans)
    local s = Instance.new("UIStroke", parent)
    s.Thickness = thickness or 1
    s.Transparency = trans or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    BindTheme(s, "Color", key or "Border")
    return s
end

local function MakeCorner(parent, px)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, px or 4)
    return c
end

local function ShiftColor(col, mult)
    return Color3.new(
        math.clamp(col.R * mult, 0, 1),
        math.clamp(col.G * mult, 0, 1),
        math.clamp(col.B * mult, 0, 1)
    )
end

local function BlendColor(a, b, t)
    return a:Lerp(b, math.clamp(t, 0, 1))
end

local function AttachPressAnim(btn)
    local sc = Instance.new("UIScale", btn)
    sc.Scale = 1
    btn.MouseButton1Down:Connect(function()
        Tween(sc, {Scale = 0.965}, 0.08, Enum.EasingStyle.Quad)
        local st = btn:FindFirstChildOfClass("UIStroke")
        if st then Tween(st, {Transparency = 0}, 0.08, Enum.EasingStyle.Quad) end
    end)
    btn.MouseButton1Up:Connect(function()
        Tween(sc, {Scale = 1.0}, 0.16, Enum.EasingStyle.Back)
    end)
    btn.MouseLeave:Connect(function()
        Tween(sc, {Scale = 1.0}, 0.12, Enum.EasingStyle.Quad)
    end)
end

-- Restrained Obsidian Shadow + Warm Neon Perimeter Rim
local function AddSubtleShadow(parent, radius)
    local holder = Instance.new("Frame", parent)
    holder.Name = "Shadow"
    holder.BackgroundTransparency = 1
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.ZIndex = math.max((parent.ZIndex or 2) - 1, 0)

    -- Deep obsidian drop shadow
    for _, cfg in ipairs({{8, 3, 0.68}, {18, 6, 0.84}}) do
        local r = Instance.new("Frame", holder)
        r.AnchorPoint = Vector2.new(0.5, 0.5)
        r.Position = UDim2.new(0.5, 0, 0.5, cfg[2])
        r.Size = UDim2.new(1, cfg[1], 1, cfg[1])
        r.BackgroundColor3 = Color3.new(0, 0, 0)
        r.BackgroundTransparency = cfg[3]
        r.BorderSizePixel = 0
        r.ZIndex = holder.ZIndex
        MakeCorner(r, (radius or 7) + math.floor(cfg[1] * 0.5))
    end

    -- Soft warm neon perimeter aura (restrained, not overpowering)
    for _, cfg in ipairs({{4, 0.80}, {10, 0.91}}) do
        local rim = Instance.new("Frame", holder)
        rim.AnchorPoint = Vector2.new(0.5, 0.5)
        rim.Position = UDim2.new(0.5, 0, 0.5, 0)
        rim.Size = UDim2.new(1, cfg[1], 1, cfg[1])
        rim.BackgroundTransparency = cfg[2]
        rim.BorderSizePixel = 0
        rim.ZIndex = holder.ZIndex
        BindTheme(rim, "BackgroundColor3", "Accent")
        MakeCorner(rim, (radius or 7) + math.floor(cfg[1] * 0.5))
    end
    return holder
end

local function MakeDraggable(handle, target, onState)
    local dragging = false
    local dragInput = nil
    local startInputPos = Vector2.new()
    local startPos = UDim2.new()
    local moved = 0

    handle.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = inp
            startInputPos = inp.Position
            startPos = target.Position
            moved = 0
            if onState then onState(true, 0) end
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    dragInput = nil
                    if onState then onState(false, moved) end
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end)

    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local delta = inp.Position - startInputPos
            moved = math.max(moved, delta.Magnitude)
            if moved > 3 then
                target.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end
    end))

    return function() return moved end
end

--// ========================================================================= //--
--// UNLOAD / CLEANUP
--// ========================================================================= //--
function Library:Unload()
    if Library._Unloaded then return end
    Library._Unloaded = true
    CloseActivePopup()
    for _, c in ipairs(Library._Connections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Library._Connections)
    for _, g in ipairs(Library._Guis) do
        pcall(function() if g and g.Parent then g:Destroy() end end)
    end
    table.clear(Library._Guis)
    Library._NotifyGui = nil
    Library._WatermarkGui = nil
end

pcall(function()
    if getgenv then
        getgenv().RedOnyxUnload = function() Library:Unload() end
    end
end)

--// ========================================================================= //--
--// CONFIG SYSTEM (JSON Save / Load / Delete)
--// ========================================================================= //--
function Library:InitConfig()
    if writefile and readfile and makefolder and listfiles and isfolder and isfile then
        pcall(function()
            if not isfolder(Library.ConfigFolder) then makefolder(Library.ConfigFolder) end
        end)
        return true
    end
    return false
end

function Library:SaveConfig(name)
    if not Library:InitConfig() or not name or name == "" then
        Library:Notify("Config", "Файловая система недоступна или пустое имя.", 2.4, "error")
        return
    end
    local safe = {}
    for k, v in pairs(Library.Flags) do
        local t = typeof(v)
        if t == "Color3" then
            safe[k] = {__type = "Color3", R = v.R, G = v.G, B = v.B}
        elseif t == "EnumItem" then
            safe[k] = {__type = "EnumItem", Name = v.Name}
        elseif t == "boolean" or t == "number" or t == "string" or t == "table" then
            safe[k] = v
        end
    end
    local ok, enc = pcall(function() return HttpService:JSONEncode(safe) end)
    if ok and enc then
        pcall(writefile, Library.ConfigFolder .. "/" .. name .. Library.ConfigExt, enc)
        Library:Notify("Config Saved", "Сохранён: " .. name, 2.2, "success")
    else
        Library:Notify("Config Error", "Ошибка сохранения " .. name, 2.4, "error")
    end
end

function Library:LoadConfig(name)
    if not Library:InitConfig() or not name or name == "" then return end
    local path = Library.ConfigFolder .. "/" .. name .. Library.ConfigExt
    if not isfile(path) then
        Library:Notify("Config", "Не найден: " .. name, 2.2, "warn")
        return
    end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
    if ok and type(data) == "table" then
        for flag, val in pairs(data) do
            local item = Library.Items[flag]
            if item and item.Set then
                if type(val) == "table" and val.__type == "Color3" then
                    pcall(item.Set, Color3.new(val.R, val.G, val.B))
                else
                    pcall(item.Set, val)
                end
            end
        end
        Library:Notify("Config Loaded", "Загружен: " .. name, 2.2, "success")
    end
end

function Library:DeleteConfig(name)
    if not Library:InitConfig() or not name or name == "" then return end
    local path = Library.ConfigFolder .. "/" .. name .. Library.ConfigExt
    if isfile(path) and delfile then
        pcall(delfile, path)
        Library:Notify("Config Deleted", "Удалён: " .. name, 2.2, "warn")
    end
end

function Library:GetConfigs()
    if not Library:InitConfig() then return {} end
    local out = {}
    local ok, files = pcall(listfiles, Library.ConfigFolder)
    if ok and type(files) == "table" then
        for _, f in ipairs(files) do
            if f:sub(-#Library.ConfigExt) == Library.ConfigExt then
                local n = f:match("([^/\\]+)" .. Library.ConfigExt .. "$") or f
                table.insert(out, n)
            end
        end
    end
    return out
end

--// ========================================================================= //--
--// IMGUI MINI-WINDOW NOTIFICATIONS (Top-Right, Handcrafted)
--// ========================================================================= //--
local NotifyQueue = {}
local NotifyCounter = 0

function Library:InitNotifications()
    if Library._NotifyGui and Library._NotifyGui.Parent then return end
    local gui = TrackGui(Instance.new("ScreenGui"))
    gui.Name = "RedOnyx_Notifications"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 950
    gui.IgnoreGuiInset = true
    gui.Parent = GetSafeParent()
    Library._NotifyGui = gui

    local holder = Instance.new("Frame", gui)
    holder.Name = "Holder"
    holder.AnchorPoint = Vector2.new(1, 0)
    holder.Position = UDim2.new(1, -12, 0, 12)
    holder.Size = UDim2.new(0, 248, 0, 0)
    holder.AutomaticSize = Enum.AutomaticSize.Y
    holder.BackgroundTransparency = 1
    holder.ZIndex = 10

    local lay = Instance.new("UIListLayout", holder)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.VerticalAlignment = Enum.VerticalAlignment.Top
    lay.HorizontalAlignment = Enum.HorizontalAlignment.Right
    lay.Padding = UDim.new(0, 6)

    Library._NotifyHolder = holder
end

function Library:Notify(title, msg, duration, kind)
    Library:InitNotifications()
    duration = duration or 2.8
    NotifyCounter = NotifyCounter + 1

    local statusKey = "Accent"
    local tagText = "LOG"
    if kind == "success" then
        statusKey = "Success"
        tagText = "OK"
    elseif kind == "warn" then
        statusKey = "Warning"
        tagText = "WARN"
    elseif kind == "error" then
        statusKey = "Danger"
        tagText = "ERR"
    end
    PlaySound(kind == "error" and "error" or "notify")

    local msgText = tostring(msg or "")
    local hasMsg = (#msgText > 0)
    local cardH = hasMsg and 52 or 26

    local wrap = Instance.new("Frame", Library._NotifyHolder)
    wrap.LayoutOrder = NotifyCounter
    wrap.Size = UDim2.new(1, 0, 0, cardH)
    wrap.BackgroundTransparency = 1
    wrap.ClipsDescendants = true

    local card = Instance.new("TextButton", wrap)
    card.Size = UDim2.new(1, 0, 1, 0)
    card.Position = UDim2.new(0, 24, 0, 0)
    card.Text = ""
    card.AutoButtonColor = false
    card.BackgroundTransparency = 0.02
    card.ClipsDescendants = true
    card.ZIndex = 12
    BindTheme(card, "BackgroundColor3", "Window")
    MakeCorner(card, 4)
    local cardStroke = MakeStroke(card, 1, "Border")

    -- Top 2px hairline timer bar (matches Watermark / AuthScreen / LoadingScreen)
    local timerTrack = Instance.new("Frame", card)
    timerTrack.Size = UDim2.new(1, 0, 0, 2)
    timerTrack.Position = UDim2.new(0, 0, 0, 0)
    timerTrack.BorderSizePixel = 0
    timerTrack.ZIndex = 14
    BindTheme(timerTrack, "BackgroundColor3", "Control")

    local timerFill = Instance.new("Frame", timerTrack)
    timerFill.Size = UDim2.new(1, 0, 1, 0)
    timerFill.BorderSizePixel = 0
    timerFill.ZIndex = 15
    BindTheme(timerFill, "BackgroundColor3", statusKey)

    -- ImGui mini-header strip
    local hdr = Instance.new("Frame", card)
    hdr.Size = UDim2.new(1, 0, 0, 22)
    hdr.Position = UDim2.new(0, 0, 0, 2)
    hdr.BorderSizePixel = 0
    hdr.ZIndex = 13
    BindTheme(hdr, "BackgroundColor3", "Header")

    local dot = Instance.new("Frame", hdr)
    dot.Size = UDim2.new(0, 5, 0, 5)
    dot.Position = UDim2.new(0, 8, 0.5, -2)
    dot.BorderSizePixel = 0
    dot.ZIndex = 14
    BindTheme(dot, "BackgroundColor3", statusKey)
    MakeCorner(dot, 1)

    local tag = Instance.new("TextLabel", hdr)
    tag.Size = UDim2.new(0, 34, 1, 0)
    tag.Position = UDim2.new(1, -40, 0, 0)
    tag.BackgroundTransparency = 1
    tag.Text = tagText
    tag.Font = Enum.Font.Code
    tag.TextSize = 9
    tag.TextXAlignment = Enum.TextXAlignment.Right
    tag.ZIndex = 14
    BindTheme(tag, "TextColor3", statusKey)

    local tLbl = Instance.new("TextLabel", hdr)
    tLbl.Size = UDim2.new(1, -60, 1, 0)
    tLbl.Position = UDim2.new(0, 18, 0, 0)
    tLbl.BackgroundTransparency = 1
    tLbl.Text = tostring(title or "Notice")
    tLbl.Font = Enum.Font.GothamBold
    tLbl.TextSize = 11
    tLbl.TextTruncate = Enum.TextTruncate.AtEnd
    tLbl.TextXAlignment = Enum.TextXAlignment.Left
    tLbl.ZIndex = 14
    BindTheme(tLbl, "TextColor3", "Text")

    if hasMsg then
        local div = Instance.new("Frame", card)
        div.Size = UDim2.new(1, 0, 0, 1)
        div.Position = UDim2.new(0, 0, 0, 24)
        div.BorderSizePixel = 0
        div.ZIndex = 13
        BindTheme(div, "BackgroundColor3", "Border")

        local mLbl = Instance.new("TextLabel", card)
        mLbl.Size = UDim2.new(1, -16, 0, 22)
        mLbl.Position = UDim2.new(0, 8, 0, 27)
        mLbl.BackgroundTransparency = 1
        mLbl.Text = msgText
        mLbl.Font = Enum.Font.Gotham
        mLbl.TextSize = 10
        mLbl.TextTruncate = Enum.TextTruncate.AtEnd
        mLbl.TextXAlignment = Enum.TextXAlignment.Left
        mLbl.TextYAlignment = Enum.TextYAlignment.Center
        mLbl.ZIndex = 13
        BindTheme(mLbl, "TextColor3", "TextMuted")
    end

    if cardStroke then
        card.MouseEnter:Connect(function()
            Tween(cardStroke, {Color = Library.Theme[statusKey] or Library.Theme.Accent}, 0.12)
        end)
        card.MouseLeave:Connect(function()
            Tween(cardStroke, {Color = Library.Theme.Border}, 0.12)
        end)
    end

    Tween(card, {Position = UDim2.new(0, 0, 0, 0)}, 0.18, Enum.EasingStyle.Quart)
    Tween(timerFill, {Size = UDim2.new(0, 0, 1, 0)}, duration, Enum.EasingStyle.Linear)

    local gone = false
    local function Dismiss()
        if gone then return end
        gone = true
        for i = #NotifyQueue, 1, -1 do
            if NotifyQueue[i] == Dismiss then table.remove(NotifyQueue, i) break end
        end
        if not wrap or not wrap.Parent then return end
        local t1 = Tween(card, {Position = UDim2.new(0, 260, 0, 0)}, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        if t1 then t1.Completed:Wait() end
        local t2 = Tween(wrap, {Size = UDim2.new(1, 0, 0, 0)}, 0.12)
        if t2 then t2.Completed:Wait() end
        if wrap and wrap.Parent then wrap:Destroy() end
    end

    table.insert(NotifyQueue, Dismiss)
    while #NotifyQueue > 4 do
        local old = table.remove(NotifyQueue, 1)
        if old then task.spawn(old) end
    end

    card.MouseButton1Click:Connect(function() task.spawn(Dismiss) end)
    task.delay(duration, Dismiss)
end

--// ========================================================================= //--
--// OPTIONAL MINIMAL IMGUI CORNER WATERMARK
--// ========================================================================= //--
function Library:Watermark(brandText)
    if Library._WatermarkGui and Library._WatermarkGui.Parent then
        Library._WatermarkGui:Destroy()
    end
    local gui = TrackGui(Instance.new("ScreenGui"))
    gui.Name = "RedOnyx_Watermark"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 450
    gui.Enabled = Library.Settings.Watermark
    gui.Parent = GetSafeParent()
    Library._WatermarkGui = gui

    local bar = Instance.new("Frame", gui)
    bar.Position = UDim2.new(0, 12, 0, 12)
    bar.Size = UDim2.new(0, 210, 0, 24)
    bar.BackgroundTransparency = 0.06
    bar.ZIndex = 5
    BindTheme(bar, "BackgroundColor3", "Window")
    MakeCorner(bar, 4)
    MakeStroke(bar, 1, "Border")

    local topAccent = Instance.new("Frame", bar)
    topAccent.Size = UDim2.new(1, 0, 0, 2)
    topAccent.BorderSizePixel = 0
    topAccent.ZIndex = 6
    BindTheme(topAccent, "BackgroundColor3", "Accent")

    local lbl = Instance.new("TextLabel", bar)
    lbl.Size = UDim2.new(1, -14, 1, 0)
    lbl.Position = UDim2.new(0, 7, 0, 1)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Code
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = brandText or "RedOnyx"
    lbl.ZIndex = 6
    BindTheme(lbl, "TextColor3", "Text")

    MakeDraggable(bar, bar)

    local acc, frames = 0, 0
    TrackConn(RunService.RenderStepped:Connect(function(dt)
        if not gui or not gui.Parent then return end
        gui.Enabled = Library.Settings.Watermark
        if not gui.Enabled then return end
        frames = frames + 1
        acc = acc + dt
        if acc >= 0.4 then
            local fps = math.floor(frames / acc + 0.5)
            frames, acc = 0, 0
            local ping = 0
            pcall(function()
                local raw = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
                ping = math.floor(tonumber(raw:match("%d+")) or 0)
            end)
            lbl.Text = string.format("%s | %d fps | %dms | %s", brandText or "RedOnyx", fps, ping, os.date("%H:%M"))
            bar.Size = UDim2.new(0, math.max(150, lbl.TextBounds.X + 16), 0, 24)
        end
    end))
end

--// ========================================================================= //--
--// ========================================================================= //--
--// OPTIONAL IMGUI KEYBIND LIST HUD (Handcrafted Mini-Window)
--// ========================================================================= //--
function Library:InitKeybindList()
    if Library._KeybindGui and Library._KeybindGui.Parent then
        Library._KeybindGui.Enabled = Library.Settings.KeybindList
        return
    end
    local gui = TrackGui(Instance.new("ScreenGui"))
    gui.Name = "RedOnyx_KeybindList"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 455
    gui.Enabled = Library.Settings.KeybindList
    gui.Parent = GetSafeParent()
    Library._KeybindGui = gui

    local panel = Instance.new("Frame", gui)
    panel.Name = "KeybindPanel"
    panel.Position = UDim2.new(0, 12, 0, 44)
    panel.Size = UDim2.new(0, 196, 0, 26)
    panel.AutomaticSize = Enum.AutomaticSize.Y
    panel.BackgroundTransparency = 0.04
    panel.ClipsDescendants = true
    panel.ZIndex = 5
    BindTheme(panel, "BackgroundColor3", "Window")
    MakeCorner(panel, 4)
    MakeStroke(panel, 1, "Border")

    local topLine = Instance.new("Frame", panel)
    topLine.Size = UDim2.new(1, 0, 0, 2)
    topLine.BorderSizePixel = 0
    topLine.ZIndex = 8
    BindTheme(topLine, "BackgroundColor3", "Accent")

    local head = Instance.new("Frame", panel)
    head.Size = UDim2.new(1, 0, 0, 22)
    head.Position = UDim2.new(0, 0, 0, 2)
    head.BorderSizePixel = 0
    head.ZIndex = 6
    BindTheme(head, "BackgroundColor3", "Header")

    local dot = Instance.new("Frame", head)
    dot.Size = UDim2.new(0, 5, 0, 5)
    dot.Position = UDim2.new(0, 8, 0.5, -2)
    dot.BorderSizePixel = 0
    dot.ZIndex = 7
    BindTheme(dot, "BackgroundColor3", "Accent")
    MakeCorner(dot, 1)

    local title = Instance.new("TextLabel", head)
    title.Size = UDim2.new(1, -56, 1, 0)
    title.Position = UDim2.new(0, 18, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "KEYBINDS"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 10
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 7
    BindTheme(title, "TextColor3", "Text")

    local hudTag = Instance.new("TextLabel", head)
    hudTag.Size = UDim2.new(0, 32, 1, 0)
    hudTag.Position = UDim2.new(1, -38, 0, 0)
    hudTag.BackgroundTransparency = 1
    hudTag.Text = "HUD"
    hudTag.Font = Enum.Font.Code
    hudTag.TextSize = 9
    hudTag.TextXAlignment = Enum.TextXAlignment.Right
    hudTag.ZIndex = 7
    BindTheme(hudTag, "TextColor3", "Accent")

    local div = Instance.new("Frame", panel)
    div.Size = UDim2.new(1, 0, 0, 1)
    div.Position = UDim2.new(0, 0, 0, 24)
    div.BorderSizePixel = 0
    div.ZIndex = 6
    BindTheme(div, "BackgroundColor3", "Border")

    local list = Instance.new("Frame", panel)
    list.Name = "List"
    list.Size = UDim2.new(1, 0, 0, 0)
    list.Position = UDim2.new(0, 0, 0, 25)
    list.AutomaticSize = Enum.AutomaticSize.Y
    list.BackgroundTransparency = 1
    list.ZIndex = 6
    local lay = Instance.new("UIListLayout", list)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Padding = UDim.new(0, 3)
    local pad = Instance.new("UIPadding", list)
    pad.PaddingTop = UDim.new(0, 5)
    pad.PaddingBottom = UDim.new(0, 6)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)

    Library._KeybindListContainer = list
    MakeDraggable(head, panel)

    function Library:RefreshKeybindList()
        if not Library._KeybindGui or not Library._KeybindGui.Parent then return end
        Library._KeybindGui.Enabled = Library.Settings.KeybindList
        if not Library._KeybindListContainer then return end
        for _, c in ipairs(Library._KeybindListContainer:GetChildren()) do
            if c:IsA("Frame") or c:IsA("TextLabel") then c:Destroy() end
        end
        local count = 0
        for _, entry in ipairs(Library._KeybindRegistry) do
            count = count + 1
            local r = Instance.new("Frame", Library._KeybindListContainer)
            r.LayoutOrder = count
            r.Size = UDim2.new(1, 0, 0, 16)
            r.BackgroundTransparency = 1
            r.ZIndex = 7

            local n = Instance.new("TextLabel", r)
            n.Size = UDim2.new(1, -64, 1, 0)
            n.BackgroundTransparency = 1
            n.Text = tostring(entry.Title)
            n.Font = Enum.Font.Gotham
            n.TextSize = 10
            n.TextTruncate = Enum.TextTruncate.AtEnd
            n.TextXAlignment = Enum.TextXAlignment.Left
            n.ZIndex = 8
            BindTheme(n, "TextColor3", "TextMuted")

            local k = Instance.new("TextLabel", r)
            k.Size = UDim2.new(0, 60, 1, 0)
            k.Position = UDim2.new(1, -60, 0, 0)
            k.BackgroundTransparency = 1
            k.Text = "[" .. tostring(entry.Key) .. "]"
            k.Font = Enum.Font.Code
            k.TextSize = 10
            k.TextXAlignment = Enum.TextXAlignment.Right
            k.ZIndex = 8
            BindTheme(k, "TextColor3", "Accent")
        end
        if count == 0 then
            local empty = Instance.new("TextLabel", Library._KeybindListContainer)
            empty.Size = UDim2.new(1, 0, 0, 16)
            empty.BackgroundTransparency = 1
            empty.Text = "Нет активных биндов"
            empty.Font = Enum.Font.Code
            empty.TextSize = 10
            empty.TextXAlignment = Enum.TextXAlignment.Left
            empty.ZIndex = 7
            BindTheme(empty, "TextColor3", "TextDim")
        end
    end

    Library:RefreshKeybindList()
end

--// HANDCRAFTED IMGUI LOADING SCREEN (Precision Matte Boot Loader)
--// ========================================================================= //--
function Library:LoadingScreen(cfg)
    cfg = cfg or {}
    local titleL   = cfg.TitleLeft or "RED"
    local titleR   = cfg.TitleRight or "ONYX"
    local version  = cfg.Version or "v6.1"
    local subtitle = cfg.Subtitle or "IMGUI INTERFACE ENGINE"
    local steps    = cfg.Steps or {
        { Text = "Инициализация модулей UI...",  Delay = 0.34 },
        { Text = "Загрузка иконок и тем...",     Delay = 0.32 },
        { Text = "Калибровка под устройство...", Delay = 0.28 },
        { Text = "Запуск интерфейса...",         Delay = 0.24 }
    }
    local onComplete = cfg.OnComplete or function() end

    DetectDevice()

    local gui = TrackGui(Instance.new("ScreenGui"))
    gui.Name = "RedOnyx_Loader"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 900
    gui.Parent = GetSafeParent()

    -- Subtle matte backdrop
    local scrim = Instance.new("Frame", gui)
    scrim.Size = UDim2.new(1, 0, 1, 0)
    scrim.BackgroundColor3 = Color3.fromRGB(6, 6, 8)
    scrim.BackgroundTransparency = 1
    scrim.BorderSizePixel = 0
    scrim.ZIndex = 1

    local vp = GetViewport()
    local cardW = (Library.Device.Type == "Phone" and Library.Device.IsPortrait) and math.min(300, vp.X - 28) or 348
    local cardH = 158

    local wrap = Instance.new("Frame", gui)
    wrap.AnchorPoint = Vector2.new(0.5, 0.5)
    wrap.Position = UDim2.new(0.5, 0, 0.5, 14)
    wrap.Size = UDim2.new(0, cardW, 0, cardH)
    wrap.BackgroundTransparency = 1
    wrap.ZIndex = 5

    local wrapScale = Instance.new("UIScale", wrap)
    wrapScale.Scale = 0.96

    AddSubtleShadow(wrap, 6)

    local card = Instance.new("Frame", wrap)
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundTransparency = 0.02
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.ZIndex = 6
    BindTheme(card, "BackgroundColor3", "Window")
    MakeCorner(card, 6)
    MakeStroke(card, 1, "Border")

    -- Top hairline accent bar (draws smoothly from 0 -> 100%)
    local topAccent = Instance.new("Frame", card)
    topAccent.Size = UDim2.new(0, 0, 0, 2)
    topAccent.BorderSizePixel = 0
    topAccent.ZIndex = 10
    BindTheme(topAccent, "BackgroundColor3", "Accent")

    -- Header strip (34px)
    local head = Instance.new("Frame", card)
    head.Size = UDim2.new(1, 0, 0, 34)
    head.Position = UDim2.new(0, 0, 0, 2)
    head.BorderSizePixel = 0
    head.ZIndex = 7
    BindTheme(head, "BackgroundColor3", "Header")

    local headLine = Instance.new("Frame", head)
    headLine.Size = UDim2.new(1, 0, 0, 1)
    headLine.Position = UDim2.new(0, 0, 1, -1)
    headLine.BorderSizePixel = 0
    BindTheme(headLine, "BackgroundColor3", "Border")

    local dot = Instance.new("Frame", head)
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.Position = UDim2.new(0, 12, 0.5, -3)
    dot.BorderSizePixel = 0
    dot.ZIndex = 8
    BindTheme(dot, "BackgroundColor3", "Accent")
    MakeCorner(dot, 2)

    local brandRow = Instance.new("Frame", head)
    brandRow.Size = UDim2.new(0.6, 0, 1, 0)
    brandRow.Position = UDim2.new(0, 24, 0, 0)
    brandRow.BackgroundTransparency = 1
    brandRow.ZIndex = 8
    local bLay = Instance.new("UIListLayout", brandRow)
    bLay.FillDirection = Enum.FillDirection.Horizontal
    bLay.VerticalAlignment = Enum.VerticalAlignment.Center
    bLay.Padding = UDim.new(0, 1)

    local bl = Instance.new("TextLabel", brandRow)
    bl.Size = UDim2.new(0, 0, 1, 0)
    bl.AutomaticSize = Enum.AutomaticSize.X
    bl.BackgroundTransparency = 1
    bl.Text = titleL
    bl.Font = Enum.Font.GothamBold
    bl.TextSize = 13
    bl.ZIndex = 8
    BindTheme(bl, "TextColor3", "Text")

    local br = Instance.new("TextLabel", brandRow)
    br.Size = UDim2.new(0, 0, 1, 0)
    br.AutomaticSize = Enum.AutomaticSize.X
    br.BackgroundTransparency = 1
    br.Text = titleR
    br.Font = Enum.Font.GothamBold
    br.TextSize = 13
    br.ZIndex = 8
    BindTheme(br, "TextColor3", "Accent")

    local verLbl = Instance.new("TextLabel", head)
    verLbl.Size = UDim2.new(0.38, -12, 1, 0)
    verLbl.Position = UDim2.new(0.62, 0, 0, 0)
    verLbl.BackgroundTransparency = 1
    verLbl.Text = version .. " • BOOT"
    verLbl.Font = Enum.Font.Code
    verLbl.TextSize = 10
    verLbl.TextXAlignment = Enum.TextXAlignment.Right
    verLbl.ZIndex = 8
    BindTheme(verLbl, "TextColor3", "TextDim")

    -- Body
    local subLbl = Instance.new("TextLabel", card)
    subLbl.Size = UDim2.new(1, -28, 0, 14)
    subLbl.Position = UDim2.new(0, 14, 0, 48)
    subLbl.BackgroundTransparency = 1
    subLbl.Text = subtitle
    subLbl.Font = Enum.Font.Code
    subLbl.TextSize = 10
    subLbl.TextXAlignment = Enum.TextXAlignment.Left
    subLbl.ZIndex = 7
    BindTheme(subLbl, "TextColor3", "TextDim")

    local stepLbl = Instance.new("TextLabel", card)
    stepLbl.Size = UDim2.new(1, -76, 0, 18)
    stepLbl.Position = UDim2.new(0, 14, 0, 68)
    stepLbl.BackgroundTransparency = 1
    stepLbl.Text = "Подготовка..."
    stepLbl.Font = Enum.Font.GothamMedium
    stepLbl.TextSize = 12
    stepLbl.TextTruncate = Enum.TextTruncate.AtEnd
    stepLbl.TextXAlignment = Enum.TextXAlignment.Left
    stepLbl.ZIndex = 7
    BindTheme(stepLbl, "TextColor3", "Text")

    local pctLbl = Instance.new("TextLabel", card)
    pctLbl.Size = UDim2.new(0, 56, 0, 18)
    pctLbl.Position = UDim2.new(1, -70, 0, 68)
    pctLbl.BackgroundTransparency = 1
    pctLbl.Text = "0%"
    pctLbl.Font = Enum.Font.Code
    pctLbl.TextSize = 12
    pctLbl.TextXAlignment = Enum.TextXAlignment.Right
    pctLbl.ZIndex = 7
    BindTheme(pctLbl, "TextColor3", "Accent")

    -- Precision Progress Track
    local track = Instance.new("Frame", card)
    track.Size = UDim2.new(1, -28, 0, 6)
    track.Position = UDim2.new(0, 14, 0, 96)
    track.BorderSizePixel = 0
    track.ClipsDescendants = true
    track.ZIndex = 7
    BindTheme(track, "BackgroundColor3", "Control")
    MakeCorner(track, 3)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BorderSizePixel = 0
    fill.ClipsDescendants = true
    fill.ZIndex = 8
    BindTheme(fill, "BackgroundColor3", "Accent")
    MakeCorner(fill, 3)

    -- Subtle sheen scanning across the fill
    local glint = Instance.new("Frame", fill)
    glint.Size = UDim2.new(0, 42, 1, 0)
    glint.Position = UDim2.new(-0.3, 0, 0, 0)
    glint.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    glint.BackgroundTransparency = 0.65
    glint.BorderSizePixel = 0
    glint.ZIndex = 9
    local gg = Instance.new("UIGradient", glint)
    gg.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    })

    -- Footer log strip
    local foot = Instance.new("Frame", card)
    foot.Size = UDim2.new(1, 0, 0, 26)
    foot.Position = UDim2.new(0, 0, 1, -26)
    foot.BorderSizePixel = 0
    foot.ZIndex = 7
    BindTheme(foot, "BackgroundColor3", "PanelHeader")

    local footLine = Instance.new("Frame", foot)
    footLine.Size = UDim2.new(1, 0, 0, 1)
    footLine.BorderSizePixel = 0
    BindTheme(footLine, "BackgroundColor3", "Border")

    local footLeft = Instance.new("TextLabel", foot)
    footLeft.Size = UDim2.new(0.65, -14, 1, 0)
    footLeft.Position = UDim2.new(0, 14, 0, 0)
    footLeft.BackgroundTransparency = 1
    footLeft.Text = "[00/" .. string.format("%02d", #steps) .. "] standby"
    footLeft.Font = Enum.Font.Code
    footLeft.TextSize = 10
    footLeft.TextXAlignment = Enum.TextXAlignment.Left
    footLeft.ZIndex = 8
    BindTheme(footLeft, "TextColor3", "TextDim")

    local footRight = Instance.new("TextLabel", foot)
    footRight.Size = UDim2.new(0.35, -14, 1, 0)
    footRight.Position = UDim2.new(0.65, 0, 0, 0)
    footRight.BackgroundTransparency = 1
    footRight.Text = Library.Device.Type
    footRight.Font = Enum.Font.Code
    footRight.TextSize = 10
    footRight.TextXAlignment = Enum.TextXAlignment.Right
    footRight.ZIndex = 8
    BindTheme(footRight, "TextColor3", "TextMuted")

    -- Entrance Animation
    Tween(scrim, {BackgroundTransparency = 0.45}, 0.22, Enum.EasingStyle.Quad)
    Tween(wrap, {Position = UDim2.new(0.5, 0, 0.5, 0)}, 0.26, Enum.EasingStyle.Quart)
    Tween(wrapScale, {Scale = 1.0}, 0.26, Enum.EasingStyle.Quart)
    Tween(topAccent, {Size = UDim2.new(1, 0, 0, 2)}, 0.42, Enum.EasingStyle.Quart)

    -- Scanner loop
    local alive = true
    task.spawn(function()
        while alive and glint and glint.Parent do
            glint.Position = UDim2.new(-0.35, 0, 0, 0)
            local t = Tween(glint, {Position = UDim2.new(1.15, 0, 0, 0)}, 0.85, Enum.EasingStyle.Sine)
            if t then t.Completed:Wait() else task.wait(0.85) end
            task.wait(0.18)
        end
    end)

    -- Step Sequence
    task.spawn(function()
        task.wait(0.18)
        local total = math.max(#steps, 1)
        for i, st in ipairs(steps) do
            if not gui or not gui.Parent then alive = false return end
            local txt = type(st) == "table" and (st.Text or "Loading...") or tostring(st)
            local dly = type(st) == "table" and (st.Delay or 0.30) or 0.30
            local frac = i / total
            stepLbl.Text = txt
            pctLbl.Text = tostring(math.floor(frac * 100 + 0.5)) .. "%"
            footLeft.Text = string.format("[%02d/%02d] ok", i, total)
            Tween(fill, {Size = UDim2.new(frac, 0, 1, 0)}, math.max(dly * 0.78, 0.14), Enum.EasingStyle.Quart)
            PlaySound("slider")
            task.wait(dly)
        end
        alive = false
        PlaySound("notify")
        task.wait(0.14)

        -- Clean Exit
        Tween(scrim, {BackgroundTransparency = 1}, 0.20, Enum.EasingStyle.Quad)
        Tween(wrap, {Position = UDim2.new(0.5, 0, 0.5, -12)}, 0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Tween(wrapScale, {Scale = 0.95}, 0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.22)
        if gui and gui.Parent then gui:Destroy() end
        pcall(onComplete)
    end)
end

--// ========================================================================= //--
--// HANDCRAFTED IMGUI PASSWORD / KEY GATE (AuthScreen)
--// ========================================================================= //--
function Library:AuthScreen(cfg)
    cfg = cfg or {}
    local titleL      = cfg.TitleLeft or "RED"
    local titleR      = cfg.TitleRight or "ONYX"
    local heading     = cfg.Title or "Доступ к интерфейсу"
    local subtitle    = cfg.Subtitle or "Введите пароль или ключ для продолжения"
    local placeholder = cfg.Placeholder or "Введите пароль..."
    local hint        = cfg.Hint
    local keyLink     = cfg.KeyLink
    local saveKey     = (cfg.SaveKey ~= false)
    local saveFile    = cfg.SaveFile or "RedOnyx_SavedKey.txt"
    local showClose   = (cfg.ShowClose ~= false)
    local onSuccess   = cfg.OnSuccess or function() end
    local onCancel    = cfg.OnCancel or function() end

    -- Build password checker
    local validSet = {}
    if type(cfg.Password) == "string" and cfg.Password ~= "" then
        validSet[cfg.Password] = true
    end
    if type(cfg.Passwords) == "table" then
        for _, p in ipairs(cfg.Passwords) do
            validSet[tostring(p)] = true
        end
    end
    if next(validSet) == nil and type(cfg.Validator) ~= "function" then
        validSet["redonyx"] = true
    end

    local function CheckKey(input)
        input = tostring(input or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if input == "" then return false, "Введите пароль" end
        if type(cfg.Validator) == "function" then
            local ok, res, errMsg = pcall(cfg.Validator, input)
            if ok and res == true then return true, "Доступ разрешён" end
            return false, tostring(errMsg or "Неверный пароль")
        end
        if validSet[input] then
            return true, "Доступ разрешён"
        end
        return false, "Неверный пароль"
    end

    -- Auto-login if saved key is valid (unless cfg.SkipAutoLogin is true, e.g. manual preview)
    if saveKey and not cfg.SkipAutoLogin and isfile and readfile then
        local ok, saved = pcall(function()
            if isfile(saveFile) then return readfile(saveFile) end
            return nil
        end)
        if ok and type(saved) == "string" and saved ~= "" then
            local valid = CheckKey(saved)
            if valid then
                task.defer(function() pcall(onSuccess, saved) end)
                return
            end
        end
    end

    DetectDevice()

    local gui = TrackGui(Instance.new("ScreenGui"))
    gui.Name = "RedOnyx_Auth"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 910
    gui.Parent = GetSafeParent()

    local scrim = Instance.new("Frame", gui)
    scrim.Size = UDim2.new(1, 0, 1, 0)
    scrim.BackgroundColor3 = Color3.fromRGB(6, 6, 8)
    scrim.BackgroundTransparency = 1
    scrim.BorderSizePixel = 0
    scrim.ZIndex = 1

    local vp = GetViewport()
    local cardW = (Library.Device.Type == "Phone" and Library.Device.IsPortrait) and math.min(310, vp.X - 24) or 360
    local hasHint = (hint ~= nil and hint ~= "")
    local cardH = saveKey and 222 or 194

    local wrap = Instance.new("Frame", gui)
    wrap.AnchorPoint = Vector2.new(0.5, 0.5)
    wrap.Position = UDim2.new(0.5, 0, 0.5, 16)
    wrap.Size = UDim2.new(0, cardW, 0, cardH)
    wrap.BackgroundTransparency = 1
    wrap.ZIndex = 5

    local wrapScale = Instance.new("UIScale", wrap)
    wrapScale.Scale = 0.95

    AddSubtleShadow(wrap, 6)

    local card = Instance.new("Frame", wrap)
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundTransparency = 0.02
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.ZIndex = 6
    BindTheme(card, "BackgroundColor3", "Window")
    MakeCorner(card, 6)
    local cardStroke = MakeStroke(card, 1, "Border")

    -- Top crimson accent line
    local topAccent = Instance.new("Frame", card)
    topAccent.Size = UDim2.new(0, 0, 0, 2)
    topAccent.BorderSizePixel = 0
    topAccent.ZIndex = 10
    BindTheme(topAccent, "BackgroundColor3", "Accent")

    -- Header Bar (34px)
    local head = Instance.new("Frame", card)
    head.Size = UDim2.new(1, 0, 0, 34)
    head.Position = UDim2.new(0, 0, 0, 2)
    head.BorderSizePixel = 0
    head.ZIndex = 7
    BindTheme(head, "BackgroundColor3", "Header")

    local headLine = Instance.new("Frame", head)
    headLine.Size = UDim2.new(1, 0, 0, 1)
    headLine.Position = UDim2.new(0, 0, 1, -1)
    headLine.BorderSizePixel = 0
    BindTheme(headLine, "BackgroundColor3", "Border")

    local dot = Instance.new("Frame", head)
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.Position = UDim2.new(0, 12, 0.5, -3)
    dot.BorderSizePixel = 0
    dot.ZIndex = 8
    BindTheme(dot, "BackgroundColor3", "Accent")
    MakeCorner(dot, 2)

    local brandRow = Instance.new("Frame", head)
    brandRow.Size = UDim2.new(0.55, 0, 1, 0)
    brandRow.Position = UDim2.new(0, 24, 0, 0)
    brandRow.BackgroundTransparency = 1
    brandRow.ZIndex = 8
    local bLay = Instance.new("UIListLayout", brandRow)
    bLay.FillDirection = Enum.FillDirection.Horizontal
    bLay.VerticalAlignment = Enum.VerticalAlignment.Center
    bLay.Padding = UDim.new(0, 1)

    local bl = Instance.new("TextLabel", brandRow)
    bl.Size = UDim2.new(0, 0, 1, 0)
    bl.AutomaticSize = Enum.AutomaticSize.X
    bl.BackgroundTransparency = 1
    bl.Text = titleL
    bl.Font = Enum.Font.GothamBold
    bl.TextSize = 13
    bl.ZIndex = 8
    BindTheme(bl, "TextColor3", "Text")

    local br = Instance.new("TextLabel", brandRow)
    br.Size = UDim2.new(0, 0, 1, 0)
    br.AutomaticSize = Enum.AutomaticSize.X
    br.BackgroundTransparency = 1
    br.Text = titleR
    br.Font = Enum.Font.GothamBold
    br.TextSize = 13
    br.ZIndex = 8
    BindTheme(br, "TextColor3", "Accent")

    local badge = Instance.new("TextLabel", head)
    badge.Size = UDim2.new(0, 50, 1, 0)
    badge.Position = UDim2.new(1, showClose and -84 or -62, 0, 0)
    badge.BackgroundTransparency = 1
    badge.Text = "AUTH"
    badge.Font = Enum.Font.Code
    badge.TextSize = 10
    badge.TextXAlignment = Enum.TextXAlignment.Right
    badge.ZIndex = 8
    BindTheme(badge, "TextColor3", "TextDim")

    local function CloseAuth(afterFn)
        Tween(scrim, {BackgroundTransparency = 1}, 0.18, Enum.EasingStyle.Quad)
        Tween(wrap, {Position = UDim2.new(0.5, 0, 0.5, -14)}, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Tween(wrapScale, {Scale = 0.94}, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(0.20, function()
            if gui and gui.Parent then gui:Destroy() end
            if afterFn then pcall(afterFn) end
        end)
    end

    if showClose then
        local closeBtn = Instance.new("TextButton", head)
        closeBtn.Size = UDim2.new(0, 22, 0, 22)
        closeBtn.Position = UDim2.new(1, -29, 0.5, -11)
        closeBtn.Text = "×"
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 14
        closeBtn.AutoButtonColor = false
        closeBtn.ZIndex = 9
        BindTheme(closeBtn, "BackgroundColor3", "Control")
        BindTheme(closeBtn, "TextColor3", "TextMuted")
        MakeCorner(closeBtn, 4)
        MakeStroke(closeBtn, 1, "Border")
        AttachPressAnim(closeBtn)
        closeBtn.MouseButton1Click:Connect(function()
            PlaySound("click")
            CloseAuth(onCancel)
        end)
    end

    MakeDraggable(head, wrap)

    -- Body Container
    local body = Instance.new("Frame", card)
    body.Size = UDim2.new(1, -28, 1, -48)
    body.Position = UDim2.new(0, 14, 0, 44)
    body.BackgroundTransparency = 1
    body.ZIndex = 7

    local bodyLay = Instance.new("UIListLayout", body)
    bodyLay.SortOrder = Enum.SortOrder.LayoutOrder
    bodyLay.Padding = UDim.new(0, 8)

    -- Title & Subtitle
    local titleBlock = Instance.new("Frame", body)
    titleBlock.LayoutOrder = 1
    titleBlock.Size = UDim2.new(1, 0, 0, 32)
    titleBlock.BackgroundTransparency = 1

    local hLbl = Instance.new("TextLabel", titleBlock)
    hLbl.Size = UDim2.new(1, 0, 0, 16)
    hLbl.BackgroundTransparency = 1
    hLbl.Text = heading
    hLbl.Font = Enum.Font.GothamBold
    hLbl.TextSize = 13
    hLbl.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(hLbl, "TextColor3", "Text")

    local sLbl = Instance.new("TextLabel", titleBlock)
    sLbl.Size = UDim2.new(1, 0, 0, 14)
    sLbl.Position = UDim2.new(0, 0, 0, 18)
    sLbl.BackgroundTransparency = 1
    sLbl.Text = subtitle
    sLbl.Font = Enum.Font.Gotham
    sLbl.TextSize = 10
    sLbl.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(sLbl, "TextColor3", "TextMuted")

    -- Password Input Box (with lock icon + eye reveal)
    local inpWrap = Instance.new("Frame", body)
    inpWrap.LayoutOrder = 2
    inpWrap.Size = UDim2.new(1, 0, 0, 32)
    BindTheme(inpWrap, "BackgroundColor3", "Control")
    MakeCorner(inpWrap, 5)
    local inpStroke = MakeStroke(inpWrap, 1, "Border")

    local lockIco = Instance.new("ImageLabel", inpWrap)
    lockIco.Size = UDim2.new(0, 13, 0, 13)
    lockIco.Position = UDim2.new(0, 10, 0.5, -6)
    lockIco.BackgroundTransparency = 1
    lockIco.Image = ResolveIcon("lock")
    BindTheme(lockIco, "ImageColor3", "TextMuted")

    local rawPass = ""
    local masked = true

    local passBox = Instance.new("TextBox", inpWrap)
    passBox.Size = UDim2.new(1, -60, 1, 0)
    passBox.Position = UDim2.new(0, 30, 0, 0)
    passBox.BackgroundTransparency = 1
    passBox.Text = ""
    passBox.PlaceholderText = placeholder
    passBox.Font = Enum.Font.Code
    passBox.TextSize = 12
    passBox.TextXAlignment = Enum.TextXAlignment.Left
    passBox.ClearTextOnFocus = false
    BindTheme(passBox, "TextColor3", "Text")
    BindTheme(passBox, "PlaceholderColor3", "TextDim")

    local eyeBtn = Instance.new("TextButton", inpWrap)
    eyeBtn.Size = UDim2.new(0, 28, 1, 0)
    eyeBtn.Position = UDim2.new(1, -28, 0, 0)
    eyeBtn.BackgroundTransparency = 1
    eyeBtn.Text = ""

    local eyeIco = Instance.new("ImageLabel", eyeBtn)
    eyeIco.Size = UDim2.new(0, 13, 0, 13)
    eyeIco.Position = UDim2.new(0.5, -6, 0.5, -6)
    eyeIco.BackgroundTransparency = 1
    eyeIco.Image = ResolveIcon("eye-off")
    BindTheme(eyeIco, "ImageColor3", "TextMuted")

    eyeBtn.MouseButton1Click:Connect(function()
        PlaySound("click")
        masked = not masked
        eyeIco.Image = ResolveIcon(masked and "eye-off" or "eye")
        passBox.Text = masked and string.rep("•", #rawPass) or rawPass
    end)

    passBox.Focused:Connect(function()
        Tween(inpStroke, {Color = Library.Theme.Accent}, 0.14)
        Tween(lockIco, {ImageColor3 = Library.Theme.Accent}, 0.14)
        if masked then passBox.Text = rawPass end
    end)

    -- Status / Error line (monospace)
    local statusLbl = Instance.new("TextLabel", body)
    statusLbl.LayoutOrder = 3
    statusLbl.Size = UDim2.new(1, 0, 0, 14)
    statusLbl.BackgroundTransparency = 1
    statusLbl.Text = hasHint and tostring(hint) or "Готов к проверке"
    statusLbl.Font = Enum.Font.Code
    statusLbl.TextSize = 10
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(statusLbl, "TextColor3", "TextDim")

    -- Optional Remember Checkbox
    local rememberOn = saveKey
    if saveKey then
        local remBtn = Instance.new("TextButton", body)
        remBtn.LayoutOrder = 4
        remBtn.Size = UDim2.new(1, 0, 0, 20)
        remBtn.BackgroundTransparency = 1
        remBtn.Text = ""
        remBtn.AutoButtonColor = false

        local ckBox = Instance.new("Frame", remBtn)
        ckBox.Size = UDim2.new(0, 14, 0, 14)
        ckBox.Position = UDim2.new(0, 0, 0.5, -7)
        ckBox.BorderSizePixel = 0
        MakeCorner(ckBox, 3)
        local ckStroke = MakeStroke(ckBox, 1, "Accent")
        BindTheme(ckBox, "BackgroundColor3", "Accent")

        local ckIco = Instance.new("ImageLabel", ckBox)
        ckIco.Size = UDim2.new(0, 9, 0, 9)
        ckIco.Position = UDim2.new(0.5, -4, 0.5, -4)
        ckIco.BackgroundTransparency = 1
        ckIco.Image = ResolveIcon("check")
        ckIco.ImageColor3 = ContrastOnColor(Library.Theme.Accent)

        local remLbl = Instance.new("TextLabel", remBtn)
        remLbl.Size = UDim2.new(1, -22, 1, 0)
        remLbl.Position = UDim2.new(0, 21, 0, 0)
        remLbl.BackgroundTransparency = 1
        remLbl.Text = "Запомнить пароль"
        remLbl.Font = Enum.Font.GothamMedium
        remLbl.TextSize = 11
        remLbl.TextXAlignment = Enum.TextXAlignment.Left
        BindTheme(remLbl, "TextColor3", "TextMuted")

        remBtn.MouseButton1Click:Connect(function()
            PlaySound("toggle")
            rememberOn = not rememberOn
            ckIco.Visible = rememberOn
            Tween(ckBox, {BackgroundColor3 = rememberOn and Library.Theme.Accent or Library.Theme.Control}, 0.14)
            Tween(ckStroke, {Color = rememberOn and Library.Theme.Accent or Library.Theme.Border}, 0.14)
        end)
    end

    -- Action Buttons Row
    local btnRow = Instance.new("Frame", body)
    btnRow.LayoutOrder = 5
    btnRow.Size = UDim2.new(1, 0, 0, 30)
    btnRow.BackgroundTransparency = 1
    local btnLay = Instance.new("UIListLayout", btnRow)
    btnLay.FillDirection = Enum.FillDirection.Horizontal
    btnLay.Padding = UDim.new(0, 6)

    local hasLink = (keyLink ~= nil and keyLink ~= "")

    local loginBtn = Instance.new("TextButton", btnRow)
    loginBtn.Size = hasLink and UDim2.new(0.60, -3, 1, 0) or UDim2.new(1, 0, 1, 0)
    loginBtn.Text = ""
    loginBtn.AutoButtonColor = false
    BindTheme(loginBtn, "BackgroundColor3", "Accent")
    MakeCorner(loginBtn, 5)
    MakeStroke(loginBtn, 1, "Accent")
    AttachPressAnim(loginBtn)

    local loginInner = Instance.new("Frame", loginBtn)
    loginInner.Size = UDim2.new(1, 0, 1, 0)
    loginInner.BackgroundTransparency = 1
    local ll = Instance.new("UIListLayout", loginInner)
    ll.FillDirection = Enum.FillDirection.Horizontal
    ll.HorizontalAlignment = Enum.HorizontalAlignment.Center
    ll.VerticalAlignment = Enum.VerticalAlignment.Center
    ll.Padding = UDim.new(0, 6)

    local loginIco = Instance.new("ImageLabel", loginInner)
    loginIco.Size = UDim2.new(0, 12, 0, 12)
    loginIco.BackgroundTransparency = 1
    loginIco.Image = ResolveIcon("log-in")
    loginIco.ImageColor3 = ContrastOnColor(Library.Theme.Accent)

    local loginLbl = Instance.new("TextLabel", loginInner)
    loginLbl.Size = UDim2.new(0, 0, 1, 0)
    loginLbl.AutomaticSize = Enum.AutomaticSize.X
    loginLbl.BackgroundTransparency = 1
    loginLbl.Text = "Войти"
    loginLbl.Font = Enum.Font.GothamBold
    loginLbl.TextSize = 11
    loginLbl.TextColor3 = ContrastOnColor(Library.Theme.Accent)

    if hasLink then
        local keyBtn = Instance.new("TextButton", btnRow)
        keyBtn.Size = UDim2.new(0.40, -3, 1, 0)
        keyBtn.Text = ""
        keyBtn.AutoButtonColor = false
        BindTheme(keyBtn, "BackgroundColor3", "Control")
        MakeCorner(keyBtn, 5)
        MakeStroke(keyBtn, 1, "Border")
        AttachPressAnim(keyBtn)

        local ki = Instance.new("Frame", keyBtn)
        ki.Size = UDim2.new(1, 0, 1, 0)
        ki.BackgroundTransparency = 1
        local kl = Instance.new("UIListLayout", ki)
        kl.FillDirection = Enum.FillDirection.Horizontal
        kl.HorizontalAlignment = Enum.HorizontalAlignment.Center
        kl.VerticalAlignment = Enum.VerticalAlignment.Center
        kl.Padding = UDim.new(0, 5)

        local kic = Instance.new("ImageLabel", ki)
        kic.Size = UDim2.new(0, 12, 0, 12)
        kic.BackgroundTransparency = 1
        kic.Image = ResolveIcon("key-round")
        BindTheme(kic, "ImageColor3", "TextMuted")

        local ktx = Instance.new("TextLabel", ki)
        ktx.Size = UDim2.new(0, 0, 1, 0)
        ktx.AutomaticSize = Enum.AutomaticSize.X
        ktx.BackgroundTransparency = 1
        ktx.Text = "Ключ"
        ktx.Font = Enum.Font.GothamBold
        ktx.TextSize = 11
        BindTheme(ktx, "TextColor3", "Text")

        keyBtn.MouseButton1Click:Connect(function()
            PlaySound("click")
            if setclipboard then pcall(setclipboard, tostring(keyLink)) end
            statusLbl.Text = "Ссылка скопирована в буфер обмена"
            statusLbl.TextColor3 = Library.Theme.Accent
            Library:Notify("Key Link", "Ссылка скопирована", 2.0, "info")
        end)
    end

    -- Micro-shake animation on wrong password
    local busy = false
    local function ShakeCard()
        local base = wrap.Position
        for _, dx in ipairs({-7, 7, -5, 5, -2, 0}) do
            local t = Tween(wrap, {Position = UDim2.new(base.X.Scale, base.X.Offset + dx, base.Y.Scale, base.Y.Offset)}, 0.04, Enum.EasingStyle.Sine)
            if t then t.Completed:Wait() else task.wait(0.04) end
        end
    end

    local function Submit()
        if busy then return end
        local ok, msg = CheckKey(rawPass)
        if ok then
            busy = true
            PlaySound("notify")
            statusLbl.Text = msg
            statusLbl.TextColor3 = Library.Theme.Success
            loginIco.Image = ResolveIcon("check")
            loginLbl.Text = "Успешно"
            Tween(inpStroke, {Color = Library.Theme.Success}, 0.16)
            Tween(cardStroke, {Color = Library.Theme.Success}, 0.16)
            Tween(lockIco, {ImageColor3 = Library.Theme.Success}, 0.16)
            if saveKey and rememberOn and writefile then
                pcall(writefile, saveFile, rawPass)
            end
            task.delay(0.32, function()
                CloseAuth(function() onSuccess(rawPass) end)
            end)
        else
            PlaySound("error")
            statusLbl.Text = msg
            statusLbl.TextColor3 = Library.Theme.Danger
            Tween(inpStroke, {Color = Library.Theme.Danger}, 0.12)
            Tween(lockIco, {ImageColor3 = Library.Theme.Danger}, 0.12)
            task.spawn(ShakeCard)
        end
    end

    passBox.FocusLost:Connect(function(enterPressed)
        rawPass = passBox.Text
        if masked then passBox.Text = string.rep("•", #rawPass) end
        Tween(inpStroke, {Color = Library.Theme.Border}, 0.14)
        Tween(lockIco, {ImageColor3 = Library.Theme.TextMuted}, 0.14)
        if enterPressed then Submit() end
    end)

    loginBtn.MouseButton1Click:Connect(function()
        if passBox:IsFocused() then rawPass = passBox.Text end
        Submit()
    end)

    -- Entrance Animation
    Tween(scrim, {BackgroundTransparency = 0.45}, 0.22, Enum.EasingStyle.Quad)
    Tween(wrap, {Position = UDim2.new(0.5, 0, 0.5, 0)}, 0.26, Enum.EasingStyle.Quart)
    Tween(wrapScale, {Scale = 1.0}, 0.26, Enum.EasingStyle.Quart)
    Tween(topAccent, {Size = UDim2.new(1, 0, 0, 2)}, 0.40, Enum.EasingStyle.Quart)
end

--// ========================================================================= //--
--// MAIN IMGUI WINDOW
--// ========================================================================= //--
function Library:Window(Config)
    if type(Config) == "string" then Config = {Title = Config} end
    Config = Config or {}
    local TitleLeft  = Config.TitleLeft or "RED"
    local TitleRight = Config.TitleRight or "ONYX"
    local VersionStr = Config.Version or "v6.0"

    DetectDevice()

    local ScreenGui = TrackGui(Instance.new("ScreenGui"))
    ScreenGui.Name = "RedOnyx_ImGui_v6"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.IgnoreGuiInset = false
    ScreenGui.Parent = GetSafeParent()

    Library:InitNotifications()

    local PopupScrim = Instance.new("TextButton", ScreenGui)
    PopupScrim.Name = "PopupScrim"
    PopupScrim.Size = UDim2.new(1, 0, 1, 0)
    PopupScrim.BackgroundTransparency = 1
    PopupScrim.Text = ""
    PopupScrim.AutoButtonColor = false
    PopupScrim.Visible = false
    PopupScrim.ZIndex = 190
    PopupScrim.MouseButton1Click:Connect(function()
        if Library.IsDraggingControl or (os.clock() - (Library._LastDragEndClock or 0) < 0.28) then
            return
        end
        CloseActivePopup()
        PopupScrim.Visible = false
    end)

    local MainWrapper = Instance.new("Frame", ScreenGui)
    MainWrapper.Name = "MainWrapper"
    MainWrapper.AnchorPoint = Vector2.new(0.5, 0.5)
    MainWrapper.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainWrapper.Size = UDim2.new(0, 620, 0, 390)
    MainWrapper.BackgroundTransparency = 1
    MainWrapper.ZIndex = 5

    local MainScale = Instance.new("UIScale", MainWrapper)
    MainScale.Scale = Library.Settings.UIScale

    AddSubtleShadow(MainWrapper, 10)

    local Main = Instance.new("Frame", MainWrapper)
    Main.Name = "Main"
    Main.Size = UDim2.new(1, 0, 1, 0)
    Main.BackgroundTransparency = 0.06
    Main.BorderSizePixel = 0
    Main.ClipsDescendants = true
    Main.ZIndex = 6
    BindTheme(Main, "BackgroundColor3", "Window")
    MakeCorner(Main, 10)

    -- Subtle Obsidian Glass Vertical Depth Gradient
    local MainGrad = Instance.new("UIGradient", Main)
    MainGrad.Rotation = 90
    local function SyncMainGrad()
        local w = Library.Theme.Window
        MainGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.0, BlendColor(w, Library.Theme.Accent, 0.05)),
            ColorSequenceKeypoint.new(0.35, w),
            ColorSequenceKeypoint.new(1.0, ShiftColor(w, 0.78))
        })
    end
    SyncMainGrad()

    -- Thin Neon Perimeter Border with Slow Rotating Specular Glint
    local MainStroke = Instance.new("UIStroke", Main)
    MainStroke.Thickness = 1.4
    MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MainStroke.Color = Color3.new(1, 1, 1)
    local BorderGlint = Instance.new("UIGradient", MainStroke)
    BorderGlint.Rotation = 35
    local function SyncBorderGlint()
        local acc = Library.Theme.Accent
        local brd = Library.Theme.Border
        local warm = ShiftColor(acc, 1.18)
        local deep = BlendColor(brd, acc, 0.22)
        BorderGlint.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, deep),
            ColorSequenceKeypoint.new(0.22, warm),
            ColorSequenceKeypoint.new(0.42, deep),
            ColorSequenceKeypoint.new(0.72, acc),
            ColorSequenceKeypoint.new(1.00, deep)
        })
    end
    SyncBorderGlint()
    Library:OnThemeChanged(function()
        SyncMainGrad()
        SyncBorderGlint()
    end)

    -- Subtle Ambient Ember Particles (ultra-lightweight, behind panels)
    local ParticleLayer = Instance.new("Frame", Main)
    ParticleLayer.Name = "AmbientEmbers"
    ParticleLayer.Size = UDim2.new(1, 0, 1, 0)
    ParticleLayer.BackgroundTransparency = 1
    ParticleLayer.ClipsDescendants = true
    ParticleLayer.ZIndex = 6

    local embers = {}
    for i = 1, 8 do
        local dot = Instance.new("Frame", ParticleLayer)
        local sz = (i % 3 == 0) and 3 or 2
        dot.Size = UDim2.new(0, sz, 0, sz)
        dot.BorderSizePixel = 0
        dot.BackgroundTransparency = 0.62 + (i % 3) * 0.08
        dot.ZIndex = 6
        BindTheme(dot, "BackgroundColor3", "Accent")
        MakeCorner(dot, sz)
        local x0 = ((i * 13) % 92 + 4) / 100
        local y0 = ((i * 29) % 88 + 6) / 100
        dot.Position = UDim2.new(x0, 0, y0, 0)
        table.insert(embers, {
            Obj = dot,
            X = x0,
            Y = y0,
            Speed = 0.028 + (i % 4) * 0.011,
            Phase = i * 1.15
        })
    end

    -- Top Specular Accent Hairline (inset so top corners stay cleanly rounded)
    local MainTopAccent = Instance.new("Frame", Main)
    MainTopAccent.Name = "TopAccent"
    MainTopAccent.Size = UDim2.new(1, -20, 0, 2)
    MainTopAccent.Position = UDim2.new(0, 10, 0, 0)
    MainTopAccent.BorderSizePixel = 0
    MainTopAccent.ZIndex = 24
    BindTheme(MainTopAccent, "BackgroundColor3", "Accent")
    MakeCorner(MainTopAccent, 1)
    local TopAccentGrad = Instance.new("UIGradient", MainTopAccent)
    TopAccentGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.0, 0.85),
        NumberSequenceKeypoint.new(0.20, 0.08),
        NumberSequenceKeypoint.new(0.5, 0.0),
        NumberSequenceKeypoint.new(0.80, 0.08),
        NumberSequenceKeypoint.new(1.0, 0.85)
    })

    --// TOP HEADER BAR (42px — Fiery Brand | Volumetric Glass Tabs | Search | Minimize) //--
    local Header = Instance.new("Frame", Main)
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 42)
    Header.Position = UDim2.new(0, 0, 0, 0)
    Header.BackgroundTransparency = 0.14
    Header.BorderSizePixel = 0
    Header.ZIndex = 12
    BindTheme(Header, "BackgroundColor3", "Header")
    MakeCorner(Header, 10)

    local HeaderMask = Instance.new("Frame", Header)
    HeaderMask.Size = UDim2.new(1, 0, 0, 10)
    HeaderMask.Position = UDim2.new(0, 0, 1, -10)
    HeaderMask.BackgroundTransparency = 0.14
    HeaderMask.BorderSizePixel = 0
    HeaderMask.ZIndex = 12
    BindTheme(HeaderMask, "BackgroundColor3", "Header")

    local HeaderLine = Instance.new("Frame", Header)
    HeaderLine.Size = UDim2.new(1, 0, 0, 1)
    HeaderLine.Position = UDim2.new(0, 0, 1, -1)
    HeaderLine.BorderSizePixel = 0
    HeaderLine.ZIndex = 13
    BindTheme(HeaderLine, "BackgroundColor3", "Border")

    -- Brand Emblem (Fiery Badge + REDONYX)
    local BrandFrame = Instance.new("Frame", Header)
    BrandFrame.Size = UDim2.new(0, 108, 1, 0)
    BrandFrame.Position = UDim2.new(0, 9, 0, 0)
    BrandFrame.BackgroundTransparency = 1
    BrandFrame.ZIndex = 14

    local BrandLay = Instance.new("UIListLayout", BrandFrame)
    BrandLay.FillDirection = Enum.FillDirection.Horizontal
    BrandLay.VerticalAlignment = Enum.VerticalAlignment.Center
    BrandLay.Padding = UDim.new(0, 1)

    local EmblemBox = Instance.new("Frame", BrandFrame)
    EmblemBox.Size = UDim2.new(0, 20, 0, 20)
    EmblemBox.BackgroundTransparency = 0.18
    EmblemBox.BorderSizePixel = 0
    EmblemBox.ZIndex = 15
    BindTheme(EmblemBox, "BackgroundColor3", "Control")
    MakeCorner(EmblemBox, 5)
    MakeStroke(EmblemBox, 1, "Accent", 0.22)

    local EmblemIco = Instance.new("ImageLabel", EmblemBox)
    EmblemIco.Size = UDim2.new(0, 13, 0, 13)
    EmblemIco.Position = UDim2.new(0.5, -6, 0.5, -6)
    EmblemIco.BackgroundTransparency = 1
    EmblemIco.Image = ResolveIcon("flame")
    EmblemIco.ZIndex = 16
    BindTheme(EmblemIco, "ImageColor3", "Accent")

    local BrandSpacer = Instance.new("Frame", BrandFrame)
    BrandSpacer.Size = UDim2.new(0, 6, 1, 0)
    BrandSpacer.BackgroundTransparency = 1

    local BrandL = Instance.new("TextLabel", BrandFrame)
    BrandL.Size = UDim2.new(0, 0, 1, 0)
    BrandL.AutomaticSize = Enum.AutomaticSize.X
    BrandL.BackgroundTransparency = 1
    BrandL.Text = TitleLeft
    BrandL.Font = Enum.Font.GothamBold
    BrandL.TextSize = 13
    BrandL.ZIndex = 15
    BindTheme(BrandL, "TextColor3", "Text")

    local BrandR = Instance.new("TextLabel", BrandFrame)
    BrandR.Size = UDim2.new(0, 0, 1, 0)
    BrandR.AutomaticSize = Enum.AutomaticSize.X
    BrandR.BackgroundTransparency = 1
    BrandR.Text = TitleRight
    BrandR.Font = Enum.Font.GothamBold
    BrandR.TextSize = 13
    BrandR.ZIndex = 15
    BindTheme(BrandR, "TextColor3", "Accent")

    local BrandSep = Instance.new("Frame", Header)
    BrandSep.Size = UDim2.new(0, 1, 0, 18)
    BrandSep.Position = UDim2.new(0, 114, 0.5, -9)
    BrandSep.BorderSizePixel = 0
    BrandSep.ZIndex = 14
    BindTheme(BrandSep, "BackgroundColor3", "Border")

    -- Horizontal Tab Strip with Volumetric Glass Tabs & Bottom Glow
    local TabStrip = Instance.new("ScrollingFrame", Header)
    TabStrip.Name = "TabStrip"
    TabStrip.Size = UDim2.new(1, -186, 1, 0)
    TabStrip.Position = UDim2.new(0, 122, 0, 0)
    TabStrip.BackgroundTransparency = 1
    TabStrip.BorderSizePixel = 0
    TabStrip.ScrollBarThickness = 0
    TabStrip.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabStrip.AutomaticCanvasSize = Enum.AutomaticSize.X
    TabStrip.ScrollingDirection = Enum.ScrollingDirection.X
    TabStrip.ZIndex = 14

    local TabItemsHolder = Instance.new("Frame", TabStrip)
    TabItemsHolder.Size = UDim2.new(0, 0, 1, 0)
    TabItemsHolder.AutomaticSize = Enum.AutomaticSize.X
    TabItemsHolder.BackgroundTransparency = 1
    TabItemsHolder.ZIndex = 15

    local TabStripLay = Instance.new("UIListLayout", TabItemsHolder)
    TabStripLay.SortOrder = Enum.SortOrder.LayoutOrder
    TabStripLay.FillDirection = Enum.FillDirection.Horizontal
    TabStripLay.VerticalAlignment = Enum.VerticalAlignment.Center
    TabStripLay.Padding = UDim.new(0, 4)

    -- Gliding Accent Underline with Subtle Upward Glow Bloom
    local TabIndicator = Instance.new("Frame", TabStrip)
    TabIndicator.Name = "TabIndicator"
    TabIndicator.Size = UDim2.new(0, 40, 0, 2)
    TabIndicator.Position = UDim2.new(0, 4, 1, -2)
    TabIndicator.BorderSizePixel = 0
    TabIndicator.ZIndex = 19
    BindTheme(TabIndicator, "BackgroundColor3", "Accent")
    MakeCorner(TabIndicator, 1)

    local TabGlow = Instance.new("Frame", TabIndicator)
    TabGlow.Size = UDim2.new(1, 8, 0, 8)
    TabGlow.Position = UDim2.new(0, -4, 0, -6)
    TabGlow.BackgroundTransparency = 0.72
    TabGlow.BorderSizePixel = 0
    TabGlow.ZIndex = 18
    BindTheme(TabGlow, "BackgroundColor3", "Accent")
    local tgGrad = Instance.new("UIGradient", TabGlow)
    tgGrad.Rotation = -90
    tgGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.0, 0.25),
        NumberSequenceKeypoint.new(1.0, 1.0)
    })

    -- Right Header Buttons (Search + Minimize)
    local HeaderRight = Instance.new("Frame", Header)
    HeaderRight.AnchorPoint = Vector2.new(1, 0.5)
    HeaderRight.Position = UDim2.new(1, -8, 0.5, 0)
    HeaderRight.Size = UDim2.new(0, 54, 0, 24)
    HeaderRight.BackgroundTransparency = 1
    HeaderRight.ZIndex = 14

    local HRLay = Instance.new("UIListLayout", HeaderRight)
    HRLay.FillDirection = Enum.FillDirection.Horizontal
    HRLay.HorizontalAlignment = Enum.HorizontalAlignment.Right
    HRLay.VerticalAlignment = Enum.VerticalAlignment.Center
    HRLay.Padding = UDim.new(0, 4)

    local function MakeHeaderBtn(iconName)
        local b = Instance.new("TextButton", HeaderRight)
        b.Size = UDim2.new(0, 24, 0, 24)
        b.Text = ""
        b.AutoButtonColor = false
        b.ZIndex = 15
        BindTheme(b, "BackgroundColor3", "Control")
        MakeCorner(b, 4)
        MakeStroke(b, 1, "Border")
        AttachPressAnim(b)

        local ic = Instance.new("ImageLabel", b)
        ic.Size = UDim2.new(0, 12, 0, 12)
        ic.Position = UDim2.new(0.5, -6, 0.5, -6)
        ic.BackgroundTransparency = 1
        ic.Image = ResolveIcon(iconName)
        ic.ZIndex = 16
        BindTheme(ic, "ImageColor3", "TextMuted")

        b.MouseEnter:Connect(function()
            Tween(b, {BackgroundColor3 = Library.Theme.ControlHover}, 0.12)
            Tween(ic, {ImageColor3 = Library.Theme.Text}, 0.12)
        end)
        b.MouseLeave:Connect(function()
            Tween(b, {BackgroundColor3 = Library.Theme.Control}, 0.12)
            Tween(ic, {ImageColor3 = Library.Theme.TextMuted}, 0.12)
        end)
        return b, ic
    end

    local SearchToggleBtn = MakeHeaderBtn("search")
    local MinBtn = MakeHeaderBtn("minus")

    -- Inline Search Bar
    local SearchBarFrame = Instance.new("Frame", Header)
    SearchBarFrame.Size = UDim2.new(1, -186, 0, 24)
    SearchBarFrame.Position = UDim2.new(0, 122, 0.5, -12)
    SearchBarFrame.Visible = false
    SearchBarFrame.ZIndex = 18
    BindTheme(SearchBarFrame, "BackgroundColor3", "Control")
    MakeCorner(SearchBarFrame, 4)
    MakeStroke(SearchBarFrame, 1, "Accent")

    local SearchBox = Instance.new("TextBox", SearchBarFrame)
    SearchBox.Size = UDim2.new(1, -28, 1, 0)
    SearchBox.Position = UDim2.new(0, 8, 0, 0)
    SearchBox.BackgroundTransparency = 1
    SearchBox.PlaceholderText = "Поиск элементов..."
    SearchBox.Text = ""
    SearchBox.Font = Enum.Font.GothamMedium
    SearchBox.TextSize = 11
    SearchBox.TextXAlignment = Enum.TextXAlignment.Left
    SearchBox.ClearTextOnFocus = false
    SearchBox.ZIndex = 19
    BindTheme(SearchBox, "TextColor3", "Text")
    BindTheme(SearchBox, "PlaceholderColor3", "TextDim")

    local SearchClose = Instance.new("TextButton", SearchBarFrame)
    SearchClose.Size = UDim2.new(0, 22, 1, 0)
    SearchClose.Position = UDim2.new(1, -22, 0, 0)
    SearchClose.BackgroundTransparency = 1
    SearchClose.Text = "×"
    SearchClose.Font = Enum.Font.GothamBold
    SearchClose.TextSize = 14
    SearchClose.ZIndex = 19
    BindTheme(SearchClose, "TextColor3", "TextMuted")

    --// BODY & FOOTER //--
    local Body = Instance.new("Frame", Main)
    Body.Name = "Body"
    Body.Size = UDim2.new(1, 0, 1, -64)
    Body.Position = UDim2.new(0, 0, 0, 42)
    Body.BackgroundTransparency = 1
    Body.ZIndex = 7

    local SearchOverlay = Instance.new("ScrollingFrame", Body)
    SearchOverlay.Name = "SearchOverlay"
    SearchOverlay.Size = UDim2.new(1, -16, 1, -12)
    SearchOverlay.Position = UDim2.new(0, 8, 0, 6)
    SearchOverlay.Visible = false
    SearchOverlay.BorderSizePixel = 0
    SearchOverlay.ScrollBarThickness = 2
    SearchOverlay.AutomaticCanvasSize = Enum.AutomaticSize.Y
    SearchOverlay.CanvasSize = UDim2.new(0, 0, 0, 0)
    SearchOverlay.ZIndex = 40
    BindTheme(SearchOverlay, "BackgroundColor3", "Window")
    BindTheme(SearchOverlay, "ScrollBarImageColor3", "Accent")

    local SOLay = Instance.new("UIListLayout", SearchOverlay)
    SOLay.Padding = UDim.new(0, 4)

    -- Compact ImGui Footer (22px, rounded bottom corners matching Main)
    local Footer = Instance.new("Frame", Main)
    Footer.Name = "Footer"
    Footer.Size = UDim2.new(1, 0, 0, 22)
    Footer.Position = UDim2.new(0, 0, 1, -22)
    Footer.BackgroundTransparency = 0.14
    Footer.BorderSizePixel = 0
    Footer.ZIndex = 12
    BindTheme(Footer, "BackgroundColor3", "Header")
    MakeCorner(Footer, 10)

    local FooterMask = Instance.new("Frame", Footer)
    FooterMask.Size = UDim2.new(1, 0, 0, 10)
    FooterMask.Position = UDim2.new(0, 0, 0, 0)
    FooterMask.BackgroundTransparency = 0.14
    FooterMask.BorderSizePixel = 0
    FooterMask.ZIndex = 12
    BindTheme(FooterMask, "BackgroundColor3", "Header")

    local FooterLine = Instance.new("Frame", Footer)
    FooterLine.Size = UDim2.new(1, 0, 0, 1)
    FooterLine.BorderSizePixel = 0
    FooterLine.ZIndex = 13
    BindTheme(FooterLine, "BackgroundColor3", "Border")

    local FooterLeft = Instance.new("TextLabel", Footer)
    FooterLeft.Size = UDim2.new(0.62, -10, 1, 0)
    FooterLeft.Position = UDim2.new(0, 10, 0, 0)
    FooterLeft.BackgroundTransparency = 1
    FooterLeft.Font = Enum.Font.Code
    FooterLeft.TextSize = 10
    FooterLeft.TextXAlignment = Enum.TextXAlignment.Left
    FooterLeft.TextTruncate = Enum.TextTruncate.AtEnd
    FooterLeft.Text = (Player and Player.Name or "User") .. " • UI Ready"
    FooterLeft.ZIndex = 13
    BindTheme(FooterLeft, "TextColor3", "TextMuted")

    local FooterRight = Instance.new("TextLabel", Footer)
    FooterRight.Size = UDim2.new(0.38, -22, 1, 0)
    FooterRight.Position = UDim2.new(0.62, 0, 0, 0)
    FooterRight.BackgroundTransparency = 1
    FooterRight.Font = Enum.Font.Code
    FooterRight.TextSize = 10
    FooterRight.TextXAlignment = Enum.TextXAlignment.Right
    FooterRight.Text = VersionStr .. " • " .. Library.Device.Type
    FooterRight.ZIndex = 13
    BindTheme(FooterRight, "TextColor3", "TextDim")

    local fAcc, fCnt, animT = 0, 0, 0
    TrackConn(RunService.RenderStepped:Connect(function(dt)
        if not MainWrapper or not MainWrapper.Parent or not MainWrapper.Visible then return end
        if Library.Settings.Animations then
            animT = animT + dt
            BorderGlint.Rotation = (BorderGlint.Rotation + dt * 24) % 360
            ParticleLayer.Visible = true
            for _, e in ipairs(embers) do
                e.Y = e.Y - dt * e.Speed
                if e.Y < -0.04 then e.Y = 1.04 end
                local drift = math.sin(animT * 1.1 + e.Phase) * 0.012
                e.Obj.Position = UDim2.new(math.clamp(e.X + drift, 0.02, 0.98), 0, e.Y, 0)
            end
        else
            ParticleLayer.Visible = false
        end
        fCnt = fCnt + 1
        fAcc = fAcc + dt
        if fAcc >= 0.5 then
            local fps = math.floor(fCnt / fAcc + 0.5)
            fCnt, fAcc = 0, 0
            local ping = 0
            pcall(function()
                local raw = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
                ping = math.floor(tonumber(raw:match("%d+")) or 0)
            end)
            FooterLeft.Text = string.format("%s • %d fps • %dms", Library.CurrentThemeName, fps, ping)
            FooterRight.Text = VersionStr .. " • " .. Library.Device.Type
        end
    end))

    -- Bottom-Right Resize Grip (PC & Tablet)
    local Resizer = Instance.new("TextButton", Main)
    Resizer.Name = "Resizer"
    Resizer.Size = UDim2.new(0, 18, 0, 18)
    Resizer.AnchorPoint = Vector2.new(1, 1)
    Resizer.Position = UDim2.new(1, 0, 1, 0)
    Resizer.BackgroundTransparency = 1
    Resizer.Text = "◢"
    Resizer.Font = Enum.Font.Gotham
    Resizer.TextSize = 9
    Resizer.ZIndex = 20
    BindTheme(Resizer, "TextColor3", "TextDim")

    --// RESPONSIVE LAYOUT CONTROLLER //--
    local SubPageUpdaters = {}

    local function ApplyLayout(resetSize)
        local dev = DetectDevice()
        local vp = GetViewport()
        local insetY = 0
        pcall(function()
            local tl = GuiService:GetGuiInset()
            insetY = tl.Y
        end)
        local usableH = math.max(220, vp.Y - insetY)
        local sc = math.clamp(tonumber(Library.Settings.UIScale) or 1.0, 0.70, 1.30)
        MainScale.Scale = sc

        if resetSize then
            local w, h
            if dev.Type == "Phone" then
                if dev.IsPortrait then
                    w = math.clamp(math.floor((vp.X / sc) * 0.92), 290, 420)
                    h = math.clamp(math.floor((usableH / sc) * 0.72), 320, 520)
                else
                    w = math.clamp(math.floor((vp.X / sc) * 0.78), 470, 640)
                    h = math.clamp(math.floor((usableH / sc) * 0.85), 260, 360)
                end
            elseif dev.Type == "Tablet" then
                w = math.clamp(math.floor((vp.X / sc) * 0.74), 540, 700)
                h = math.clamp(math.floor((usableH / sc) * 0.76), 350, 470)
            else
                w = math.min(660, math.floor((vp.X - 40) / sc))
                h = math.min(450, math.floor((usableH - 60) / sc))
            end
            MainWrapper.Size = UDim2.new(0, math.max(290, w), 0, math.max(240, h))
            MainWrapper.Position = UDim2.new(0.5, 0, 0.5, 0)
        end

        Resizer.Visible = (dev.Type ~= "Phone")
        local curW = MainWrapper.Size.X.Offset
        for _, fn in ipairs(SubPageUpdaters) do
            pcall(fn, curW)
        end
        if ActiveTabObj then MoveTabIndicator(ActiveTabObj, true) end
    end

    table.insert(Library._LayoutCallbacks, ApplyLayout)
    ApplyLayout(true)
    if workspace.CurrentCamera then
        TrackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            ApplyLayout(true)
        end))
    end

    -- Resizer Drag
    local resizing = false
    local resStart, resSize, resInp = Vector2.new(), UDim2.new(), nil
    Resizer.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            resizing = true
            resStart = inp.Position
            resSize = MainWrapper.Size
            resInp = inp
            Library.IsDraggingControl = true
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then
                    resizing = false
                    resInp = nil
                    Library.IsDraggingControl = false
                end
            end)
        end
    end)
    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if resizing and (inp == resInp or inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local d = inp.Position - resStart
            local vp = GetViewport()
            local sc = math.max(MainScale.Scale, 0.5)
            local nw = math.clamp(resSize.X.Offset + d.X / sc, 310, (vp.X - 16) / sc)
            local nh = math.clamp(resSize.Y.Offset + d.Y / sc, 240, (vp.Y - 24) / sc)
            MainWrapper.Size = UDim2.new(0, nw, 0, nh)
            ApplyLayout(false)
        end
    end))

    MakeDraggable(Header, MainWrapper)

    --// MENU OPEN / CLOSE + COMPACT FLOATING TOGGLE BUTTON //--
    local function SetMenuOpen(state)
        Library._MenuOpen = state
        local sc = math.clamp(tonumber(Library.Settings.UIScale) or 1.0, 0.70, 1.30)
        if state then
            PlaySound("click")
            MainWrapper.Visible = true
            MainScale.Scale = sc * 0.92
            Tween(MainScale, {Scale = sc}, 0.22, Enum.EasingStyle.Back)
        else
            CloseActivePopup()
            PopupScrim.Visible = false
            Tween(MainScale, {Scale = sc * 0.92}, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(0.14, function()
                if not Library._MenuOpen and MainWrapper and MainWrapper.Parent then
                    MainWrapper.Visible = false
                end
            end)
        end
    end

    MinBtn.MouseButton1Click:Connect(function() SetMenuOpen(false) end)

    TrackConn(UserInputService.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.UserInputType == Enum.UserInputType.Keyboard then
            if inp.KeyCode == Library.Settings.ToggleKey then
                SetMenuOpen(not Library._MenuOpen)
            elseif inp.KeyCode == Enum.KeyCode.Escape then
                CloseActivePopup()
                PopupScrim.Visible = false
            end
        end
    end))

    local FloatBtn = Instance.new("TextButton", ScreenGui)
    FloatBtn.Name = "RedOnyxToggle"
    FloatBtn.Size = UDim2.new(0, 36, 0, 36)
    FloatBtn.Position = UDim2.new(0, 10, 0.16, 0)
    FloatBtn.BackgroundTransparency = 0.08
    FloatBtn.Text = ""
    FloatBtn.AutoButtonColor = false
    FloatBtn.ZIndex = 100
    BindTheme(FloatBtn, "BackgroundColor3", "Header")
    MakeCorner(FloatBtn, 8)
    MakeStroke(FloatBtn, 1.2, "Accent", 0.35)
    AttachPressAnim(FloatBtn)

    local FloatGlyph = Instance.new("TextLabel", FloatBtn)
    FloatGlyph.Size = UDim2.new(1, 0, 1, 0)
    FloatGlyph.BackgroundTransparency = 1
    FloatGlyph.Text = "RO"
    FloatGlyph.Font = Enum.Font.GothamBold
    FloatGlyph.TextSize = 12
    FloatGlyph.ZIndex = 101
    BindTheme(FloatGlyph, "TextColor3", "Accent")

    local floatIdle = 0
    local function ScheduleFloatIdle()
        floatIdle = floatIdle + 1
        local tok = floatIdle
        Tween(FloatBtn, {BackgroundTransparency = 0.08}, 0.14)
        task.delay(3.0, function()
            if tok == floatIdle and FloatBtn and FloatBtn.Parent then
                Tween(FloatBtn, {BackgroundTransparency = 0.42}, 0.30)
            end
        end)
    end
    ScheduleFloatIdle()

    local getFloatDrag = MakeDraggable(FloatBtn, FloatBtn, function(isDown, dist)
        if not isDown then
            ScheduleFloatIdle()
            if Library.Settings.EdgeSnapBtn and dist > 6 then
                local vp = GetViewport()
                local abs = FloatBtn.AbsolutePosition
                local sx = (abs.X + 18 < vp.X * 0.5) and 10 or (vp.X - 46)
                local sy = math.clamp(abs.Y, 44, math.max(44, vp.Y - 50))
                Tween(FloatBtn, {Position = UDim2.new(0, sx, 0, sy)}, 0.24, Enum.EasingStyle.Back)
            end
        end
    end)

    FloatBtn.MouseButton1Click:Connect(function()
        if getFloatDrag() > 6 then return end
        ScheduleFloatIdle()
        SetMenuOpen(not Library._MenuOpen)
    end)

    --// TABS REGISTRY, SLIDING INDICATOR & SEARCH //--
    local TabsList = {}
    local ActiveTabObj = nil

    local function MoveTabIndicator(td, instant)
        if not td or not td.Btn then return end
        local function ApplyPos()
            if not td.Btn or not td.Btn.Parent or not TabItemsHolder or not TabItemsHolder.Parent then return end
            local baseW = math.max(MainWrapper.Size.X.Offset, 1)
            local liveScale = (Main.AbsoluteSize.X > 10) and (Main.AbsoluteSize.X / baseW) or math.max(MainScale.Scale, 0.01)
            if liveScale <= 0.01 then liveScale = 1 end
            local x = (td.Btn.AbsolutePosition.X - TabItemsHolder.AbsolutePosition.X) / liveScale + 6
            local w = math.max(18, (td.Btn.AbsoluteSize.X / liveScale) - 12)
            Tween(TabIndicator, {
                Position = UDim2.new(0, math.floor(x + 0.5), 1, -2),
                Size = UDim2.new(0, math.floor(w + 0.5), 0, 2)
            }, instant and 0 or 0.20, Enum.EasingStyle.Quart)
        end
        task.defer(ApplyPos)
        if instant then
            task.delay(0.06, ApplyPos)
        end
    end

    TabItemsHolder:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if ActiveTabObj then MoveTabIndicator(ActiveTabObj, true) end
    end)
    MainScale:GetPropertyChangedSignal("Scale"):Connect(function()
        if ActiveTabObj then MoveTabIndicator(ActiveTabObj, true) end
    end)

    local function SelectTab(td, instant, keepPopup)
        local changed = (ActiveTabObj ~= td)
        if not keepPopup and changed then
            CloseActivePopup()
            PopupScrim.Visible = false
        end
        ActiveTabObj = td
        for _, entry in ipairs(TabsList) do
            local on = (entry == td)
            entry.Page.Visible = on
            if on and changed and not instant and Library.Settings.Animations then
                entry.Page.Position = UDim2.new(0, 0, 0, 6)
                Tween(entry.Page, {Position = UDim2.new(0, 0, 0, 0)}, 0.18, Enum.EasingStyle.Quart)
            elseif on then
                entry.Page.Position = UDim2.new(0, 0, 0, 0)
            end
            Tween(entry.Btn, {BackgroundTransparency = on and 0.32 or 0.78}, 0.16)
            if entry.Stroke then
                Tween(entry.Stroke, {
                    Color = on and Library.Theme.Accent or Library.Theme.Border,
                    Transparency = on and 0.38 or 0.65
                }, 0.16)
            end
            if entry.GlowGrad then
                entry.GlowGrad.Enabled = on
                if on then
                    entry.GlowGrad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.0, Library.Theme.Control),
                        ColorSequenceKeypoint.new(1.0, BlendColor(Library.Theme.Control, Library.Theme.Accent, 0.38))
                    })
                end
            end
            Tween(entry.Label, {TextColor3 = on and Library.Theme.Text or Library.Theme.TextMuted}, 0.16)
            if entry.Icon then
                Tween(entry.Icon, {ImageColor3 = on and Library.Theme.Accent or Library.Theme.TextMuted}, 0.16)
            end
        end
        MoveTabIndicator(td, instant)
    end

    Library:OnThemeChanged(function()
        if ActiveTabObj then SelectTab(ActiveTabObj, true, true) end
    end)

    local function CloseSearch()
        SearchBox.Text = ""
        SearchBarFrame.Visible = false
        TabStrip.Visible = true
        SearchOverlay.Visible = false
    end

    local function PopulateSearch(query)
        for _, c in ipairs(SearchOverlay:GetChildren()) do
            if c:IsA("TextButton") then c:Destroy() end
        end
        local q = (query or ""):lower()
        local count = 0
        for _, item in ipairs(Library.Registry) do
            if q == "" or string.find(item.Name:lower(), q, 1, true) then
                count = count + 1
                if count > 26 then break end
                local row = Instance.new("TextButton", SearchOverlay)
                row.Size = UDim2.new(1, -4, 0, 28)
                row.Text = ""
                row.AutoButtonColor = false
                row.ZIndex = 41
                BindTheme(row, "BackgroundColor3", "Panel")
                MakeCorner(row, 4)
                MakeStroke(row, 1, "Border")

                local lbl = Instance.new("TextLabel", row)
                lbl.Size = UDim2.new(1, -92, 1, 0)
                lbl.Position = UDim2.new(0, 10, 0, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = item.Name
                lbl.Font = Enum.Font.GothamMedium
                lbl.TextSize = 11
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.TextTruncate = Enum.TextTruncate.AtEnd
                lbl.ZIndex = 42
                BindTheme(lbl, "TextColor3", "Text")

                local tag = Instance.new("TextLabel", row)
                tag.Size = UDim2.new(0, 76, 1, 0)
                tag.Position = UDim2.new(1, -84, 0, 0)
                tag.BackgroundTransparency = 1
                tag.Text = item.Tab.Name
                tag.Font = Enum.Font.Code
                tag.TextSize = 10
                tag.TextXAlignment = Enum.TextXAlignment.Right
                tag.ZIndex = 42
                BindTheme(tag, "TextColor3", "TextDim")

                row.MouseEnter:Connect(function() Tween(row, {BackgroundColor3 = Library.Theme.ControlHover}, 0.10) end)
                row.MouseLeave:Connect(function() Tween(row, {BackgroundColor3 = Library.Theme.Panel}, 0.10) end)
                row.MouseButton1Click:Connect(function()
                    PlaySound("click")
                    CloseSearch()
                    SelectTab(item.Tab)
                    if item.SelectSub then item.SelectSub() end
                end)
            end
        end
    end

    SearchToggleBtn.MouseButton1Click:Connect(function()
        PlaySound("click")
        if SearchBarFrame.Visible then
            CloseSearch()
        else
            TabStrip.Visible = false
            SearchBarFrame.Visible = true
            SearchOverlay.Visible = true
            PopulateSearch("")
            task.defer(function() pcall(function() SearchBox:CaptureFocus() end) end)
        end
    end)
    SearchClose.MouseButton1Click:Connect(CloseSearch)
    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if SearchOverlay.Visible then PopulateSearch(SearchBox.Text) end
    end)

    --// WINDOW API //--
    local WindowAPI = {}

    function WindowAPI:Tab(Name, IconId)
        local btn = Instance.new("TextButton", TabItemsHolder)
        btn.Name = Name
        btn.LayoutOrder = #TabsList + 1
        btn.Size = UDim2.new(0, 0, 0, 28)
        btn.AutomaticSize = Enum.AutomaticSize.X
        btn.BackgroundTransparency = 0.78
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ZIndex = 15
        BindTheme(btn, "BackgroundColor3", "Control")
        MakeCorner(btn, 5)
        local btnStroke = MakeStroke(btn, 1, "Border", 0.65)
        local btnGrad = Instance.new("UIGradient", btn)
        btnGrad.Rotation = 90
        btnGrad.Enabled = false

        local inner = Instance.new("Frame", btn)
        inner.Size = UDim2.new(1, 0, 1, 0)
        inner.BackgroundTransparency = 1
        inner.ZIndex = 16
        local il = Instance.new("UIListLayout", inner)
        il.FillDirection = Enum.FillDirection.Horizontal
        il.VerticalAlignment = Enum.VerticalAlignment.Center
        il.Padding = UDim.new(0, 5)
        local ip = Instance.new("UIPadding", inner)
        ip.PaddingLeft = UDim.new(0, 9)
        ip.PaddingRight = UDim.new(0, 9)

        local ico = nil
        if IconId then
            ico = Instance.new("ImageLabel", inner)
            ico.Size = UDim2.new(0, 12, 0, 12)
            ico.BackgroundTransparency = 1
            ico.Image = ResolveIcon(IconId)
            ico.ZIndex = 17
        end

        local lbl = Instance.new("TextLabel", inner)
        lbl.Size = UDim2.new(0, 0, 1, 0)
        lbl.AutomaticSize = Enum.AutomaticSize.X
        lbl.BackgroundTransparency = 1
        lbl.Text = Name
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextSize = 11
        lbl.ZIndex = 17

        local page = Instance.new("Frame", Body)
        page.Name = Name .. "_Page"
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.ZIndex = 8

        -- Slim SubTab Bar (26px, visible when >= 2 explicit SubTabs)
        local subBar = Instance.new("Frame", page)
        subBar.Size = UDim2.new(1, 0, 0, 26)
        subBar.Visible = false
        subBar.BorderSizePixel = 0
        subBar.ZIndex = 9
        BindTheme(subBar, "BackgroundColor3", "Window")

        local subDiv = Instance.new("Frame", subBar)
        subDiv.Size = UDim2.new(1, 0, 0, 1)
        subDiv.Position = UDim2.new(0, 0, 1, -1)
        subDiv.BorderSizePixel = 0
        BindTheme(subDiv, "BackgroundColor3", "Border")

        local subStrip = Instance.new("ScrollingFrame", subBar)
        subStrip.Size = UDim2.new(1, -16, 1, 0)
        subStrip.Position = UDim2.new(0, 8, 0, 0)
        subStrip.BackgroundTransparency = 1
        subStrip.BorderSizePixel = 0
        subStrip.ScrollBarThickness = 0
        subStrip.CanvasSize = UDim2.new(0, 0, 0, 0)
        subStrip.AutomaticCanvasSize = Enum.AutomaticSize.X
        subStrip.ScrollingDirection = Enum.ScrollingDirection.X
        subStrip.ZIndex = 10

        local subLay = Instance.new("UIListLayout", subStrip)
        subLay.FillDirection = Enum.FillDirection.Horizontal
        subLay.VerticalAlignment = Enum.VerticalAlignment.Center
        subLay.Padding = UDim.new(0, 12)

        local contentArea = Instance.new("Frame", page)
        contentArea.Size = UDim2.new(1, 0, 1, 0)
        contentArea.Position = UDim2.new(0, 0, 0, 0)
        contentArea.BackgroundTransparency = 1
        contentArea.ZIndex = 9

        local tabObj = {
            Name = Name,
            Btn = btn,
            Stroke = btnStroke,
            GlowGrad = btnGrad,
            Label = lbl,
            Icon = ico,
            Page = page
        }
        table.insert(TabsList, tabObj)

        btn.MouseEnter:Connect(function()
            if ActiveTabObj ~= tabObj then
                Tween(btn, {BackgroundTransparency = 0.56}, 0.12)
                Tween(btnStroke, {Transparency = 0.45}, 0.12)
                Tween(lbl, {TextColor3 = Library.Theme.Text}, 0.12)
            end
        end)
        btn.MouseLeave:Connect(function()
            if ActiveTabObj ~= tabObj then
                Tween(btn, {BackgroundTransparency = 0.78}, 0.12)
                Tween(btnStroke, {Transparency = 0.65}, 0.12)
                Tween(lbl, {TextColor3 = Library.Theme.TextMuted}, 0.12)
            end
        end)
        btn.MouseButton1Click:Connect(function()
            PlaySound("click")
            SelectTab(tabObj, false)
        end)

        if #TabsList == 1 then
            SelectTab(tabObj, true)
        else
            lbl.TextColor3 = Library.Theme.TextMuted
            if ico then ico.ImageColor3 = Library.Theme.TextMuted end
        end

        local SubTabs = {}
        local ImplicitSub = nil
        local ExplicitCount = 0

        local function RefreshSubBar()
            local show = (ExplicitCount >= 2)
            subBar.Visible = show
            if show then
                contentArea.Position = UDim2.new(0, 0, 0, 26)
                contentArea.Size = UDim2.new(1, 0, 1, -26)
            else
                contentArea.Position = UDim2.new(0, 0, 0, 0)
                contentArea.Size = UDim2.new(1, 0, 1, 0)
            end
        end

        local function SelectSub(idx)
            for i, s in ipairs(SubTabs) do
                local on = (i == idx)
                s.Page.Visible = on
                s.Line.Visible = on
                Tween(s.Btn, {TextColor3 = on and Library.Theme.Accent or Library.Theme.TextMuted}, 0.14)
            end
        end

        Library:OnThemeChanged(function()
            for i, s in ipairs(SubTabs) do
                if s.Page.Visible then SelectSub(i) break end
            end
        end)

        local TabAPI = {}

        local function CreateSub(subName)
            local sBtn = Instance.new("TextButton", subStrip)
            sBtn.Size = UDim2.new(0, 0, 1, 0)
            sBtn.AutomaticSize = Enum.AutomaticSize.X
            sBtn.BackgroundTransparency = 1
            sBtn.Text = subName
            sBtn.Font = Enum.Font.GothamBold
            sBtn.TextSize = 11
            sBtn.AutoButtonColor = false
            sBtn.ZIndex = 11

            local sLine = Instance.new("Frame", sBtn)
            sLine.Size = UDim2.new(1, 0, 0, 2)
            sLine.Position = UDim2.new(0, 0, 1, -2)
            sLine.BorderSizePixel = 0
            sLine.Visible = false
            sLine.ZIndex = 12
            BindTheme(sLine, "BackgroundColor3", "Accent")

            local sPage = Instance.new("Frame", contentArea)
            sPage.Size = UDim2.new(1, 0, 1, 0)
            sPage.BackgroundTransparency = 1
            sPage.Visible = false
            sPage.ZIndex = 9

            local myIdx = #SubTabs + 1
            table.insert(SubTabs, {Name = subName, Btn = sBtn, Line = sLine, Page = sPage})
            sBtn.MouseButton1Click:Connect(function()
                PlaySound("click")
                SelectSub(myIdx)
            end)

            local function MakeScroll(name)
                local sf = Instance.new("ScrollingFrame", sPage)
                sf.Name = name
                sf.BackgroundTransparency = 1
                sf.BorderSizePixel = 0
                sf.ScrollBarThickness = 2
                sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
                sf.CanvasSize = UDim2.new(0, 0, 0, 0)
                BindTheme(sf, "ScrollBarImageColor3", "Accent")
                local l = Instance.new("UIListLayout", sf)
                l.SortOrder = Enum.SortOrder.LayoutOrder
                l.Padding = UDim.new(0, 8)
                local p = Instance.new("UIPadding", sf)
                p.PaddingTop = UDim.new(0, 8)
                p.PaddingBottom = UDim.new(0, 10)
                p.PaddingRight = UDim.new(0, 3)
                return sf
            end

            local SingleCol = MakeScroll("Single")
            SingleCol.Position = UDim2.new(0, 8, 0, 0)
            SingleCol.Size = UDim2.new(1, -16, 1, 0)
            SingleCol.Visible = false

            local LeftCol = MakeScroll("Left")
            LeftCol.Position = UDim2.new(0, 8, 0, 0)
            LeftCol.Size = UDim2.new(0.5, -12, 1, 0)

            local RightCol = MakeScroll("Right")
            RightCol.Position = UDim2.new(0.5, 4, 0, 0)
            RightCol.Size = UDim2.new(0.5, -12, 1, 0)

            local Boxes = {}
            local IsSingle = false

            local function UpdateCols(winW)
                local wantSingle = (winW < 450)
                if wantSingle == IsSingle and SingleCol.Visible == wantSingle then return end
                IsSingle = wantSingle
                SingleCol.Visible = wantSingle
                LeftCol.Visible = not wantSingle
                RightCol.Visible = not wantSingle
                for i, b in ipairs(Boxes) do
                    b.Frame.LayoutOrder = i
                    b.Frame.Parent = wantSingle and SingleCol or ((b.Side == "Right") and RightCol or LeftCol)
                end
            end

            table.insert(SubPageUpdaters, UpdateCols)
            UpdateCols(MainWrapper.Size.X.Offset)

            if myIdx == 1 then
                SelectSub(1)
            else
                sBtn.TextColor3 = Library.Theme.TextMuted
            end

            local SubAPI = {}

            --// SHARED CONTROLS BUILDER (Groupbox & CollapsingHeader) //--
            local function BuildBoxControls(Container)
                local function Register(itemName)
                    table.insert(Library.Registry, {
                        Name = tostring(itemName),
                        Tab = tabObj,
                        SelectSub = function() SelectSub(myIdx) end
                    })
                end

                local Box = {}

                --// 1. LABEL //--
                function Box:AddLabel(text)
                    local l = Instance.new("TextLabel", Container)
                    l.Size = UDim2.new(1, 0, 0, 0)
                    l.AutomaticSize = Enum.AutomaticSize.Y
                    l.BackgroundTransparency = 1
                    l.Text = tostring(text or "")
                    l.Font = Enum.Font.Gotham
                    l.TextSize = 11
                    l.TextWrapped = true
                    l.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(l, "TextColor3", "TextMuted")
                    return {
                        Set = function(t) l.Text = tostring(t or "") end
                    }
                end

                --// 2. PARAGRAPH (Structured Info / Documentation Block) //--
                function Box:AddParagraph(cfg)
                    cfg = cfg or {}
                    local card = Instance.new("Frame", Container)
                    card.Size = UDim2.new(1, 0, 0, 0)
                    card.AutomaticSize = Enum.AutomaticSize.Y
                    card.BorderSizePixel = 0
                    BindTheme(card, "BackgroundColor3", "Control")
                    MakeCorner(card, 5)
                    MakeStroke(card, 1, "Border")

                    local bar = Instance.new("Frame", card)
                    bar.Size = UDim2.new(0, 2, 1, -10)
                    bar.Position = UDim2.new(0, 5, 0, 5)
                    bar.BorderSizePixel = 0
                    BindTheme(bar, "BackgroundColor3", "Accent")
                    MakeCorner(bar, 1)

                    local inner = Instance.new("Frame", card)
                    inner.Size = UDim2.new(1, -18, 0, 0)
                    inner.Position = UDim2.new(0, 12, 0, 0)
                    inner.AutomaticSize = Enum.AutomaticSize.Y
                    inner.BackgroundTransparency = 1
                    local il = Instance.new("UIListLayout", inner)
                    il.Padding = UDim.new(0, 3)
                    local ip = Instance.new("UIPadding", inner)
                    ip.PaddingTop = UDim.new(0, 6)
                    ip.PaddingBottom = UDim.new(0, 6)

                    local headRow = Instance.new("Frame", inner)
                    headRow.Size = UDim2.new(1, 0, 0, 14)
                    headRow.BackgroundTransparency = 1

                    local tx = 0
                    if cfg.Icon then
                        local ic = Instance.new("ImageLabel", headRow)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(cfg.Icon)
                        BindTheme(ic, "ImageColor3", "Accent")
                        tx = 17
                    end

                    local tl = Instance.new("TextLabel", headRow)
                    tl.Size = UDim2.new(1, -tx, 1, 0)
                    tl.Position = UDim2.new(0, tx, 0, 0)
                    tl.BackgroundTransparency = 1
                    tl.Text = tostring(cfg.Title or "Info")
                    tl.Font = Enum.Font.GothamBold
                    tl.TextSize = 11
                    tl.TextXAlignment = Enum.TextXAlignment.Left
                    tl.TextTruncate = Enum.TextTruncate.AtEnd
                    BindTheme(tl, "TextColor3", "Text")

                    local body = Instance.new("TextLabel", inner)
                    body.Size = UDim2.new(1, 0, 0, 0)
                    body.AutomaticSize = Enum.AutomaticSize.Y
                    body.BackgroundTransparency = 1
                    body.Text = tostring(cfg.Content or "")
                    body.Font = Enum.Font.Gotham
                    body.TextSize = 10
                    body.TextWrapped = true
                    body.LineHeight = 1.18
                    body.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(body, "TextColor3", "TextMuted")

                    Register(cfg.Title or "Paragraph")
                    return {
                        Set = function(t, c)
                            if t then tl.Text = tostring(t) end
                            if c then body.Text = tostring(c) end
                        end
                    }
                end

                --// 3. DIVIDER //--
                function Box:AddDivider(label)
                    local f = Instance.new("Frame", Container)
                    f.Size = UDim2.new(1, 0, 0, label and 14 or 6)
                    f.BackgroundTransparency = 1
                    if label and label ~= "" then
                        local t = Instance.new("TextLabel", f)
                        t.Size = UDim2.new(0, 0, 1, 0)
                        t.AutomaticSize = Enum.AutomaticSize.X
                        t.BackgroundTransparency = 1
                        t.Text = string.upper(tostring(label))
                        t.Font = Enum.Font.GothamBold
                        t.TextSize = 9
                        BindTheme(t, "TextColor3", "TextDim")
                        local line = Instance.new("Frame", f)
                        line.Size = UDim2.new(1, 0, 0, 1)
                        line.Position = UDim2.new(0, 0, 1, -1)
                        line.BorderSizePixel = 0
                        BindTheme(line, "BackgroundColor3", "Border")
                    else
                        local line = Instance.new("Frame", f)
                        line.Size = UDim2.new(1, 0, 0, 1)
                        line.Position = UDim2.new(0, 0, 0.5, 0)
                        line.BorderSizePixel = 0
                        BindTheme(line, "BackgroundColor3", "Border")
                    end
                end

                --// 4. KEY-VALUE READOUT //--
                function Box:AddReadout(title, initialVal, iconId)
                    if type(title) == "table" then
                        iconId = title.Icon
                        initialVal = title.Value
                        title = title.Title
                    end
                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 20)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local l = Instance.new("TextLabel", row)
                    l.Size = UDim2.new(0.58, -tx, 1, 0)
                    l.Position = UDim2.new(0, tx, 0, 0)
                    l.BackgroundTransparency = 1
                    l.Text = tostring(title or "Key")
                    l.Font = Enum.Font.Gotham
                    l.TextSize = 11
                    l.TextTruncate = Enum.TextTruncate.AtEnd
                    l.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(l, "TextColor3", "TextMuted")

                    local v = Instance.new("TextLabel", row)
                    v.Size = UDim2.new(0.42, 0, 1, 0)
                    v.Position = UDim2.new(0.58, 0, 0, 0)
                    v.BackgroundTransparency = 1
                    v.Text = tostring(initialVal or "--")
                    v.Font = Enum.Font.Code
                    v.TextSize = 11
                    v.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(v, "TextColor3", "Text")

                    return {
                        Set = function(val, col)
                            v.Text = tostring(val)
                            if col then v.TextColor3 = col end
                        end
                    }
                end

                --// 5. ANIMATED PROGRESS BAR //--
                function Box:AddProgressBar(cfg)
                    cfg = cfg or {}
                    local title = cfg.Title or "Progress"
                    local iconId = cfg.Icon
                    local minV = cfg.Min or 0
                    local maxV = cfg.Max or 100
                    if maxV == minV then maxV = minV + 1 end
                    local def = math.clamp(cfg.Default or 0, minV, maxV)
                    local suffix = cfg.Suffix or "%"
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 30)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 2)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "Accent")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -(tx + 54), 0, 15)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local valLbl = Instance.new("TextLabel", wrap)
                    valLbl.Size = UDim2.new(0, 52, 0, 15)
                    valLbl.Position = UDim2.new(1, -52, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Text = tostring(def) .. suffix
                    valLbl.Font = Enum.Font.Code
                    valLbl.TextSize = 11
                    valLbl.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(valLbl, "TextColor3", "Text")

                    local track = Instance.new("Frame", wrap)
                    track.Size = UDim2.new(1, 0, 0, 6)
                    track.Position = UDim2.new(0, 0, 0, 20)
                    track.BorderSizePixel = 0
                    BindTheme(track, "BackgroundColor3", "Control")
                    MakeCorner(track, 3)

                    local fill = Instance.new("Frame", track)
                    fill.Size = UDim2.new((def - minV) / (maxV - minV), 0, 1, 0)
                    fill.BorderSizePixel = 0
                    BindTheme(fill, "BackgroundColor3", "Accent")
                    MakeCorner(fill, 3)

                    local function Set(v)
                        v = math.clamp(tonumber(v) or minV, minV, maxV)
                        Library.Flags[flag] = v
                        valLbl.Text = tostring(math.floor(v * 10 + 0.5) / 10) .. suffix
                        Tween(fill, {Size = UDim2.new((v - minV) / (maxV - minV), 0, 1, 0)}, 0.24, Enum.EasingStyle.Quart)
                    end

                    Library.Flags[flag] = def
                    Library.Items[flag] = {Set = Set}
                    Register(title)
                    return Library.Items[flag]
                end

                --// 6. TOGGLE & CHECKBOX (With Optional Icon & Description) //--
                function Box:AddToggle(cfg)
                    local title = cfg.Title or "Toggle"
                    local desc = cfg.Description
                    local iconId = cfg.Icon
                    local default = cfg.Default == true
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title
                    local forceStyle = cfg.Style -- "Switch" | "Checkbox" | nil (global)

                    local hasDesc = (desc ~= nil and desc ~= "")
                    local rowH = hasDesc and 36 or (Library.Device.IsTouch and 28 or 24)
                    local btn = Instance.new("TextButton", Container)
                    btn.Size = UDim2.new(1, 0, 0, rowH)
                    btn.BackgroundTransparency = 1
                    btn.Text = ""
                    btn.AutoButtonColor = false

                    local tx = 0
                    local ico = nil
                    if iconId then
                        ico = Instance.new("ImageLabel", btn)
                        ico.Size = UDim2.new(0, 13, 0, 13)
                        ico.Position = UDim2.new(0, 0, 0, hasDesc and 4 or math.floor((rowH - 13) * 0.5))
                        ico.BackgroundTransparency = 1
                        ico.Image = ResolveIcon(iconId)
                        tx = 19
                    end

                    local lbl = Instance.new("TextLabel", btn)
                    lbl.Size = UDim2.new(1, -(tx + 42), 0, hasDesc and 16 or rowH)
                    lbl.Position = UDim2.new(0, tx, 0, hasDesc and 2 or 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left

                    if hasDesc then
                        local dl = Instance.new("TextLabel", btn)
                        dl.Size = UDim2.new(1, -(tx + 42), 0, 14)
                        dl.Position = UDim2.new(0, tx, 0, 18)
                        dl.BackgroundTransparency = 1
                        dl.Text = tostring(desc)
                        dl.Font = Enum.Font.Gotham
                        dl.TextSize = 10
                        dl.TextTruncate = Enum.TextTruncate.AtEnd
                        dl.TextXAlignment = Enum.TextXAlignment.Left
                        BindTheme(dl, "TextColor3", "TextDim")
                    end

                    -- Slim ImGui Switch
                    local swTrack = Instance.new("Frame", btn)
                    swTrack.Size = UDim2.new(0, 32, 0, 16)
                    swTrack.Position = UDim2.new(1, -32, 0.5, -8)
                    swTrack.BorderSizePixel = 0
                    MakeCorner(swTrack, 8)
                    local swStroke = MakeStroke(swTrack, 1, "Border")

                    local swKnob = Instance.new("Frame", swTrack)
                    swKnob.AnchorPoint = Vector2.new(0, 0.5)
                    swKnob.Size = UDim2.new(0, 12, 0, 12)
                    swKnob.Position = UDim2.new(0, 2, 0.5, 0)
                    swKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    swKnob.BorderSizePixel = 0
                    MakeCorner(swKnob, 6)

                    -- Crisp Square ImGui Checkbox
                    local ckBox = Instance.new("Frame", btn)
                    ckBox.Size = UDim2.new(0, 16, 0, 16)
                    ckBox.Position = UDim2.new(1, -16, 0.5, -8)
                    ckBox.BorderSizePixel = 0
                    MakeCorner(ckBox, 4)
                    local ckStroke = MakeStroke(ckBox, 1, "Border")
                    local ckScale = Instance.new("UIScale", ckBox)

                    local ckImg = Instance.new("ImageLabel", ckBox)
                    ckImg.Size = UDim2.new(0, 10, 0, 10)
                    ckImg.Position = UDim2.new(0.5, -5, 0.5, -5)
                    ckImg.BackgroundTransparency = 1
                    ckImg.Image = ResolveIcon("check")
                    ckImg.Visible = default

                    local function ApplyVisual(v, instant)
                        local st = forceStyle or Library.Settings.ToggleStyle or "Switch"
                        local isCheck = (st == "Checkbox")
                        swTrack.Visible = not isCheck
                        ckBox.Visible = isCheck
                        local d = instant and 0 or 0.16

                        Tween(lbl, {TextColor3 = v and Library.Theme.Text or Library.Theme.TextMuted}, d)
                        if ico then
                            Tween(ico, {ImageColor3 = v and Library.Theme.Accent or Library.Theme.TextDim}, d)
                        end

                        if isCheck then
                            ckImg.Visible = v
                            ckImg.ImageColor3 = ContrastOnColor(Library.Theme.Accent)
                            Tween(ckBox, {BackgroundColor3 = v and Library.Theme.Accent or Library.Theme.Control}, d)
                            Tween(ckStroke, {Color = v and Library.Theme.Accent or Library.Theme.Border}, d)
                            if not instant and Library.Settings.Animations then
                                ckScale.Scale = 0.84
                                Tween(ckScale, {Scale = 1}, 0.18, Enum.EasingStyle.Back)
                            end
                        else
                            Tween(swTrack, {BackgroundColor3 = v and Library.Theme.Accent or Library.Theme.Control}, d)
                            Tween(swStroke, {Color = v and Library.Theme.Accent or Library.Theme.Border}, d)
                            Tween(swKnob, {
                                Position = v and UDim2.new(0, 18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                                BackgroundColor3 = v and ContrastOnColor(Library.Theme.Accent) or Library.Theme.TextMuted
                            }, d, Enum.EasingStyle.Back)
                        end
                    end

                    local function Set(v)
                        v = (v == true)
                        Library.Flags[flag] = v
                        ApplyVisual(v, false)
                        pcall(cb, v)
                    end

                    Library.Flags[flag] = default
                    Library.Items[flag] = {Set = Set}
                    ApplyVisual(default, true)

                    table.insert(Library._ToggleRefreshers, function()
                        if btn and btn.Parent then ApplyVisual(Library.Flags[flag] == true, true) end
                    end)
                    Library:OnThemeChanged(function()
                        if btn and btn.Parent then ApplyVisual(Library.Flags[flag] == true, true) end
                    end)

                    btn.MouseButton1Click:Connect(function()
                        PlaySound("toggle")
                        Set(not Library.Flags[flag])
                    end)

                    Register(title)
                    return Library.Items[flag]
                end

                function Box:AddCheckbox(cfg)
                    cfg = cfg or {}
                    cfg.Style = "Checkbox"
                    return Box:AddToggle(cfg)
                end

                --// 7. PRECISION SLIDER WITH LUCIDE ICON //--
                function Box:AddSlider(cfg)
                    local title = cfg.Title or "Slider"
                    local iconId = cfg.Icon
                    local minV = cfg.Min or 0
                    local maxV = cfg.Max or 100
                    if maxV == minV then maxV = minV + 1 end
                    local def = math.clamp(cfg.Default or minV, minV, maxV)
                    local rounding = cfg.Rounding or 0
                    local suffix = cfg.Suffix or ""
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 38)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    local ico = nil
                    if iconId then
                        ico = Instance.new("ImageLabel", wrap)
                        ico.Size = UDim2.new(0, 13, 0, 13)
                        ico.Position = UDim2.new(0, 0, 0, 1)
                        ico.BackgroundTransparency = 1
                        ico.Image = ResolveIcon(iconId)
                        BindTheme(ico, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -(tx + 66), 0, 15)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local valLbl = Instance.new("TextLabel", wrap)
                    valLbl.Size = UDim2.new(0, 64, 0, 15)
                    valLbl.Position = UDim2.new(1, -64, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Text = tostring(def) .. suffix
                    valLbl.Font = Enum.Font.Code
                    valLbl.TextSize = 11
                    valLbl.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(valLbl, "TextColor3", "Text")

                    local track = Instance.new("Frame", wrap)
                    track.Size = UDim2.new(1, 0, 0, 5)
                    track.Position = UDim2.new(0, 0, 0, 24)
                    track.BorderSizePixel = 0
                    BindTheme(track, "BackgroundColor3", "Control")
                    MakeCorner(track, 3)

                    local pct0 = (def - minV) / (maxV - minV)
                    local fill = Instance.new("Frame", track)
                    fill.Size = UDim2.new(pct0, 0, 1, 0)
                    fill.BorderSizePixel = 0
                    BindTheme(fill, "BackgroundColor3", "Accent")
                    MakeCorner(fill, 3)

                    local thumb = Instance.new("Frame", track)
                    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
                    thumb.Size = UDim2.new(0, 12, 0, 12)
                    thumb.Position = UDim2.new(pct0, 0, 0.5, 0)
                    thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    thumb.BorderSizePixel = 0
                    thumb.ZIndex = 4
                    MakeCorner(thumb, 6)
                    local thumbRing = Instance.new("UIStroke", thumb)
                    thumbRing.Thickness = 2
                    thumbRing.Transparency = 1
                    BindTheme(thumbRing, "Color", "Accent")

                    local hit = Instance.new("TextButton", wrap)
                    hit.Size = UDim2.new(1, 0, 0, 24)
                    hit.Position = UDim2.new(0, 0, 0, 14)
                    hit.BackgroundTransparency = 1
                    hit.Text = ""
                    hit.ZIndex = 5

                    local mult = 10 ^ rounding
                    local function Set(v)
                        v = math.clamp(tonumber(v) or minV, minV, maxV)
                        if rounding > 0 then
                            v = math.floor(v * mult + 0.5) / mult
                        else
                            v = math.floor(v + 0.5)
                        end
                        local changed = (Library.Flags[flag] ~= v)
                        Library.Flags[flag] = v
                        valLbl.Text = tostring(v) .. suffix
                        local p = (v - minV) / (maxV - minV)
                        Tween(fill, {Size = UDim2.new(p, 0, 1, 0)}, 0.06, Enum.EasingStyle.Quad)
                        Tween(thumb, {Position = UDim2.new(p, 0, 0.5, 0)}, 0.06, Enum.EasingStyle.Quad)
                        if changed then PlaySound("slider") end
                        pcall(cb, v)
                    end

                    Library.Flags[flag] = def
                    Library.Items[flag] = {Set = Set}

                    local dragging = false
                    local function UpdateFromInput(inp)
                        local w = math.max(track.AbsoluteSize.X, 1)
                        local x = math.clamp((inp.Position.X - track.AbsolutePosition.X) / w, 0, 1)
                        Set(minV + (maxV - minV) * x)
                    end

                    hit.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                            dragging = true
                            Library.IsDraggingControl = true
                            Tween(thumb, {Size = UDim2.new(0, 15, 0, 15)}, 0.12, Enum.EasingStyle.Back)
                            Tween(thumbRing, {Transparency = 0.35}, 0.12)
                            Tween(lbl, {TextColor3 = Library.Theme.Text}, 0.12)
                            if ico then Tween(ico, {ImageColor3 = Library.Theme.Accent}, 0.12) end
                            UpdateFromInput(inp)
                        end
                    end)
                    TrackConn(UserInputService.InputChanged:Connect(function(inp)
                        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                            UpdateFromInput(inp)
                        end
                    end))
                    TrackConn(UserInputService.InputEnded:Connect(function(inp)
                        if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                            dragging = false
                            Library.IsDraggingControl = false
                            Tween(thumb, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
                            Tween(thumbRing, {Transparency = 1}, 0.12)
                            Tween(lbl, {TextColor3 = Library.Theme.TextMuted}, 0.12)
                            if ico then Tween(ico, {ImageColor3 = Library.Theme.TextDim}, 0.12) end
                        end
                    end))

                    Register(title)
                    return Library.Items[flag]
                end

                --// 8. RANGE SLIDER (Dual-Handle Min–Max with Icon, Reference #2 style!) //--
                function Box:AddRangeSlider(cfg)
                    local title = cfg.Title or "Range"
                    local iconId = cfg.Icon
                    local minV = cfg.Min or 0
                    local maxV = cfg.Max or 100
                    if maxV == minV then maxV = minV + 1 end
                    local lo = math.clamp(cfg.DefaultMin or (minV + (maxV - minV) * 0.25), minV, maxV)
                    local hi = math.clamp(cfg.DefaultMax or (minV + (maxV - minV) * 0.75), lo, maxV)
                    local rounding = cfg.Rounding or 0
                    local suffix = cfg.Suffix or ""
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 38)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    local ico = nil
                    if iconId then
                        ico = Instance.new("ImageLabel", wrap)
                        ico.Size = UDim2.new(0, 13, 0, 13)
                        ico.Position = UDim2.new(0, 0, 0, 1)
                        ico.BackgroundTransparency = 1
                        ico.Image = ResolveIcon(iconId)
                        BindTheme(ico, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -(tx + 86), 0, 15)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local valLbl = Instance.new("TextLabel", wrap)
                    valLbl.Size = UDim2.new(0, 84, 0, 15)
                    valLbl.Position = UDim2.new(1, -84, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Font = Enum.Font.Code
                    valLbl.TextSize = 11
                    valLbl.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(valLbl, "TextColor3", "Text")

                    local track = Instance.new("Frame", wrap)
                    track.Size = UDim2.new(1, 0, 0, 5)
                    track.Position = UDim2.new(0, 0, 0, 24)
                    track.BorderSizePixel = 0
                    BindTheme(track, "BackgroundColor3", "Control")
                    MakeCorner(track, 3)

                    local fill = Instance.new("Frame", track)
                    fill.BorderSizePixel = 0
                    BindTheme(fill, "BackgroundColor3", "Accent")
                    MakeCorner(fill, 3)

                    local function MakeThumb()
                        local th = Instance.new("Frame", track)
                        th.AnchorPoint = Vector2.new(0.5, 0.5)
                        th.Size = UDim2.new(0, 12, 0, 12)
                        th.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        th.BorderSizePixel = 0
                        th.ZIndex = 4
                        MakeCorner(th, 6)
                        return th
                    end
                    local thLo = MakeThumb()
                    local thHi = MakeThumb()

                    local hit = Instance.new("TextButton", wrap)
                    hit.Size = UDim2.new(1, 0, 0, 24)
                    hit.Position = UDim2.new(0, 0, 0, 14)
                    hit.BackgroundTransparency = 1
                    hit.Text = ""
                    hit.ZIndex = 5

                    local mult = 10 ^ rounding
                    local function RoundV(x)
                        if rounding > 0 then return math.floor(x * mult + 0.5) / mult end
                        return math.floor(x + 0.5)
                    end

                    local function Set(a, b)
                        if type(a) == "table" then b = a.Max or a[2]; a = a.Min or a[1] end
                        lo = RoundV(math.clamp(tonumber(a) or minV, minV, maxV))
                        hi = RoundV(math.clamp(tonumber(b) or maxV, lo, maxV))
                        Library.Flags[flag] = {Min = lo, Max = hi}
                        valLbl.Text = tostring(lo) .. suffix .. " – " .. tostring(hi) .. suffix
                        local p1 = (lo - minV) / (maxV - minV)
                        local p2 = (hi - minV) / (maxV - minV)
                        Tween(fill, {Position = UDim2.new(p1, 0, 0, 0), Size = UDim2.new(math.max(p2 - p1, 0), 0, 1, 0)}, 0.06, Enum.EasingStyle.Quad)
                        Tween(thLo, {Position = UDim2.new(p1, 0, 0.5, 0)}, 0.06, Enum.EasingStyle.Quad)
                        Tween(thHi, {Position = UDim2.new(p2, 0, 0.5, 0)}, 0.06, Enum.EasingStyle.Quad)
                        pcall(cb, lo, hi)
                    end

                    Library.Items[flag] = {Set = Set}
                    Set(lo, hi)

                    local activeHandle = nil
                    local function UpdateFromInput(inp)
                        local w = math.max(track.AbsoluteSize.X, 1)
                        local x = math.clamp((inp.Position.X - track.AbsolutePosition.X) / w, 0, 1)
                        local val = minV + (maxV - minV) * x
                        if activeHandle == "lo" then
                            Set(math.min(val, hi), hi)
                        else
                            Set(lo, math.max(val, lo))
                        end
                        PlaySound("slider")
                    end

                    hit.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                            local dLo = math.abs(inp.Position.X - thLo.AbsolutePosition.X)
                            local dHi = math.abs(inp.Position.X - thHi.AbsolutePosition.X)
                            activeHandle = (dLo <= dHi) and "lo" or "hi"
                            Library.IsDraggingControl = true
                            Tween(activeHandle == "lo" and thLo or thHi, {Size = UDim2.new(0, 15, 0, 15)}, 0.12, Enum.EasingStyle.Back)
                            Tween(lbl, {TextColor3 = Library.Theme.Text}, 0.12)
                            if ico then Tween(ico, {ImageColor3 = Library.Theme.Accent}, 0.12) end
                            UpdateFromInput(inp)
                        end
                    end)
                    TrackConn(UserInputService.InputChanged:Connect(function(inp)
                        if activeHandle and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                            UpdateFromInput(inp)
                        end
                    end))
                    TrackConn(UserInputService.InputEnded:Connect(function(inp)
                        if activeHandle and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                            activeHandle = nil
                            Library.IsDraggingControl = false
                            Tween(thLo, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
                            Tween(thHi, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
                            Tween(lbl, {TextColor3 = Library.Theme.TextMuted}, 0.12)
                            if ico then Tween(ico, {ImageColor3 = Library.Theme.TextDim}, 0.12) end
                        end
                    end))

                    Register(title)
                    return Library.Items[flag]
                end

                --// 9. STEPPER (Inline [- val +] with Icon) //--
                function Box:AddStepper(cfg)
                    local title = cfg.Title or "Step"
                    local iconId = cfg.Icon
                    local minV = cfg.Min or 1
                    local maxV = cfg.Max or 10
                    local step = cfg.Step or 1
                    local def = math.clamp(cfg.Default or minV, minV, maxV)
                    local suffix = cfg.Suffix or ""
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 26)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 13, 0, 13)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", row)
                    lbl.Size = UDim2.new(1, -(tx + 92), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local box = Instance.new("Frame", row)
                    box.Size = UDim2.new(0, 86, 0, 22)
                    box.Position = UDim2.new(1, -86, 0.5, -11)
                    BindTheme(box, "BackgroundColor3", "Control")
                    MakeCorner(box, 4)
                    MakeStroke(box, 1, "Border")

                    local minus = Instance.new("TextButton", box)
                    minus.Size = UDim2.new(0, 24, 1, 0)
                    minus.BackgroundTransparency = 1
                    minus.Text = "-"
                    minus.Font = Enum.Font.GothamBold
                    minus.TextSize = 13
                    BindTheme(minus, "TextColor3", "TextMuted")

                    local valLbl = Instance.new("TextLabel", box)
                    valLbl.Size = UDim2.new(1, -48, 1, 0)
                    valLbl.Position = UDim2.new(0, 24, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Text = tostring(def) .. suffix
                    valLbl.Font = Enum.Font.Code
                    valLbl.TextSize = 11
                    BindTheme(valLbl, "TextColor3", "Text")

                    local plus = Instance.new("TextButton", box)
                    plus.Size = UDim2.new(0, 24, 1, 0)
                    plus.Position = UDim2.new(1, -24, 0, 0)
                    plus.BackgroundTransparency = 1
                    plus.Text = "+"
                    plus.Font = Enum.Font.GothamBold
                    plus.TextSize = 13
                    BindTheme(plus, "TextColor3", "TextMuted")

                    local function Set(v)
                        v = math.clamp(tonumber(v) or minV, minV, maxV)
                        v = math.floor(v * 1000 + 0.5) / 1000
                        Library.Flags[flag] = v
                        valLbl.Text = tostring(v) .. suffix
                        pcall(cb, v)
                    end

                    Library.Flags[flag] = def
                    Library.Items[flag] = {Set = Set}

                    minus.MouseButton1Click:Connect(function() PlaySound("click") Set((Library.Flags[flag] or def) - step) end)
                    plus.MouseButton1Click:Connect(function() PlaySound("click") Set((Library.Flags[flag] or def) + step) end)

                    Register(title)
                    return Library.Items[flag]
                end

                --// 10. SINGLE-SELECT DROPDOWN (With Icon & Optional Search) //--
                function Box:AddDropdown(cfg)
                    local title = cfg.Title or "Select"
                    local iconId = cfg.Icon
                    local values = cfg.Values or {}
                    local default = cfg.Default
                    local searchable = cfg.Searchable
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 44)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -tx, 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local btn = Instance.new("TextButton", wrap)
                    btn.Size = UDim2.new(1, 0, 0, 26)
                    btn.Position = UDim2.new(0, 0, 0, 17)
                    btn.Text = ""
                    btn.AutoButtonColor = false
                    BindTheme(btn, "BackgroundColor3", "Control")
                    MakeCorner(btn, 4)
                    local btnStroke = MakeStroke(btn, 1, "Border")

                    local valLbl = Instance.new("TextLabel", btn)
                    valLbl.Size = UDim2.new(1, -26, 1, 0)
                    valLbl.Position = UDim2.new(0, 8, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Text = tostring(default or "Выбрать...")
                    valLbl.Font = Enum.Font.GothamMedium
                    valLbl.TextSize = 11
                    valLbl.TextTruncate = Enum.TextTruncate.AtEnd
                    valLbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(valLbl, "TextColor3", "Text")

                    local chev = Instance.new("ImageLabel", btn)
                    chev.Size = UDim2.new(0, 12, 0, 12)
                    chev.Position = UDim2.new(1, -19, 0.5, -6)
                    chev.BackgroundTransparency = 1
                    chev.Image = ResolveIcon("chevron-down")
                    BindTheme(chev, "ImageColor3", "TextMuted")

                    local listWin = Instance.new("Frame", ScreenGui)
                    listWin.Visible = false
                    listWin.Active = true
                    listWin.ZIndex = 205
                    listWin.ClipsDescendants = true
                    BindTheme(listWin, "BackgroundColor3", "Header")
                    MakeCorner(listWin, 5)
                    MakeStroke(listWin, 1, "Border")

                    local filter = Instance.new("TextBox", listWin)
                    filter.Size = UDim2.new(1, -10, 0, 24)
                    filter.Position = UDim2.new(0, 5, 0, 5)
                    filter.PlaceholderText = "Поиск..."
                    filter.Text = ""
                    filter.Font = Enum.Font.Gotham
                    filter.TextSize = 11
                    filter.TextXAlignment = Enum.TextXAlignment.Left
                    filter.ClearTextOnFocus = false
                    filter.Visible = false
                    filter.ZIndex = 207
                    BindTheme(filter, "BackgroundColor3", "Control")
                    BindTheme(filter, "TextColor3", "Text")
                    BindTheme(filter, "PlaceholderColor3", "TextDim")
                    MakeCorner(filter, 3)
                    local fp = Instance.new("UIPadding", filter)
                    fp.PaddingLeft = UDim.new(0, 7)

                    local scroll = Instance.new("ScrollingFrame", listWin)
                    scroll.Size = UDim2.new(1, 0, 1, 0)
                    scroll.BackgroundTransparency = 1
                    scroll.BorderSizePixel = 0
                    scroll.ScrollBarThickness = 2
                    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                    scroll.ZIndex = 206
                    BindTheme(scroll, "ScrollBarImageColor3", "Accent")

                    local sLay = Instance.new("UIListLayout", scroll)
                    sLay.Padding = UDim.new(0, 2)
                    local sPad = Instance.new("UIPadding", scroll)
                    sPad.PaddingTop = UDim.new(0, 4)
                    sPad.PaddingBottom = UDim.new(0, 4)
                    sPad.PaddingLeft = UDim.new(0, 4)
                    sPad.PaddingRight = UDim.new(0, 4)

                    local current = default
                    local optionRows = {}

                    local function Close()
                        listWin.Visible = false
                        PopupScrim.Visible = false
                        Tween(chev, {Rotation = 0}, 0.14)
                        Tween(btnStroke, {Color = Library.Theme.Border}, 0.14)
                    end

                    local function SyncVisuals()
                        for _, r in ipairs(optionRows) do
                            local sel = (r.Val == current)
                            r.Btn.BackgroundColor3 = sel and Library.Theme.Accent or Library.Theme.Control
                            r.Btn.BackgroundTransparency = sel and 0 or 1
                            r.Lbl.TextColor3 = sel and ContrastOnColor(Library.Theme.Accent) or Library.Theme.Text
                        end
                    end

                    local function Set(v)
                        current = v
                        Library.Flags[flag] = v
                        valLbl.Text = tostring(v)
                        SyncVisuals()
                        pcall(cb, v)
                        Close()
                        if Library.ActivePopup == Close then Library.ActivePopup = nil end
                    end

                    local function Refresh(newVals)
                        optionRows = {}
                        for _, c in ipairs(scroll:GetChildren()) do
                            if c:IsA("TextButton") then c:Destroy() end
                        end
                        for _, v in ipairs(newVals or {}) do
                            local ob = Instance.new("TextButton", scroll)
                            ob.Size = UDim2.new(1, 0, 0, 24)
                            ob.Text = ""
                            ob.AutoButtonColor = false
                            ob.BackgroundTransparency = 1
                            ob.ZIndex = 207
                            MakeCorner(ob, 4)

                            local ol = Instance.new("TextLabel", ob)
                            ol.Size = UDim2.new(1, -12, 1, 0)
                            ol.Position = UDim2.new(0, 7, 0, 0)
                            ol.BackgroundTransparency = 1
                            ol.Text = tostring(v)
                            ol.Font = Enum.Font.GothamMedium
                            ol.TextSize = 11
                            ol.TextXAlignment = Enum.TextXAlignment.Left
                            ol.TextTruncate = Enum.TextTruncate.AtEnd
                            ol.ZIndex = 208

                            table.insert(optionRows, {Val = v, Btn = ob, Lbl = ol})

                            ob.MouseEnter:Connect(function()
                                if current ~= v then
                                    ob.BackgroundColor3 = Library.Theme.ControlHover
                                    ob.BackgroundTransparency = 0
                                end
                            end)
                            ob.MouseLeave:Connect(function()
                                if current ~= v then ob.BackgroundTransparency = 1 end
                            end)
                            ob.MouseButton1Click:Connect(function()
                                PlaySound("click")
                                Set(v)
                            end)
                        end
                        SyncVisuals()
                    end

                    filter:GetPropertyChangedSignal("Text"):Connect(function()
                        local q = filter.Text:lower()
                        for _, r in ipairs(optionRows) do
                            r.Btn.Visible = (q == "" or string.find(tostring(r.Val):lower(), q, 1, true) ~= nil)
                        end
                    end)

                    btn.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        if listWin.Visible then
                            Close()
                            Library.ActivePopup = nil
                            return
                        end
                        CloseActivePopup()
                        SyncVisuals()
                        filter.Text = ""
                        local useSearch = (searchable == true) or (#optionRows > 7)
                        filter.Visible = useSearch
                        local topOff = useSearch and 33 or 0
                        scroll.Position = UDim2.new(0, 0, 0, topOff)
                        scroll.Size = UDim2.new(1, 0, 1, -topOff)

                        local vp = GetViewport()
                        local h = math.min(#optionRows * 26 + 10 + topOff, 180)
                        local bx = btn.AbsolutePosition.X
                        local by = btn.AbsolutePosition.Y + btn.AbsoluteSize.Y + 3
                        if by + h > vp.Y - 8 then
                            by = math.max(8, btn.AbsolutePosition.Y - h - 3)
                        end
                        listWin.Position = UDim2.new(0, bx, 0, by)
                        listWin.Size = UDim2.new(0, btn.AbsoluteSize.X, 0, 0)
                        listWin.Visible = true
                        PopupScrim.Visible = true
                        Library.ActivePopup = Close
                        Tween(listWin, {Size = UDim2.new(0, btn.AbsoluteSize.X, 0, h)}, 0.16, Enum.EasingStyle.Quart)
                        Tween(chev, {Rotation = 180}, 0.14)
                        Tween(btnStroke, {Color = Library.Theme.Accent}, 0.14)
                    end)

                    Library.Items[flag] = {Set = Set, Refresh = Refresh}
                    Library.Flags[flag] = default
                    Library:OnThemeChanged(SyncVisuals)
                    Refresh(values)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 11. MULTI-SELECT DROPDOWN (Reference #2 style!) //--
                function Box:AddMultiDropdown(cfg)
                    local title = cfg.Title or "Multi Select"
                    local iconId = cfg.Icon
                    local values = cfg.Values or {}
                    local default = cfg.Default or {}
                    local searchable = cfg.Searchable
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local selected = {}
                    for _, v in ipairs(default) do selected[v] = true end

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 44)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -tx, 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local btn = Instance.new("TextButton", wrap)
                    btn.Size = UDim2.new(1, 0, 0, 26)
                    btn.Position = UDim2.new(0, 0, 0, 17)
                    btn.Text = ""
                    btn.AutoButtonColor = false
                    BindTheme(btn, "BackgroundColor3", "Control")
                    MakeCorner(btn, 4)
                    local btnStroke = MakeStroke(btn, 1, "Border")

                    local valLbl = Instance.new("TextLabel", btn)
                    valLbl.Size = UDim2.new(1, -26, 1, 0)
                    valLbl.Position = UDim2.new(0, 8, 0, 0)
                    valLbl.BackgroundTransparency = 1
                    valLbl.Font = Enum.Font.GothamMedium
                    valLbl.TextSize = 11
                    valLbl.TextTruncate = Enum.TextTruncate.AtEnd
                    valLbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(valLbl, "TextColor3", "Text")

                    local chev = Instance.new("ImageLabel", btn)
                    chev.Size = UDim2.new(0, 12, 0, 12)
                    chev.Position = UDim2.new(1, -19, 0.5, -6)
                    chev.BackgroundTransparency = 1
                    chev.Image = ResolveIcon("chevron-down")
                    BindTheme(chev, "ImageColor3", "TextMuted")

                    local listWin = Instance.new("Frame", ScreenGui)
                    listWin.Visible = false
                    listWin.Active = true
                    listWin.ZIndex = 205
                    listWin.ClipsDescendants = true
                    BindTheme(listWin, "BackgroundColor3", "Header")
                    MakeCorner(listWin, 5)
                    MakeStroke(listWin, 1, "Border")

                    local scroll = Instance.new("ScrollingFrame", listWin)
                    scroll.Size = UDim2.new(1, 0, 1, 0)
                    scroll.BackgroundTransparency = 1
                    scroll.BorderSizePixel = 0
                    scroll.ScrollBarThickness = 2
                    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                    scroll.ZIndex = 206
                    BindTheme(scroll, "ScrollBarImageColor3", "Accent")

                    local sLay = Instance.new("UIListLayout", scroll)
                    sLay.Padding = UDim.new(0, 2)
                    local sPad = Instance.new("UIPadding", scroll)
                    sPad.PaddingTop = UDim.new(0, 4)
                    sPad.PaddingBottom = UDim.new(0, 4)
                    sPad.PaddingLeft = UDim.new(0, 4)
                    sPad.PaddingRight = UDim.new(0, 4)

                    local optionRows = {}

                    local function GetSelectedArray()
                        local arr = {}
                        for _, r in ipairs(optionRows) do
                            if selected[r.Val] then table.insert(arr, r.Val) end
                        end
                        return arr
                    end

                    local function SyncVisuals()
                        local arr = GetSelectedArray()
                        valLbl.Text = (#arr > 0) and table.concat(arr, ", ") or "Ничего не выбрано"
                        Library.Flags[flag] = arr
                        for _, r in ipairs(optionRows) do
                            local on = (selected[r.Val] == true)
                            r.Btn.BackgroundColor3 = on and Library.Theme.Accent or Library.Theme.Control
                            r.Btn.BackgroundTransparency = on and 0 or 1
                            r.Lbl.TextColor3 = on and ContrastOnColor(Library.Theme.Accent) or Library.Theme.Text
                            r.Check.Visible = on
                            r.Check.ImageColor3 = ContrastOnColor(Library.Theme.Accent)
                        end
                    end

                    local function Close()
                        listWin.Visible = false
                        PopupScrim.Visible = false
                        Tween(chev, {Rotation = 0}, 0.14)
                        Tween(btnStroke, {Color = Library.Theme.Border}, 0.14)
                    end

                    local function Set(arr)
                        selected = {}
                        if type(arr) == "table" then
                            for _, v in ipairs(arr) do selected[v] = true end
                        end
                        SyncVisuals()
                        pcall(cb, GetSelectedArray())
                    end

                    local function Refresh(newVals)
                        optionRows = {}
                        for _, c in ipairs(scroll:GetChildren()) do
                            if c:IsA("TextButton") then c:Destroy() end
                        end
                        for _, v in ipairs(newVals or {}) do
                            local ob = Instance.new("TextButton", scroll)
                            ob.Size = UDim2.new(1, 0, 0, 24)
                            ob.Text = ""
                            ob.AutoButtonColor = false
                            ob.BackgroundTransparency = 1
                            ob.ZIndex = 207
                            MakeCorner(ob, 4)

                            local ol = Instance.new("TextLabel", ob)
                            ol.Size = UDim2.new(1, -28, 1, 0)
                            ol.Position = UDim2.new(0, 7, 0, 0)
                            ol.BackgroundTransparency = 1
                            ol.Text = tostring(v)
                            ol.Font = Enum.Font.GothamMedium
                            ol.TextSize = 11
                            ol.TextXAlignment = Enum.TextXAlignment.Left
                            ol.TextTruncate = Enum.TextTruncate.AtEnd
                            ol.ZIndex = 208

                            local ck = Instance.new("ImageLabel", ob)
                            ck.Size = UDim2.new(0, 11, 0, 11)
                            ck.Position = UDim2.new(1, -18, 0.5, -5)
                            ck.BackgroundTransparency = 1
                            ck.Image = ResolveIcon("check")
                            ck.Visible = false
                            ck.ZIndex = 208

                            table.insert(optionRows, {Val = v, Btn = ob, Lbl = ol, Check = ck})

                            ob.MouseButton1Click:Connect(function()
                                PlaySound("toggle")
                                selected[v] = not selected[v]
                                SyncVisuals()
                                pcall(cb, GetSelectedArray())
                            end)
                        end
                        SyncVisuals()
                    end

                    btn.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        if listWin.Visible then
                            Close()
                            Library.ActivePopup = nil
                            return
                        end
                        CloseActivePopup()
                        SyncVisuals()
                        local vp = GetViewport()
                        local h = math.min(#optionRows * 26 + 10, 175)
                        local bx = btn.AbsolutePosition.X
                        local by = btn.AbsolutePosition.Y + btn.AbsoluteSize.Y + 3
                        if by + h > vp.Y - 8 then
                            by = math.max(8, btn.AbsolutePosition.Y - h - 3)
                        end
                        listWin.Position = UDim2.new(0, bx, 0, by)
                        listWin.Size = UDim2.new(0, btn.AbsoluteSize.X, 0, 0)
                        listWin.Visible = true
                        PopupScrim.Visible = true
                        Library.ActivePopup = Close
                        Tween(listWin, {Size = UDim2.new(0, btn.AbsoluteSize.X, 0, h)}, 0.16, Enum.EasingStyle.Quart)
                        Tween(chev, {Rotation = 180}, 0.14)
                        Tween(btnStroke, {Color = Library.Theme.Accent}, 0.14)
                    end)

                    Library.Items[flag] = {Set = Set, Refresh = Refresh}
                    Library:OnThemeChanged(SyncVisuals)
                    Refresh(values)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 12. BUTTON & BUTTON ROW (Gold-Amber Glow / Crimson Danger Glow / Dark Glass) //--
                local function StyleButton(b, style)
                    if style == "Accent" then
                        b.BackgroundColor3 = Color3.new(1, 1, 1)
                        local g = Instance.new("UIGradient", b)
                        g.Rotation = 90
                        local st = Instance.new("UIStroke", b)
                        st.Thickness = 1.2
                        st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                        local function SyncAccBtn()
                            local a = Library.Theme.Accent
                            g.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0.0, ShiftColor(a, 1.18)),
                                ColorSequenceKeypoint.new(1.0, ShiftColor(a, 0.72))
                            })
                            st.Color = ShiftColor(a, 1.25)
                        end
                        SyncAccBtn()
                        Library:OnThemeChanged(function() if b and b.Parent then SyncAccBtn() end end)
                    elseif style == "Danger" then
                        b.BackgroundColor3 = Color3.new(1, 1, 1)
                        local g = Instance.new("UIGradient", b)
                        g.Rotation = 90
                        g.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0.0, Color3.fromRGB(168, 28, 36)),
                            ColorSequenceKeypoint.new(1.0, Color3.fromRGB(98, 15, 22))
                        })
                        local s = Instance.new("UIStroke", b)
                        s.Thickness = 1.2
                        s.Color = Color3.fromRGB(245, 72, 82)
                        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    else
                        b.BackgroundTransparency = 0.12
                        BindTheme(b, "BackgroundColor3", "Control")
                        local g = Instance.new("UIGradient", b)
                        g.Rotation = 90
                        g.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
                            ColorSequenceKeypoint.new(1.0, Color3.fromRGB(215, 215, 225))
                        })
                        MakeStroke(b, 1, "Border")
                    end
                end

                local function BuildButtonInner(b, title, iconId, style)
                    local inner = Instance.new("Frame", b)
                    inner.Size = UDim2.new(1, 0, 1, 0)
                    inner.BackgroundTransparency = 1
                    local lay = Instance.new("UIListLayout", inner)
                    lay.FillDirection = Enum.FillDirection.Horizontal
                    lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    lay.VerticalAlignment = Enum.VerticalAlignment.Center
                    lay.Padding = UDim.new(0, 5)

                    local ic = nil
                    if iconId then
                        ic = Instance.new("ImageLabel", inner)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                    end

                    local tl = Instance.new("TextLabel", inner)
                    tl.Size = UDim2.new(0, 0, 1, 0)
                    tl.AutomaticSize = Enum.AutomaticSize.X
                    tl.BackgroundTransparency = 1
                    tl.Text = title
                    tl.Font = Enum.Font.GothamBold
                    tl.TextSize = 11

                    local function SyncColor()
                        local c
                        if style == "Accent" then c = ContrastOnColor(Library.Theme.Accent)
                        elseif style == "Danger" then c = Color3.fromRGB(255, 195, 195)
                        else c = Library.Theme.Text end
                        tl.TextColor3 = c
                        if ic then ic.ImageColor3 = c end
                    end
                    SyncColor()
                    Library:OnThemeChanged(SyncColor)
                end

                function Box:AddButton(cfg)
                    local title = cfg.Title or "Button"
                    local cb = cfg.Callback or function() end
                    local style = cfg.Style or "Default"

                    local b = Instance.new("TextButton", Container)
                    b.Size = UDim2.new(1, 0, 0, 28)
                    b.Text = ""
                    b.AutoButtonColor = false
                    MakeCorner(b, 4)
                    StyleButton(b, style)
                    BuildButtonInner(b, title, cfg.Icon, style)
                    AttachPressAnim(b)

                    b.MouseEnter:Connect(function()
                        if style == "Default" then Tween(b, {BackgroundColor3 = Library.Theme.ControlHover}, 0.10) end
                    end)
                    b.MouseLeave:Connect(function()
                        if style == "Default" then Tween(b, {BackgroundColor3 = Library.Theme.Control}, 0.10) end
                    end)
                    b.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        pcall(cb)
                    end)

                    Register(title)
                    return b
                end

                function Box:AddButtonRow(buttons)
                    buttons = buttons or {}
                    local n = math.max(#buttons, 1)
                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 28)
                    row.BackgroundTransparency = 1
                    local lay = Instance.new("UIListLayout", row)
                    lay.FillDirection = Enum.FillDirection.Horizontal
                    lay.Padding = UDim.new(0, 6)

                    for _, cfg in ipairs(buttons) do
                        local b = Instance.new("TextButton", row)
                        b.Size = UDim2.new(1 / n, -((n - 1) * 6) / n, 1, 0)
                        b.Text = ""
                        b.AutoButtonColor = false
                        MakeCorner(b, 4)
                        local st = cfg.Style or "Default"
                        StyleButton(b, st)
                        BuildButtonInner(b, cfg.Title or "Btn", cfg.Icon, st)
                        AttachPressAnim(b)

                        b.MouseEnter:Connect(function()
                            if st == "Default" then Tween(b, {BackgroundColor3 = Library.Theme.ControlHover}, 0.10) end
                        end)
                        b.MouseLeave:Connect(function()
                            if st == "Default" then Tween(b, {BackgroundColor3 = Library.Theme.Control}, 0.10) end
                        end)
                        b.MouseButton1Click:Connect(function()
                            PlaySound("click")
                            if cfg.Callback then pcall(cfg.Callback) end
                        end)
                        Register(cfg.Title or "Btn")
                    end
                end

                --// 13. SEGMENTED SELECTOR //--
                function Box:AddSegmented(cfg)
                    local title = cfg.Title or "Mode"
                    local opts = cfg.Options or {"A", "B"}
                    local def = cfg.Default or opts[1]
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 44)
                    wrap.BackgroundTransparency = 1

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, 0, 0, 14)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local bar = Instance.new("Frame", wrap)
                    bar.Size = UDim2.new(1, 0, 0, 25)
                    bar.Position = UDim2.new(0, 0, 0, 17)
                    BindTheme(bar, "BackgroundColor3", "Control")
                    MakeCorner(bar, 4)
                    MakeStroke(bar, 1, "Border")

                    local count = math.max(#opts, 1)
                    local pill = Instance.new("Frame", bar)
                    pill.Size = UDim2.new(1 / count, -4, 1, -4)
                    pill.Position = UDim2.new(0, 2, 0, 2)
                    pill.BorderSizePixel = 0
                    pill.ZIndex = 2
                    BindTheme(pill, "BackgroundColor3", "Accent")
                    MakeCorner(pill, 3)

                    local btns = {}
                    local function Set(val)
                        local idx = 1
                        for i, o in ipairs(opts) do
                            if o == val then idx = i break end
                        end
                        Library.Flags[flag] = opts[idx]
                        Tween(pill, {Position = UDim2.new((idx - 1) / count, 2, 0, 2)}, 0.18, Enum.EasingStyle.Quart)
                        for i, b in ipairs(btns) do
                            b.TextColor3 = (i == idx) and ContrastOnColor(Library.Theme.Accent) or Library.Theme.TextMuted
                        end
                        pcall(cb, opts[idx])
                    end

                    for i, o in ipairs(opts) do
                        local b = Instance.new("TextButton", bar)
                        b.Size = UDim2.new(1 / count, 0, 1, 0)
                        b.Position = UDim2.new((i - 1) / count, 0, 0, 0)
                        b.BackgroundTransparency = 1
                        b.Text = tostring(o)
                        b.Font = Enum.Font.GothamBold
                        b.TextSize = 10
                        b.AutoButtonColor = false
                        b.ZIndex = 3
                        b.MouseButton1Click:Connect(function()
                            PlaySound("click")
                            Set(o)
                        end)
                        btns[i] = b
                    end

                    Library.Items[flag] = {Set = Set}
                    Library:OnThemeChanged(function()
                        if bar and bar.Parent then
                            local cur = Library.Flags[flag]
                            for i, o in ipairs(opts) do
                                btns[i].TextColor3 = (o == cur) and ContrastOnColor(Library.Theme.Accent) or Library.Theme.TextMuted
                            end
                        end
                    end)
                    Set(def)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 14. TEXTBOX & PASSWORD INPUT (Reference #3 style!) //--
                function Box:AddTextbox(cfg)
                    local title = cfg.Title or "Input"
                    local iconId = cfg.Icon
                    local ph = cfg.Placeholder or "Введите текст..."
                    local isPassword = (cfg.Password == true)
                    local isNumeric = (cfg.Numeric == true)
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 44)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -tx, 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local holder = Instance.new("Frame", wrap)
                    holder.Size = UDim2.new(1, 0, 0, 26)
                    holder.Position = UDim2.new(0, 0, 0, 17)
                    BindTheme(holder, "BackgroundColor3", "Control")
                    MakeCorner(holder, 4)
                    local st = MakeStroke(holder, 1, "Border")

                    local rawValue = tostring(cfg.Default or "")
                    local masked = isPassword

                    local box = Instance.new("TextBox", holder)
                    box.Size = UDim2.new(1, isPassword and -30 or -12, 1, 0)
                    box.Position = UDim2.new(0, 8, 0, 0)
                    box.BackgroundTransparency = 1
                    box.Text = masked and string.rep("•", #rawValue) or rawValue
                    box.PlaceholderText = ph
                    box.Font = Enum.Font.GothamMedium
                    box.TextSize = 11
                    box.TextXAlignment = Enum.TextXAlignment.Left
                    box.ClearTextOnFocus = false
                    BindTheme(box, "TextColor3", "Text")
                    BindTheme(box, "PlaceholderColor3", "TextDim")

                    if isPassword then
                        local eyeBtn = Instance.new("TextButton", holder)
                        eyeBtn.Size = UDim2.new(0, 24, 1, 0)
                        eyeBtn.Position = UDim2.new(1, -24, 0, 0)
                        eyeBtn.BackgroundTransparency = 1
                        eyeBtn.Text = ""

                        local eyeIco = Instance.new("ImageLabel", eyeBtn)
                        eyeIco.Size = UDim2.new(0, 12, 0, 12)
                        eyeIco.Position = UDim2.new(0.5, -6, 0.5, -6)
                        eyeIco.BackgroundTransparency = 1
                        eyeIco.Image = ResolveIcon("eye-off")
                        BindTheme(eyeIco, "ImageColor3", "TextMuted")

                        eyeBtn.MouseButton1Click:Connect(function()
                            PlaySound("click")
                            masked = not masked
                            eyeIco.Image = ResolveIcon(masked and "eye-off" or "eye")
                            box.Text = masked and string.rep("•", #rawValue) or rawValue
                        end)
                    end

                    box.Focused:Connect(function()
                        Tween(st, {Color = Library.Theme.Accent}, 0.12)
                        if isPassword and masked then box.Text = rawValue end
                    end)
                    box.FocusLost:Connect(function()
                        Tween(st, {Color = Library.Theme.Border}, 0.12)
                        local txt = box.Text
                        if isNumeric then txt = txt:gsub("[^%d%.%-]", "") end
                        rawValue = txt
                        box.Text = (isPassword and masked) and string.rep("•", #rawValue) or rawValue
                        Library.Flags[flag] = rawValue
                        pcall(cb, rawValue)
                    end)

                    Library.Flags[flag] = rawValue
                    Library.Items[flag] = {
                        Set = function(v)
                            rawValue = tostring(v or "")
                            box.Text = (isPassword and masked) and string.rep("•", #rawValue) or rawValue
                            Library.Flags[flag] = rawValue
                            pcall(cb, rawValue)
                        end
                    }
                    Register(title)
                    return Library.Items[flag]
                end

                --// 15. KEYBIND (With Icon) //--
                function Box:AddKeybind(cfg)
                    local title = cfg.Title or "Keybind"
                    local iconId = cfg.Icon
                    local def = cfg.Default or Enum.KeyCode.RightShift
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 26)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 13, 0, 13)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", row)
                    lbl.Size = UDim2.new(1, -(tx + 78), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local btn = Instance.new("TextButton", row)
                    btn.Size = UDim2.new(0, 74, 0, 21)
                    btn.Position = UDim2.new(1, -74, 0.5, -10)
                    btn.Text = typeof(def) == "EnumItem" and def.Name or tostring(def)
                    btn.Font = Enum.Font.Code
                    btn.TextSize = 10
                    btn.AutoButtonColor = false
                    BindTheme(btn, "BackgroundColor3", "Control")
                    BindTheme(btn, "TextColor3", "Text")
                    MakeCorner(btn, 4)
                    local st = MakeStroke(btn, 1, "Border")
                    AttachPressAnim(btn)

                    local cur = def
                    local listening = false
                    local kbEntry = { Title = title, Key = typeof(def) == "EnumItem" and def.Name or tostring(def) }
                    table.insert(Library._KeybindRegistry, kbEntry)

                    local function Set(k)
                        if typeof(k) == "EnumItem" then cur = k
                        elseif type(k) == "table" and k.Name and Enum.KeyCode[k.Name] then cur = Enum.KeyCode[k.Name]
                        elseif type(k) == "string" and Enum.KeyCode[k] then cur = Enum.KeyCode[k]
                        end
                        btn.Text = typeof(cur) == "EnumItem" and cur.Name or tostring(cur)
                        Library.Flags[flag] = btn.Text
                        kbEntry.Key = btn.Text
                        if Library.RefreshKeybindList then Library:RefreshKeybindList() end
                        pcall(cb, cur)
                    end

                    btn.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        listening = true
                        btn.Text = "..."
                        Tween(st, {Color = Library.Theme.Accent}, 0.12)
                    end)
                    TrackConn(UserInputService.InputBegan:Connect(function(inp)
                        if listening and inp.UserInputType == Enum.UserInputType.Keyboard then
                            listening = false
                            Tween(st, {Color = Library.Theme.Border}, 0.12)
                            Set(inp.KeyCode)
                        end
                    end))

                    Library.Flags[flag] = btn.Text
                    Library.Items[flag] = {Set = Set}
                    Register(title)
                    return Library.Items[flag]
                end

                --// 16. COMPACT IMGUI COLOR PICKER (Phone-Friendly Horizontal Layout) //--
                function Box:AddColorPicker(cfg)
                    local title = cfg.Title or "Color"
                    local iconId = cfg.Icon
                    local def = cfg.Default or Library.Theme.Accent
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local h, s, v = def:ToHSV()

                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 26)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 13, 0, 13)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", row)
                    lbl.Size = UDim2.new(1, -(tx + 44), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local swatch = Instance.new("TextButton", row)
                    swatch.Size = UDim2.new(0, 32, 0, 16)
                    swatch.Position = UDim2.new(1, -32, 0.5, -8)
                    swatch.BackgroundColor3 = def
                    swatch.Text = ""
                    swatch.AutoButtonColor = false
                    MakeCorner(swatch, 4)
                    MakeStroke(swatch, 1, "Border")
                    AttachPressAnim(swatch)

                    -- Compact ImGui Mini-Window Popup (Active + Touch Sink so drags NEVER close it)
                    local pop = Instance.new("Frame", ScreenGui)
                    pop.Name = "ColorPickerPop"
                    pop.Size = UDim2.new(0, 224, 0, 134)
                    pop.Visible = false
                    pop.Active = true
                    pop.ClipsDescendants = true
                    pop.BackgroundTransparency = 0.04
                    pop.ZIndex = 215
                    BindTheme(pop, "BackgroundColor3", "Window")
                    MakeCorner(pop, 6)
                    MakeStroke(pop, 1.2, "Accent", 0.45)
                    local popScale = Instance.new("UIScale", pop)

                    -- Absorbs taps inside popup so they never leak to PopupScrim
                    local popSink = Instance.new("TextButton", pop)
                    popSink.Size = UDim2.new(1, 0, 1, 0)
                    popSink.BackgroundTransparency = 1
                    popSink.Text = ""
                    popSink.AutoButtonColor = false
                    popSink.ZIndex = 215

                    -- Top 2px live color hairline (matches Window / Notifications / AuthScreen)
                    local topBar = Instance.new("Frame", pop)
                    topBar.Size = UDim2.new(1, 0, 0, 2)
                    topBar.BorderSizePixel = 0
                    topBar.BackgroundColor3 = def
                    topBar.ZIndex = 220

                    -- Compact ImGui Header (22px)
                    local pHead = Instance.new("Frame", pop)
                    pHead.Size = UDim2.new(1, 0, 0, 22)
                    pHead.Position = UDim2.new(0, 0, 0, 2)
                    pHead.BorderSizePixel = 0
                    pHead.ZIndex = 216
                    BindTheme(pHead, "BackgroundColor3", "Header")

                    local pDiv = Instance.new("Frame", pop)
                    pDiv.Size = UDim2.new(1, 0, 0, 1)
                    pDiv.Position = UDim2.new(0, 0, 0, 24)
                    pDiv.BorderSizePixel = 0
                    pDiv.ZIndex = 217
                    BindTheme(pDiv, "BackgroundColor3", "Border")

                    local pDot = Instance.new("Frame", pHead)
                    pDot.Size = UDim2.new(0, 6, 0, 6)
                    pDot.Position = UDim2.new(0, 8, 0.5, -3)
                    pDot.BackgroundColor3 = def
                    pDot.BorderSizePixel = 0
                    pDot.ZIndex = 218
                    MakeCorner(pDot, 1)

                    local pTitle = Instance.new("TextLabel", pHead)
                    pTitle.Size = UDim2.new(1, -44, 1, 0)
                    pTitle.Position = UDim2.new(0, 19, 0, 0)
                    pTitle.BackgroundTransparency = 1
                    pTitle.Text = title
                    pTitle.Font = Enum.Font.GothamBold
                    pTitle.TextSize = 10
                    pTitle.TextTruncate = Enum.TextTruncate.AtEnd
                    pTitle.TextXAlignment = Enum.TextXAlignment.Left
                    pTitle.ZIndex = 218
                    BindTheme(pTitle, "TextColor3", "Text")

                    local closeX = Instance.new("TextButton", pHead)
                    closeX.Size = UDim2.new(0, 20, 0, 20)
                    closeX.Position = UDim2.new(1, -22, 0.5, -10)
                    closeX.BackgroundTransparency = 1
                    closeX.Text = "×"
                    closeX.Font = Enum.Font.GothamBold
                    closeX.TextSize = 13
                    closeX.AutoButtonColor = false
                    closeX.ZIndex = 219
                    BindTheme(closeX, "TextColor3", "TextMuted")

                    -- Horizontal 3-part body: [SV Square] [Vertical Hue Bar] [Hex + 2x4 Swatches + Reset/OK]
                    local body = Instance.new("Frame", pop)
                    body.Size = UDim2.new(1, -14, 1, -34)
                    body.Position = UDim2.new(0, 7, 0, 29)
                    body.BackgroundTransparency = 1
                    body.ZIndex = 216

                    -- Left: Compact SV Square
                    local sv = Instance.new("ImageButton", body)
                    sv.Size = UDim2.new(0, 96, 1, 0)
                    sv.Position = UDim2.new(0, 0, 0, 0)
                    sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    sv.Image = "rbxassetid://4155801252"
                    sv.AutoButtonColor = false
                    sv.ClipsDescendants = true
                    sv.ZIndex = 217
                    MakeCorner(sv, 3)
                    MakeStroke(sv, 1, "Border")

                    local dot = Instance.new("Frame", sv)
                    dot.AnchorPoint = Vector2.new(0.5, 0.5)
                    dot.Size = UDim2.new(0, 9, 0, 9)
                    dot.BackgroundColor3 = def
                    dot.ZIndex = 219
                    MakeCorner(dot, 5)
                    local ds = Instance.new("UIStroke", dot)
                    ds.Color = Color3.new(1, 1, 1)
                    ds.Thickness = 1.5

                    -- Middle: Vertical Hue Slider (Wider invisible touch target for effortless phone dragging)
                    local hue = Instance.new("ImageButton", body)
                    hue.Size = UDim2.new(0, 14, 1, 0)
                    hue.Position = UDim2.new(0, 102, 0, 0)
                    hue.BackgroundColor3 = Color3.new(1, 1, 1)
                    hue.Image = ""
                    hue.AutoButtonColor = false
                    hue.ZIndex = 217
                    MakeCorner(hue, 3)
                    MakeStroke(hue, 1, "Border")
                    local hg = Instance.new("UIGradient", hue)
                    hg.Rotation = 90
                    hg.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
                    })

                    local hueBar = Instance.new("Frame", hue)
                    hueBar.AnchorPoint = Vector2.new(0.5, 0.5)
                    hueBar.Size = UDim2.new(1, 2, 0, 4)
                    hueBar.Position = UDim2.new(0.5, 0, h, 0)
                    hueBar.BackgroundColor3 = Color3.new(1, 1, 1)
                    hueBar.BorderSizePixel = 0
                    hueBar.ZIndex = 219
                    MakeCorner(hueBar, 2)
                    local hbs = Instance.new("UIStroke", hueBar)
                    hbs.Color = Color3.fromRGB(16, 16, 20)
                    hbs.Thickness = 1

                    -- Right: Hex + 2x4 Quick Swatches + Reset / OK
                    local rightCol = Instance.new("Frame", body)
                    rightCol.Size = UDim2.new(1, -122, 1, 0)
                    rightCol.Position = UDim2.new(0, 122, 0, 0)
                    rightCol.BackgroundTransparency = 1
                    rightCol.ZIndex = 217

                    local hexBox = Instance.new("TextBox", rightCol)
                    hexBox.Size = UDim2.new(1, 0, 0, 20)
                    hexBox.Position = UDim2.new(0, 0, 0, 0)
                    hexBox.Text = Library:ToHex(def)
                    hexBox.Font = Enum.Font.Code
                    hexBox.TextSize = 10
                    hexBox.ClearTextOnFocus = false
                    hexBox.ZIndex = 218
                    BindTheme(hexBox, "BackgroundColor3", "Control")
                    BindTheme(hexBox, "TextColor3", "Text")
                    MakeCorner(hexBox, 3)
                    local hexStroke = MakeStroke(hexBox, 1, "Border")

                    local swGrid = Instance.new("Frame", rightCol)
                    swGrid.Size = UDim2.new(1, 0, 0, 44)
                    swGrid.Position = UDim2.new(0, 0, 0, 26)
                    swGrid.BackgroundTransparency = 1
                    swGrid.ZIndex = 218
                    local gLay = Instance.new("UIGridLayout", swGrid)
                    gLay.CellSize = UDim2.new(0.25, -3, 0, 18)
                    gLay.CellPadding = UDim2.new(0, 4, 0, 4)

                    local actRow = Instance.new("Frame", rightCol)
                    actRow.Size = UDim2.new(1, 0, 0, 20)
                    actRow.Position = UDim2.new(0, 0, 1, -20)
                    actRow.BackgroundTransparency = 1
                    actRow.ZIndex = 218
                    local actLay = Instance.new("UIListLayout", actRow)
                    actLay.FillDirection = Enum.FillDirection.Horizontal
                    actLay.Padding = UDim.new(0, 4)

                    local resetBtn = Instance.new("TextButton", actRow)
                    resetBtn.Size = UDim2.new(0.5, -2, 1, 0)
                    resetBtn.Text = "Reset"
                    resetBtn.Font = Enum.Font.GothamMedium
                    resetBtn.TextSize = 10
                    resetBtn.AutoButtonColor = false
                    resetBtn.ZIndex = 219
                    BindTheme(resetBtn, "BackgroundColor3", "Control")
                    BindTheme(resetBtn, "TextColor3", "TextMuted")
                    MakeCorner(resetBtn, 3)
                    MakeStroke(resetBtn, 1, "Border")

                    local okBtn = Instance.new("TextButton", actRow)
                    okBtn.Size = UDim2.new(0.5, -2, 1, 0)
                    okBtn.Text = "OK"
                    okBtn.Font = Enum.Font.GothamBold
                    okBtn.TextSize = 10
                    okBtn.AutoButtonColor = false
                    okBtn.ZIndex = 219
                    BindTheme(okBtn, "BackgroundColor3", "Accent")
                    okBtn.TextColor3 = ContrastOnColor(Library.Theme.Accent)
                    MakeCorner(okBtn, 3)

                    Library:OnThemeChanged(function()
                        if okBtn and okBtn.Parent then
                            okBtn.TextColor3 = ContrastOnColor(Library.Theme.Accent)
                        end
                    end)

                    local function Apply()
                        local col = Color3.fromHSV(h, s, v)
                        swatch.BackgroundColor3 = col
                        topBar.BackgroundColor3 = col
                        pDot.BackgroundColor3 = col
                        sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        dot.BackgroundColor3 = col
                        dot.Position = UDim2.new(s, 0, 1 - v, 0)
                        hueBar.Position = UDim2.new(0.5, 0, h, 0)
                        hexBox.Text = Library:ToHex(col)
                        Library.Flags[flag] = col
                        pcall(cb, col)
                    end

                    local quickCols = {
                        Color3.fromRGB(232, 67, 74),
                        Color3.fromRGB(255, 92, 26),
                        Color3.fromRGB(245, 158, 11),
                        Color3.fromRGB(34, 197, 94),
                        Color3.fromRGB(64, 148, 255),
                        Color3.fromRGB(162, 92, 255),
                        Color3.fromRGB(244, 63, 118),
                        Color3.fromRGB(232, 236, 244)
                    }
                    for _, qc in ipairs(quickCols) do
                        local qb = Instance.new("TextButton", swGrid)
                        qb.BackgroundColor3 = qc
                        qb.Text = ""
                        qb.AutoButtonColor = false
                        qb.ZIndex = 219
                        MakeCorner(qb, 3)
                        MakeStroke(qb, 1, "Border", 0.35)
                        qb.MouseButton1Click:Connect(function()
                            PlaySound("click")
                            h, s, v = qc:ToHSV()
                            Apply()
                        end)
                    end

                    local dragMode = nil
                    local function UpdatePick(inp)
                        if dragMode == "SV" then
                            s = math.clamp((inp.Position.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
                            v = 1 - math.clamp((inp.Position.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
                        elseif dragMode == "H" then
                            h = math.clamp((inp.Position.Y - hue.AbsolutePosition.Y) / math.max(hue.AbsoluteSize.Y, 1), 0, 1)
                        end
                        Apply()
                    end

                    sv.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                            dragMode = "SV"
                            Library.IsDraggingControl = true
                            UpdatePick(inp)
                        end
                    end)
                    local hueHit = Instance.new("TextButton", body)
                    hueHit.Size = UDim2.new(0, 24, 1, 6)
                    hueHit.Position = UDim2.new(0, 97, 0, -3)
                    hueHit.BackgroundTransparency = 1
                    hueHit.Text = ""
                    hueHit.AutoButtonColor = false
                    hueHit.ZIndex = 221

                    local function StartHueDrag(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                            dragMode = "H"
                            Library.IsDraggingControl = true
                            UpdatePick(inp)
                        end
                    end
                    hue.InputBegan:Connect(StartHueDrag)
                    hueHit.InputBegan:Connect(StartHueDrag)

                    TrackConn(UserInputService.InputChanged:Connect(function(inp)
                        if dragMode and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                            UpdatePick(inp)
                        end
                    end))
                    TrackConn(UserInputService.InputEnded:Connect(function(inp)
                        if dragMode and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                            dragMode = nil
                            Library.IsDraggingControl = false
                            Library._LastDragEndClock = os.clock()
                        end
                    end))

                    hexBox.Focused:Connect(function() Tween(hexStroke, {Color = Library.Theme.Accent}, 0.12) end)
                    hexBox.FocusLost:Connect(function()
                        Tween(hexStroke, {Color = Library.Theme.Border}, 0.12)
                        local c = Library:FromHex(hexBox.Text)
                        if c then h, s, v = c:ToHSV(); Apply() else hexBox.Text = Library:ToHex(Color3.fromHSV(h, s, v)) end
                    end)

                    local function ClosePop()
                        pop.Visible = false
                        PopupScrim.Visible = false
                        if Library.ActivePopup == ClosePop then Library.ActivePopup = nil end
                    end

                    closeX.MouseButton1Click:Connect(function() PlaySound("click") ClosePop() end)
                    okBtn.MouseButton1Click:Connect(function() PlaySound("click") ClosePop() end)
                    resetBtn.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        h, s, v = def:ToHSV()
                        Apply()
                    end)

                    swatch.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        if pop.Visible then
                            ClosePop()
                            return
                        end
                        CloseActivePopup()
                        local vp = GetViewport()
                        local isPhone = (Library.Device.Type == "Phone")
                        local pw = isPhone and 220 or 238
                        local ph = isPhone and 128 or 136
                        pop.Size = UDim2.new(0, pw, 0, ph)

                        local abs = swatch.AbsolutePosition
                        local px = abs.X - pw - 6
                        if px < 8 then px = abs.X + swatch.AbsoluteSize.X + 6 end
                        if px + pw > vp.X - 8 then px = math.floor((vp.X - pw) * 0.5) end
                        local py = math.clamp(abs.Y - math.floor(ph * 0.45), 8, math.max(8, vp.Y - ph - 8))

                        pop.Position = UDim2.new(0, px, 0, py)
                        pop.Visible = true
                        popScale.Scale = 0.95
                        Tween(popScale, {Scale = 1}, 0.14, Enum.EasingStyle.Quart)
                        PopupScrim.Visible = true
                        Library.ActivePopup = ClosePop
                    end)

                    Library.Items[flag] = {
                        Set = function(col)
                            if typeof(col) == "Color3" then
                                h, s, v = col:ToHSV()
                                Apply()
                            end
                        end
                    }
                    Apply()
                    Register(title)
                    return Library.Items[flag]
                end

                --// 17. COLLAPSING HEADER (Сворачиваемая подсекция со стрелкой внутри панели) //--
                function Box:CollapsingHeader(titleOrCfg, defaultOpen, iconId)
                    local title = titleOrCfg
                    if type(titleOrCfg) == "table" then
                        title = titleOrCfg.Title or "Section"
                        defaultOpen = (titleOrCfg.DefaultOpen ~= false)
                        iconId = titleOrCfg.Icon
                    else
                        title = tostring(titleOrCfg or "Section")
                        defaultOpen = (defaultOpen ~= false)
                    end

                    local sec = Instance.new("Frame", Container)
                    sec.Name = "Section_" .. title
                    sec.Size = UDim2.new(1, 0, 0, 26)
                    sec.AutomaticSize = Enum.AutomaticSize.Y
                    sec.BorderSizePixel = 0
                    BindTheme(sec, "BackgroundColor3", "Window")
                    MakeCorner(sec, 4)
                    local secStroke = MakeStroke(sec, 1, "Border")

                    local hdr = Instance.new("TextButton", sec)
                    hdr.Size = UDim2.new(1, 0, 0, 26)
                    hdr.Text = ""
                    hdr.AutoButtonColor = false
                    hdr.BorderSizePixel = 0
                    BindTheme(hdr, "BackgroundColor3", "Control")
                    MakeCorner(hdr, 4)

                    local chev = Instance.new("ImageLabel", hdr)
                    chev.Size = UDim2.new(0, 12, 0, 12)
                    chev.Position = UDim2.new(0, 7, 0.5, -6)
                    chev.BackgroundTransparency = 1
                    chev.Image = ResolveIcon("chevron-down")
                    chev.Rotation = defaultOpen and 0 or -90
                    BindTheme(chev, "ImageColor3", defaultOpen and "Accent" or "TextMuted")

                    local tx = 23
                    if iconId then
                        local ic = Instance.new("ImageLabel", hdr)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 23, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextMuted")
                        tx = 39
                    end

                    local tLbl = Instance.new("TextLabel", hdr)
                    tLbl.Size = UDim2.new(1, -(tx + 36), 1, 0)
                    tLbl.Position = UDim2.new(0, tx, 0, 0)
                    tLbl.BackgroundTransparency = 1
                    tLbl.Text = title
                    tLbl.Font = Enum.Font.GothamBold
                    tLbl.TextSize = 11
                    tLbl.TextTruncate = Enum.TextTruncate.AtEnd
                    tLbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(tLbl, "TextColor3", "Text")

                    local stateTag = Instance.new("TextLabel", hdr)
                    stateTag.Size = UDim2.new(0, 28, 1, 0)
                    stateTag.Position = UDim2.new(1, -34, 0, 0)
                    stateTag.BackgroundTransparency = 1
                    stateTag.Text = defaultOpen and "−" or "+"
                    stateTag.Font = Enum.Font.Code
                    stateTag.TextSize = 11
                    stateTag.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(stateTag, "TextColor3", "TextDim")

                    local body = Instance.new("Frame", sec)
                    body.Name = "SectionBody"
                    body.Size = UDim2.new(1, 0, 0, 0)
                    body.Position = UDim2.new(0, 0, 0, 26)
                    body.AutomaticSize = Enum.AutomaticSize.Y
                    body.BackgroundTransparency = 1
                    body.Visible = defaultOpen

                    local bLay = Instance.new("UIListLayout", body)
                    bLay.SortOrder = Enum.SortOrder.LayoutOrder
                    bLay.Padding = UDim.new(0, 6)
                    local bPad = Instance.new("UIPadding", body)
                    bPad.PaddingTop = UDim.new(0, 7)
                    bPad.PaddingBottom = UDim.new(0, 8)
                    bPad.PaddingLeft = UDim.new(0, 8)
                    bPad.PaddingRight = UDim.new(0, 8)

                    local isOpen = defaultOpen
                    local function SetOpen(v, inst)
                        isOpen = (v == true)
                        body.Visible = isOpen
                        stateTag.Text = isOpen and "−" or "+"
                        local d = inst and 0 or 0.16
                        Tween(chev, {
                            Rotation = isOpen and 0 or -90,
                            ImageColor3 = isOpen and Library.Theme.Accent or Library.Theme.TextMuted
                        }, d, Enum.EasingStyle.Quart)
                        Tween(secStroke, {Color = isOpen and Library.Theme.Border or Library.Theme.Border}, d)
                    end

                    hdr.MouseEnter:Connect(function()
                        Tween(hdr, {BackgroundColor3 = Library.Theme.ControlHover}, 0.10)
                    end)
                    hdr.MouseLeave:Connect(function()
                        Tween(hdr, {BackgroundColor3 = Library.Theme.Control}, 0.10)
                    end)
                    hdr.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        SetOpen(not isOpen, false)
                    end)

                    Register(title)
                    local subBox = BuildBoxControls(body)
                    subBox.SetOpen = function(v) SetOpen(v, false) end
                    subBox.IsOpen = function() return isOpen end
                    return subBox
                end

                --// 18. RADIO BUTTON GROUP //--
                function Box:AddRadioButton(cfg)
                    local title = cfg.Title or "Radio"
                    local opts = cfg.Options or {"Option 1", "Option 2"}
                    local def = cfg.Default or opts[1]
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, 0)
                    wrap.AutomaticSize = Enum.AutomaticSize.Y
                    wrap.BackgroundTransparency = 1
                    local wl = Instance.new("UIListLayout", wrap)
                    wl.Padding = UDim.new(0, 4)

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, 0, 0, 14)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local rows = {}
                    local current = def

                    local function Sync()
                        for _, r in ipairs(rows) do
                            local on = (r.Val == current)
                            Tween(r.RingStroke, {Color = on and Library.Theme.Accent or Library.Theme.Border}, 0.14)
                            Tween(r.Dot, {Size = on and UDim2.new(0, 7, 0, 7) or UDim2.new(0, 0, 0, 0)}, 0.14, Enum.EasingStyle.Back)
                            Tween(r.Lbl, {TextColor3 = on and Library.Theme.Text or Library.Theme.TextMuted}, 0.14)
                        end
                    end

                    local function Set(v)
                        current = v
                        Library.Flags[flag] = v
                        Sync()
                        pcall(cb, v)
                    end

                    for _, o in ipairs(opts) do
                        local btn = Instance.new("TextButton", wrap)
                        btn.Size = UDim2.new(1, 0, 0, 22)
                        btn.BackgroundTransparency = 1
                        btn.Text = ""
                        btn.AutoButtonColor = false

                        local ring = Instance.new("Frame", btn)
                        ring.Size = UDim2.new(0, 14, 0, 14)
                        ring.Position = UDim2.new(0, 0, 0.5, -7)
                        BindTheme(ring, "BackgroundColor3", "Control")
                        MakeCorner(ring, 7)
                        local rs = MakeStroke(ring, 1, "Border")

                        local dot = Instance.new("Frame", ring)
                        dot.AnchorPoint = Vector2.new(0.5, 0.5)
                        dot.Position = UDim2.new(0.5, 0, 0.5, 0)
                        dot.Size = UDim2.new(0, 0, 0, 0)
                        dot.BorderSizePixel = 0
                        BindTheme(dot, "BackgroundColor3", "Accent")
                        MakeCorner(dot, 4)

                        local rl = Instance.new("TextLabel", btn)
                        rl.Size = UDim2.new(1, -22, 1, 0)
                        rl.Position = UDim2.new(0, 20, 0, 0)
                        rl.BackgroundTransparency = 1
                        rl.Text = tostring(o)
                        rl.Font = Enum.Font.GothamMedium
                        rl.TextSize = 11
                        rl.TextXAlignment = Enum.TextXAlignment.Left

                        table.insert(rows, {Val = o, RingStroke = rs, Dot = dot, Lbl = rl})
                        btn.MouseButton1Click:Connect(function()
                            PlaySound("toggle")
                            Set(o)
                        end)
                    end

                    Library.Items[flag] = {Set = Set}
                    Library:OnThemeChanged(Sync)
                    Set(def)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 19. LISTBOX (Scrollable ImGui Item List) //--
                function Box:AddListBox(cfg)
                    local title = cfg.Title or "List"
                    local iconId = cfg.Icon
                    local values = cfg.Values or {}
                    local def = cfg.Default or values[1]
                    local listH = cfg.Height or 88
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, listH + 18)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -tx, 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local frame = Instance.new("Frame", wrap)
                    frame.Size = UDim2.new(1, 0, 0, listH)
                    frame.Position = UDim2.new(0, 0, 0, 17)
                    frame.ClipsDescendants = true
                    BindTheme(frame, "BackgroundColor3", "Window")
                    MakeCorner(frame, 4)
                    MakeStroke(frame, 1, "Border")

                    local sf = Instance.new("ScrollingFrame", frame)
                    sf.Size = UDim2.new(1, 0, 1, 0)
                    sf.BackgroundTransparency = 1
                    sf.BorderSizePixel = 0
                    sf.ScrollBarThickness = 2
                    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
                    BindTheme(sf, "ScrollBarImageColor3", "Accent")
                    local sl = Instance.new("UIListLayout", sf)
                    sl.Padding = UDim.new(0, 2)
                    local sp = Instance.new("UIPadding", sf)
                    sp.PaddingTop = UDim.new(0, 3)
                    sp.PaddingBottom = UDim.new(0, 3)
                    sp.PaddingLeft = UDim.new(0, 3)
                    sp.PaddingRight = UDim.new(0, 5)

                    local current = def
                    local rows = {}

                    local function Sync()
                        for _, r in ipairs(rows) do
                            local on = (r.Val == current)
                            r.Btn.BackgroundColor3 = on and Library.Theme.Accent or Library.Theme.Control
                            r.Btn.BackgroundTransparency = on and 0 or 1
                            r.Lbl.TextColor3 = on and ContrastOnColor(Library.Theme.Accent) or Library.Theme.Text
                        end
                    end

                    local function Set(v)
                        current = v
                        Library.Flags[flag] = v
                        Sync()
                        pcall(cb, v)
                    end

                    local function Refresh(newVals)
                        rows = {}
                        for _, c in ipairs(sf:GetChildren()) do
                            if c:IsA("TextButton") then c:Destroy() end
                        end
                        for _, v in ipairs(newVals or {}) do
                            local b = Instance.new("TextButton", sf)
                            b.Size = UDim2.new(1, 0, 0, 22)
                            b.Text = ""
                            b.AutoButtonColor = false
                            b.BackgroundTransparency = 1
                            MakeCorner(b, 3)

                            local rl = Instance.new("TextLabel", b)
                            rl.Size = UDim2.new(1, -10, 1, 0)
                            rl.Position = UDim2.new(0, 6, 0, 0)
                            rl.BackgroundTransparency = 1
                            rl.Text = tostring(v)
                            rl.Font = Enum.Font.GothamMedium
                            rl.TextSize = 11
                            rl.TextTruncate = Enum.TextTruncate.AtEnd
                            rl.TextXAlignment = Enum.TextXAlignment.Left

                            table.insert(rows, {Val = v, Btn = b, Lbl = rl})
                            b.MouseButton1Click:Connect(function()
                                PlaySound("click")
                                Set(v)
                            end)
                        end
                        Sync()
                    end

                    Library.Items[flag] = {Set = Set, Refresh = Refresh}
                    Library.Flags[flag] = def
                    Library:OnThemeChanged(Sync)
                    Refresh(values)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 20. SELECTABLE ROW //--
                function Box:AddSelectable(cfg)
                    local title = cfg.Title or "Selectable"
                    local iconId = cfg.Icon
                    local def = (cfg.Default == true)
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local btn = Instance.new("TextButton", Container)
                    btn.Size = UDim2.new(1, 0, 0, 24)
                    btn.Text = ""
                    btn.AutoButtonColor = false
                    MakeCorner(btn, 4)
                    local st = MakeStroke(btn, 1, "Border")

                    local tx = 8
                    local ic = nil
                    if iconId then
                        ic = Instance.new("ImageLabel", btn)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 8, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        tx = 25
                    end

                    local lbl = Instance.new("TextLabel", btn)
                    lbl.Size = UDim2.new(1, -(tx + 24), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left

                    local ck = Instance.new("ImageLabel", btn)
                    ck.Size = UDim2.new(0, 11, 0, 11)
                    ck.Position = UDim2.new(1, -18, 0.5, -5)
                    ck.BackgroundTransparency = 1
                    ck.Image = ResolveIcon("check")

                    local function Apply(v, inst)
                        local d = inst and 0 or 0.14
                        Tween(btn, {BackgroundColor3 = v and Library.Theme.Accent or Library.Theme.Control}, d)
                        Tween(st, {Color = v and Library.Theme.Accent or Library.Theme.Border}, d)
                        local fg = v and ContrastOnColor(Library.Theme.Accent) or Library.Theme.TextMuted
                        Tween(lbl, {TextColor3 = fg}, d)
                        if ic then Tween(ic, {ImageColor3 = fg}, d) end
                        ck.Visible = v
                        ck.ImageColor3 = fg
                    end

                    local function Set(v)
                        v = (v == true)
                        Library.Flags[flag] = v
                        Apply(v, false)
                        pcall(cb, v)
                    end

                    Library.Flags[flag] = def
                    Library.Items[flag] = {Set = Set}
                    Apply(def, true)
                    Library:OnThemeChanged(function() if btn and btn.Parent then Apply(Library.Flags[flag] == true, true) end end)
                    btn.MouseButton1Click:Connect(function() PlaySound("toggle") Set(not Library.Flags[flag]) end)
                    Register(title)
                    return Library.Items[flag]
                end

                --// 21. STATUS BADGE (Key + Monospace Status Pill) //--
                function Box:AddStatusBadge(cfg)
                    cfg = cfg or {}
                    local title = cfg.Title or "Status"
                    local value = cfg.Value or "READY"
                    local status = cfg.Status or "info"
                    local iconId = cfg.Icon

                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 22)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", row)
                    lbl.Size = UDim2.new(1, -(tx + 78), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.Gotham
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local pill = Instance.new("Frame", row)
                    pill.AnchorPoint = Vector2.new(1, 0.5)
                    pill.Position = UDim2.new(1, 0, 0.5, 0)
                    pill.Size = UDim2.new(0, 0, 0, 18)
                    pill.AutomaticSize = Enum.AutomaticSize.X
                    BindTheme(pill, "BackgroundColor3", "Control")
                    MakeCorner(pill, 3)
                    local pStroke = MakeStroke(pill, 1, "Border")
                    local pPad = Instance.new("UIPadding", pill)
                    pPad.PaddingLeft = UDim.new(0, 6)
                    pPad.PaddingRight = UDim.new(0, 6)

                    local vLbl = Instance.new("TextLabel", pill)
                    vLbl.Size = UDim2.new(0, 0, 1, 0)
                    vLbl.AutomaticSize = Enum.AutomaticSize.X
                    vLbl.BackgroundTransparency = 1
                    vLbl.Font = Enum.Font.Code
                    vLbl.TextSize = 10

                    local function Set(val, st)
                        if val then vLbl.Text = tostring(val) end
                        local k = "Accent"
                        if st == "success" then k = "Success"
                        elseif st == "warn" then k = "Warning"
                        elseif st == "error" then k = "Danger"
                        end
                        local col = Library.Theme[k] or Library.Theme.Accent
                        vLbl.TextColor3 = col
                        pStroke.Color = col
                    end
                    Set(value, status)
                    return { Set = Set }
                end

                --// 22. COPY BUTTON (One-Tap Clipboard Copy) //--
                function Box:AddCopyButton(cfg)
                    cfg = cfg or {}
                    local title = cfg.Title or "Copy"
                    local textToCopy = cfg.TextToCopy or ""
                    local iconId = cfg.Icon or "copy"

                    local b = Instance.new("TextButton", Container)
                    b.Size = UDim2.new(1, 0, 0, 26)
                    b.Text = ""
                    b.AutoButtonColor = false
                    BindTheme(b, "BackgroundColor3", "Control")
                    MakeCorner(b, 4)
                    local st = MakeStroke(b, 1, "Border")
                    AttachPressAnim(b)

                    local ic = Instance.new("ImageLabel", b)
                    ic.Size = UDim2.new(0, 12, 0, 12)
                    ic.Position = UDim2.new(0, 9, 0.5, -6)
                    ic.BackgroundTransparency = 1
                    ic.Image = ResolveIcon(iconId)
                    BindTheme(ic, "ImageColor3", "Accent")

                    local tl = Instance.new("TextLabel", b)
                    tl.Size = UDim2.new(1, -30, 1, 0)
                    tl.Position = UDim2.new(0, 26, 0, 0)
                    tl.BackgroundTransparency = 1
                    tl.Text = title
                    tl.Font = Enum.Font.GothamMedium
                    tl.TextSize = 11
                    tl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(tl, "TextColor3", "Text")

                    b.MouseButton1Click:Connect(function()
                        PlaySound("click")
                        if setclipboard then pcall(setclipboard, tostring(textToCopy)) end
                        tl.Text = "Скопировано!"
                        Tween(st, {Color = Library.Theme.Success}, 0.14)
                        Library:Notify("Clipboard", "Скопировано в буфер обмена", 1.8, "success")
                        task.delay(1.2, function()
                            if tl and tl.Parent then tl.Text = title end
                            if st and st.Parent then Tween(st, {Color = Library.Theme.Border}, 0.14) end
                        end)
                    end)
                    Register(title)
                    return b
                end

                --// 23. INPUT NUMBER (Editable Numeric Field with - / +) //--
                function Box:AddInputNumber(cfg)
                    local title = cfg.Title or "Number"
                    local iconId = cfg.Icon
                    local minV = cfg.Min or -9999
                    local maxV = cfg.Max or 9999
                    local step = cfg.Step or 1
                    local def = math.clamp(cfg.Default or 0, minV, maxV)
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local row = Instance.new("Frame", Container)
                    row.Size = UDim2.new(1, 0, 0, 26)
                    row.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", row)
                        ic.Size = UDim2.new(0, 13, 0, 13)
                        ic.Position = UDim2.new(0, 0, 0.5, -6)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 18
                    end

                    local lbl = Instance.new("TextLabel", row)
                    lbl.Size = UDim2.new(1, -(tx + 108), 1, 0)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local box = Instance.new("Frame", row)
                    box.Size = UDim2.new(0, 102, 0, 22)
                    box.Position = UDim2.new(1, -102, 0.5, -11)
                    BindTheme(box, "BackgroundColor3", "Control")
                    MakeCorner(box, 4)
                    local st = MakeStroke(box, 1, "Border")

                    local minus = Instance.new("TextButton", box)
                    minus.Size = UDim2.new(0, 22, 1, 0)
                    minus.BackgroundTransparency = 1
                    minus.Text = "-"
                    minus.Font = Enum.Font.GothamBold
                    minus.TextSize = 13
                    BindTheme(minus, "TextColor3", "TextMuted")

                    local numBox = Instance.new("TextBox", box)
                    numBox.Size = UDim2.new(1, -44, 1, 0)
                    numBox.Position = UDim2.new(0, 22, 0, 0)
                    numBox.BackgroundTransparency = 1
                    numBox.Text = tostring(def)
                    numBox.Font = Enum.Font.Code
                    numBox.TextSize = 11
                    numBox.ClearTextOnFocus = false
                    BindTheme(numBox, "TextColor3", "Text")

                    local plus = Instance.new("TextButton", box)
                    plus.Size = UDim2.new(0, 22, 1, 0)
                    plus.Position = UDim2.new(1, -22, 0, 0)
                    plus.BackgroundTransparency = 1
                    plus.Text = "+"
                    plus.Font = Enum.Font.GothamBold
                    plus.TextSize = 13
                    BindTheme(plus, "TextColor3", "TextMuted")

                    local function Set(v)
                        v = math.clamp(tonumber(v) or def, minV, maxV)
                        v = math.floor(v * 1000 + 0.5) / 1000
                        Library.Flags[flag] = v
                        numBox.Text = tostring(v)
                        pcall(cb, v)
                    end

                    numBox.Focused:Connect(function() Tween(st, {Color = Library.Theme.Accent}, 0.12) end)
                    numBox.FocusLost:Connect(function()
                        Tween(st, {Color = Library.Theme.Border}, 0.12)
                        Set(tonumber(numBox.Text) or Library.Flags[flag] or def)
                    end)
                    minus.MouseButton1Click:Connect(function() PlaySound("click") Set((Library.Flags[flag] or def) - step) end)
                    plus.MouseButton1Click:Connect(function() PlaySound("click") Set((Library.Flags[flag] or def) + step) end)

                    Library.Flags[flag] = def
                    Library.Items[flag] = {Set = Set}
                    Register(title)
                    return Library.Items[flag]
                end

                --// 24. MULTI-LINE TEXTBOX //--
                function Box:AddMultiLineTextbox(cfg)
                    local title = cfg.Title or "Notes"
                    local iconId = cfg.Icon
                    local ph = cfg.Placeholder or "Введите текст..."
                    local h = cfg.Height or 64
                    local cb = cfg.Callback or function() end
                    local flag = cfg.Flag or title

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, h + 18)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "TextDim")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -tx, 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local holder = Instance.new("Frame", wrap)
                    holder.Size = UDim2.new(1, 0, 0, h)
                    holder.Position = UDim2.new(0, 0, 0, 17)
                    BindTheme(holder, "BackgroundColor3", "Control")
                    MakeCorner(holder, 4)
                    local st = MakeStroke(holder, 1, "Border")

                    local tb = Instance.new("TextBox", holder)
                    tb.Size = UDim2.new(1, -12, 1, -8)
                    tb.Position = UDim2.new(0, 6, 0, 4)
                    tb.BackgroundTransparency = 1
                    tb.MultiLine = true
                    tb.TextWrapped = true
                    tb.Text = tostring(cfg.Default or "")
                    tb.PlaceholderText = ph
                    tb.Font = Enum.Font.Code
                    tb.TextSize = 10
                    tb.TextXAlignment = Enum.TextXAlignment.Left
                    tb.TextYAlignment = Enum.TextYAlignment.Top
                    tb.ClearTextOnFocus = false
                    BindTheme(tb, "TextColor3", "Text")
                    BindTheme(tb, "PlaceholderColor3", "TextDim")

                    tb.Focused:Connect(function() Tween(st, {Color = Library.Theme.Accent}, 0.12) end)
                    tb.FocusLost:Connect(function()
                        Tween(st, {Color = Library.Theme.Border}, 0.12)
                        Library.Flags[flag] = tb.Text
                        pcall(cb, tb.Text)
                    end)

                    Library.Flags[flag] = tb.Text
                    Library.Items[flag] = {
                        Set = function(v) tb.Text = tostring(v or ""); Library.Flags[flag] = tb.Text; pcall(cb, tb.Text) end
                    }
                    Register(title)
                    return Library.Items[flag]
                end

                --// 25. IMGUI DATA TABLE //--
                function Box:AddTable(cfg)
                    cfg = cfg or {}
                    local headers = cfg.Headers or {"Key", "Value"}
                    local rows = cfg.Rows or {}
                    local cols = math.max(#headers, 1)

                    local tbl = Instance.new("Frame", Container)
                    tbl.Size = UDim2.new(1, 0, 0, 0)
                    tbl.AutomaticSize = Enum.AutomaticSize.Y
                    tbl.ClipsDescendants = true
                    BindTheme(tbl, "BackgroundColor3", "Window")
                    MakeCorner(tbl, 4)
                    MakeStroke(tbl, 1, "Border")
                    local tl = Instance.new("UIListLayout", tbl)
                    tl.SortOrder = Enum.SortOrder.LayoutOrder

                    local function MakeRow(cells, isHeader, idx)
                        local r = Instance.new("Frame", tbl)
                        r.LayoutOrder = idx
                        r.Size = UDim2.new(1, 0, 0, isHeader and 22 or 20)
                        r.BorderSizePixel = 0
                        if isHeader then
                            BindTheme(r, "BackgroundColor3", "PanelHeader")
                        else
                            r.BackgroundTransparency = (idx % 2 == 0) and 0.65 or 1
                            BindTheme(r, "BackgroundColor3", "Control")
                        end
                        for c = 1, cols do
                            local cell = Instance.new("TextLabel", r)
                            cell.Size = UDim2.new(1 / cols, -8, 1, 0)
                            cell.Position = UDim2.new((c - 1) / cols, 4, 0, 0)
                            cell.BackgroundTransparency = 1
                            cell.Text = tostring(cells[c] or "")
                            cell.Font = isHeader and Enum.Font.GothamBold or Enum.Font.Code
                            cell.TextSize = 10
                            cell.TextTruncate = Enum.TextTruncate.AtEnd
                            cell.TextXAlignment = Enum.TextXAlignment.Left
                            BindTheme(cell, "TextColor3", isHeader and "Text" or "TextMuted")
                        end
                    end

                    MakeRow(headers, true, 0)
                    for i, rowData in ipairs(rows) do
                        MakeRow(rowData, false, i)
                    end
                    return tbl
                end

                --// 26. LIVE IMGUI PLOT LINES (Sparkline Bar Graph) //--
                function Box:AddPlotLines(cfg)
                    cfg = cfg or {}
                    local title = cfg.Title or "Plot"
                    local iconId = cfg.Icon
                    local values = cfg.Values or {30, 45, 52, 48, 60, 58, 62, 55, 60, 64, 59, 60}
                    local plotH = cfg.Height or 48
                    local minV = cfg.Min or 0
                    local maxV = cfg.Max or 100
                    local overlay = cfg.Overlay or ""

                    local wrap = Instance.new("Frame", Container)
                    wrap.Size = UDim2.new(1, 0, 0, plotH + 18)
                    wrap.BackgroundTransparency = 1

                    local tx = 0
                    if iconId then
                        local ic = Instance.new("ImageLabel", wrap)
                        ic.Size = UDim2.new(0, 12, 0, 12)
                        ic.Position = UDim2.new(0, 0, 0, 1)
                        ic.BackgroundTransparency = 1
                        ic.Image = ResolveIcon(iconId)
                        BindTheme(ic, "ImageColor3", "Accent")
                        tx = 17
                    end

                    local lbl = Instance.new("TextLabel", wrap)
                    lbl.Size = UDim2.new(1, -(tx + 72), 0, 14)
                    lbl.Position = UDim2.new(0, tx, 0, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = title
                    lbl.Font = Enum.Font.GothamMedium
                    lbl.TextSize = 11
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    BindTheme(lbl, "TextColor3", "TextMuted")

                    local ovLbl = Instance.new("TextLabel", wrap)
                    ovLbl.Size = UDim2.new(0, 70, 0, 14)
                    ovLbl.Position = UDim2.new(1, -70, 0, 0)
                    ovLbl.BackgroundTransparency = 1
                    ovLbl.Text = overlay
                    ovLbl.Font = Enum.Font.Code
                    ovLbl.TextSize = 10
                    ovLbl.TextXAlignment = Enum.TextXAlignment.Right
                    BindTheme(ovLbl, "TextColor3", "Accent")

                    local canvas = Instance.new("Frame", wrap)
                    canvas.Size = UDim2.new(1, 0, 0, plotH)
                    canvas.Position = UDim2.new(0, 0, 0, 17)
                    canvas.ClipsDescendants = true
                    BindTheme(canvas, "BackgroundColor3", "Window")
                    MakeCorner(canvas, 4)
                    MakeStroke(canvas, 1, "Border")

                    -- Subtle mid gridline
                    local grid = Instance.new("Frame", canvas)
                    grid.Size = UDim2.new(1, -8, 0, 1)
                    grid.Position = UDim2.new(0, 4, 0.5, 0)
                    grid.BackgroundTransparency = 0.65
                    grid.BorderSizePixel = 0
                    BindTheme(grid, "BackgroundColor3", "Border")

                    local barsHolder = Instance.new("Frame", canvas)
                    barsHolder.Size = UDim2.new(1, -8, 1, -8)
                    barsHolder.Position = UDim2.new(0, 4, 0, 4)
                    barsHolder.BackgroundTransparency = 1

                    local bars = {}
                    local function Render(vals, newOv)
                        if newOv ~= nil then ovLbl.Text = tostring(newOv) end
                        local count = math.max(#vals, 1)
                        local span = math.max(maxV - minV, 0.001)
                        while #bars < count do
                            local b = Instance.new("Frame", barsHolder)
                            b.AnchorPoint = Vector2.new(0, 1)
                            b.BorderSizePixel = 0
                            BindTheme(b, "BackgroundColor3", "Accent")
                            MakeCorner(b, 1)
                            table.insert(bars, b)
                        end
                        for i = 1, #bars do
                            local b = bars[i]
                            if i <= count then
                                b.Visible = true
                                local norm = math.clamp((vals[i] - minV) / span, 0.05, 1)
                                b.Position = UDim2.new((i - 1) / count, 1, 1, 0)
                                b.Size = UDim2.new(1 / count, -2, norm, 0)
                                b.BackgroundTransparency = (i == count) and 0 or 0.30
                            else
                                b.Visible = false
                            end
                        end
                    end

                    local buf = {}
                    for _, v in ipairs(values) do table.insert(buf, v) end
                    Render(buf, overlay)

                    Register(title)
                    return {
                        SetValues = function(newVals, newOv)
                            buf = {}
                            for _, v in ipairs(newVals or {}) do table.insert(buf, v) end
                            Render(buf, newOv)
                        end,
                        Push = function(val, newOv)
                            table.insert(buf, tonumber(val) or 0)
                            if #buf > 24 then table.remove(buf, 1) end
                            Render(buf, newOv)
                        end
                    }
                end

                return Box
            end

            --// IMGUI COLLAPSIBLE CHILD PANEL (GROUPBOX) //--
            function SubAPI:Groupbox(BoxTitle, Side, IconId, Options)
                Side = Side or "Left"
                Options = Options or {}
                local collapsible = (Options.Collapsible ~= false)
                local defaultOpen = (Options.DefaultOpen ~= false)
                local hasToggle   = (type(Options.Toggle) == "table")
                local parentCol = IsSingle and SingleCol or ((Side == "Right") and RightCol or LeftCol)

                local Panel = Instance.new("Frame", parentCol)
                Panel.Name = "Panel_" .. tostring(BoxTitle)
                Panel.Size = UDim2.new(1, 0, 0, defaultOpen and 36 or 28)
                Panel.AutomaticSize = defaultOpen and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
                Panel.BackgroundTransparency = 0.14
                Panel.BorderSizePixel = 0
                BindTheme(Panel, "BackgroundColor3", "Panel")
                MakeCorner(Panel, 7)
                local PanelStroke = MakeStroke(Panel, 1, "Border")

                -- Premium Glass Vertical Gradient on Card
                local PanelGrad = Instance.new("UIGradient", Panel)
                PanelGrad.Rotation = 90
                local PanelStrokeGrad = Instance.new("UIGradient", PanelStroke)
                PanelStrokeGrad.Rotation = 135
                local function SyncPanelGlass()
                    local p = Library.Theme.Panel
                    PanelGrad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.0, BlendColor(p, Library.Theme.Accent, 0.06)),
                        ColorSequenceKeypoint.new(0.4, p),
                        ColorSequenceKeypoint.new(1.0, ShiftColor(p, 0.78))
                    })
                    PanelStrokeGrad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.0, BlendColor(Library.Theme.Border, Library.Theme.Accent, 0.45)),
                        ColorSequenceKeypoint.new(0.45, Library.Theme.Border),
                        ColorSequenceKeypoint.new(1.0, BlendColor(Library.Theme.Border, Library.Theme.Accent, 0.15))
                    })
                end
                SyncPanelGlass()
                Library:OnThemeChanged(function() if Panel and Panel.Parent then SyncPanelGlass() end end)

                table.insert(Boxes, {Frame = Panel, Side = Side})
                Panel.LayoutOrder = #Boxes

                -- Panel Header (28px, glass header with subtle warm left wash)
                local PHead = Instance.new("Frame", Panel)
                PHead.Size = UDim2.new(1, 0, 0, 28)
                PHead.BackgroundTransparency = 0.12
                PHead.BorderSizePixel = 0
                BindTheme(PHead, "BackgroundColor3", "PanelHeader")
                MakeCorner(PHead, 7)

                local PHeadGrad = Instance.new("UIGradient", PHead)
                PHeadGrad.Rotation = 0
                local function SyncHeadGrad()
                    local hCol = Library.Theme.PanelHeader
                    PHeadGrad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.0, BlendColor(hCol, Library.Theme.Accent, 0.14)),
                        ColorSequenceKeypoint.new(0.45, hCol),
                        ColorSequenceKeypoint.new(1.0, hCol)
                    })
                end
                SyncHeadGrad()
                Library:OnThemeChanged(function() if PHead and PHead.Parent then SyncHeadGrad() end end)

                local PHeadMask = Instance.new("Frame", PHead)
                PHeadMask.Size = UDim2.new(1, 0, 0, 6)
                PHeadMask.Position = UDim2.new(0, 0, 1, -6)
                PHeadMask.BorderSizePixel = 0
                PHeadMask.Visible = defaultOpen
                BindTheme(PHeadMask, "BackgroundColor3", "PanelHeader")

                local PHeadLine = Instance.new("Frame", PHead)
                PHeadLine.Size = UDim2.new(1, 0, 0, 1)
                PHeadLine.Position = UDim2.new(0, 0, 1, -1)
                PHeadLine.BorderSizePixel = 0
                PHeadLine.Visible = defaultOpen
                BindTheme(PHeadLine, "BackgroundColor3", "Border")

                local AccentMark = Instance.new("Frame", PHead)
                AccentMark.Size = UDim2.new(0, 2, 0, 12)
                AccentMark.Position = UDim2.new(0, 8, 0.5, -6)
                AccentMark.BorderSizePixel = 0
                BindTheme(AccentMark, "BackgroundColor3", "Accent")

                local textX = 16
                if IconId then
                    local PIco = Instance.new("ImageLabel", PHead)
                    PIco.Size = UDim2.new(0, 12, 0, 12)
                    PIco.Position = UDim2.new(0, 15, 0.5, -6)
                    PIco.BackgroundTransparency = 1
                    PIco.Image = ResolveIcon(IconId)
                    BindTheme(PIco, "ImageColor3", "Accent")
                    textX = 32
                end

                local rightReserve = 8 + (collapsible and 24 or 0) + (hasToggle and 38 or 0)
                local PTitle = Instance.new("TextLabel", PHead)
                PTitle.Size = UDim2.new(1, -(textX + rightReserve), 1, 0)
                PTitle.Position = UDim2.new(0, textX, 0, 0)
                PTitle.BackgroundTransparency = 1
                PTitle.Text = tostring(BoxTitle)
                PTitle.Font = Enum.Font.GothamBold
                PTitle.TextSize = 11
                PTitle.TextTruncate = Enum.TextTruncate.AtEnd
                PTitle.TextXAlignment = Enum.TextXAlignment.Left
                BindTheme(PTitle, "TextColor3", "Text")

                local Container = Instance.new("Frame", Panel)
                Container.Name = "Content"
                Container.Size = UDim2.new(1, 0, 0, 0)
                Container.Position = UDim2.new(0, 0, 0, 28)
                Container.AutomaticSize = Enum.AutomaticSize.Y
                Container.BackgroundTransparency = 1
                Container.Visible = defaultOpen

                local CLay = Instance.new("UIListLayout", Container)
                CLay.SortOrder = Enum.SortOrder.LayoutOrder
                CLay.Padding = UDim.new(0, 7)

                local CPad = Instance.new("UIPadding", Container)
                CPad.PaddingTop = UDim.new(0, 8)
                CPad.PaddingBottom = UDim.new(0, 9)
                CPad.PaddingLeft = UDim.new(0, 10)
                CPad.PaddingRight = UDim.new(0, 10)

                -- Collapsible Arrow Button (Right side of header)
                local isPanelOpen = defaultOpen
                local SetPanelOpen = function() end
                if collapsible then
                    local colHit = Instance.new("TextButton", PHead)
                    colHit.Size = UDim2.new(1, hasToggle and -66 or 0, 1, 0)
                    colHit.BackgroundTransparency = 1
                    colHit.Text = ""
                    colHit.AutoButtonColor = false
                    colHit.ZIndex = 3

                    local chevBtn = Instance.new("TextButton", PHead)
                    chevBtn.Size = UDim2.new(0, 22, 0, 22)
                    chevBtn.Position = UDim2.new(1, -26, 0.5, -11)
                    chevBtn.BackgroundTransparency = 1
                    chevBtn.Text = ""
                    chevBtn.AutoButtonColor = false
                    chevBtn.ZIndex = 5

                    local chevIco = Instance.new("ImageLabel", chevBtn)
                    chevIco.Size = UDim2.new(0, 12, 0, 12)
                    chevIco.Position = UDim2.new(0.5, -6, 0.5, -6)
                    chevIco.BackgroundTransparency = 1
                    chevIco.Image = ResolveIcon("chevron-down")
                    chevIco.Rotation = defaultOpen and 0 or -90
                    BindTheme(chevIco, "ImageColor3", "TextMuted")

                    SetPanelOpen = function(v, inst)
                        isPanelOpen = (v == true)
                        Container.Visible = isPanelOpen
                        PHeadMask.Visible = isPanelOpen
                        PHeadLine.Visible = isPanelOpen
                        Panel.AutomaticSize = isPanelOpen and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
                        Panel.Size = UDim2.new(1, 0, 0, isPanelOpen and 36 or 28)
                        local d = inst and 0 or 0.16
                        Tween(chevIco, {
                            Rotation = isPanelOpen and 0 or -90,
                            ImageColor3 = isPanelOpen and Library.Theme.TextMuted or Library.Theme.Accent
                        }, d, Enum.EasingStyle.Quart)
                    end

                    local function ToggleCollapse()
                        PlaySound("click")
                        SetPanelOpen(not isPanelOpen, false)
                    end
                    colHit.MouseButton1Click:Connect(ToggleCollapse)
                    chevBtn.MouseButton1Click:Connect(ToggleCollapse)

                    colHit.MouseEnter:Connect(function()
                        Tween(PanelStroke, {Color = Library.Theme.ControlHover}, 0.12)
                        Tween(chevIco, {ImageColor3 = Library.Theme.Text}, 0.12)
                    end)
                    colHit.MouseLeave:Connect(function()
                        Tween(PanelStroke, {Color = Library.Theme.Border}, 0.12)
                        Tween(chevIco, {ImageColor3 = isPanelOpen and Library.Theme.TextMuted or Library.Theme.Accent}, 0.12)
                    end)
                end

                -- Optional Master Toggle inside Groupbox Header
                if hasToggle then
                    local tcfg = Options.Toggle
                    local hFlag = tcfg.Flag or (tostring(BoxTitle) .. "_Enabled")
                    local hDef = (tcfg.Default == true)
                    local hCb = tcfg.Callback or function() end

                    local hBtn = Instance.new("TextButton", PHead)
                    hBtn.Size = UDim2.new(0, 32, 0, 18)
                    hBtn.Position = UDim2.new(1, collapsible and -62 or -40, 0.5, -9)
                    hBtn.BackgroundTransparency = 1
                    hBtn.Text = ""
                    hBtn.AutoButtonColor = false
                    hBtn.ZIndex = 6

                    local hTrack = Instance.new("Frame", hBtn)
                    hTrack.Size = UDim2.new(0, 28, 0, 14)
                    hTrack.Position = UDim2.new(0.5, -14, 0.5, -7)
                    hTrack.BorderSizePixel = 0
                    MakeCorner(hTrack, 7)
                    local hStroke = MakeStroke(hTrack, 1, "Border")

                    local hKnob = Instance.new("Frame", hTrack)
                    hKnob.AnchorPoint = Vector2.new(0, 0.5)
                    hKnob.Size = UDim2.new(0, 10, 0, 10)
                    hKnob.Position = UDim2.new(0, 2, 0.5, 0)
                    hKnob.BorderSizePixel = 0
                    MakeCorner(hKnob, 5)

                    local function ApplyH(v, inst)
                        local d = inst and 0 or 0.14
                        Tween(hTrack, {BackgroundColor3 = v and Library.Theme.Accent or Library.Theme.Control}, d)
                        Tween(hStroke, {Color = v and Library.Theme.Accent or Library.Theme.Border}, d)
                        Tween(hKnob, {
                            Position = v and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                            BackgroundColor3 = v and ContrastOnColor(Library.Theme.Accent) or Library.Theme.TextMuted
                        }, d, Enum.EasingStyle.Back)
                    end
                    local function SetH(v)
                        v = (v == true)
                        Library.Flags[hFlag] = v
                        ApplyH(v, false)
                        pcall(hCb, v)
                    end
                    Library.Flags[hFlag] = hDef
                    Library.Items[hFlag] = {Set = SetH}
                    ApplyH(hDef, true)
                    Library:OnThemeChanged(function()
                        if hBtn and hBtn.Parent then ApplyH(Library.Flags[hFlag] == true, true) end
                    end)
                    hBtn.MouseButton1Click:Connect(function()
                        PlaySound("toggle")
                        SetH(not Library.Flags[hFlag])
                    end)
                end

                local boxApi = BuildBoxControls(Container)
                boxApi.SetOpen = function(v) SetPanelOpen(v, false) end
                boxApi.IsOpen = function() return isPanelOpen end
                return boxApi
            end

            return SubAPI
        end

        function TabAPI:SubTab(subName)
            ExplicitCount = ExplicitCount + 1
            RefreshSubBar()
            return CreateSub(subName)
        end

        function TabAPI:Groupbox(BoxTitle, Side, IconId, Options)
            if not ImplicitSub then
                ImplicitSub = CreateSub("Main")
                RefreshSubBar()
            end
            return ImplicitSub:Groupbox(BoxTitle, Side, IconId, Options)
        end

        return TabAPI
    end

    return WindowAPI
end

return Library
