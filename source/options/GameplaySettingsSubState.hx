package options;

class GameplaySettingsSubState extends BaseOptionsMenu
{
	public function new()
	{
		title = Language.getPhrase('options.menus.gameplay.title', Language.getPhrase('gameplay_menu', 'Gameplay Settings'));
		rpcTitle = Language.getPhrase('options.menus.gameplay.presence', 'Gameplay Settings Menu'); // for Discord Rich Presence

		// I'd suggest using "Downscroll" as an example for making your own option since it is the simplest here
		var option:Option = new Option('Downscroll', // Name
			'If checked, notes go Down instead of Up, simple enough.', // Description
			'downScroll', // Save data variable name
			BOOL); // Variable type
		addOption(option);

		var option:Option = new Option('Middlescroll', 'If checked, your notes get centered.', 'middleScroll', BOOL);
		addOption(option);

		var option:Option = new Option('Opponent Notes', 'If unchecked, opponent notes get hidden.', 'opponentStrums', BOOL);
		addOption(option);

		var option:Option = new Option('Ghost Tapping', "If checked, you won't get misses from pressing keys\nwhile there are no notes able to be hit.",
			'ghostTapping', BOOL);
		addOption(option);

		var option:Option = new Option('Hitsound', 'Play a sound when pressing a key or hitting a note.', 'hitsoundEnabled', BOOL);
		addOption(option);
		option.onChange = refreshOptionAlphas;

		var option:Option = new Option('Hitsound Trigger', 'Choose whether hitsounds play on key presses or note hits.', 'hitsoundMode', STRING,
			['Notes', 'Keys']);
		option.selectableCondition = function() return ClientPrefs.data.hitsoundEnabled;
		addOption(option);

		var option:Option = new Option('Bad and Shit Break Combo',
			"If checked, hitting Bad or Shit notes will break your combo\nand count as Combo Breaks instead of just Misses.", 'badShitBreakCombo', BOOL);
		addOption(option);

		var option:Option = new Option('Auto Pause', "If checked, the game automatically pauses if the screen isn't on focus.", 'autoPause', BOOL);
		addOption(option);
		option.onChange = onChangeAutoPause;

		var option:Option = new Option('Difficulty Source', 'Choose difficulties from the week JSON or the song chart files.',
			'difficultySource', STRING, ['Charts', 'Week JSON'], 'difficulty_source');
		addOption(option);

		#if MODS_ALLOWED
		var option:Option = new Option('Mod & Script Security',
			'Optional protection that scans mod .lua/.hx scripts before they run.\nYou can still play normally and stay safer, but false positives may block some safe scripts.',
			'modSecure', BOOL);
		option.onChange = onChangeModSecurity;
		addOption(option);
		#end

		#if windows
		var option:Option = new Option('Windows GDI Effects',
			'Allows Windows desktop GDI effects. Keep disabled unless you explicitly want mods to use them.', 'windowsGDIEffects', BOOL);
		addOption(option);
		option.onChange = onChangeWindowsGDIEffects;
		#end

		var option:Option = new Option('Pop Up Score',
			"If unchecked, hitting notes won't make \"sick\", \"good\".. and combo popups\n(Useful for low end " + Main.platform + ").", 'popUpRating', BOOL);
		addOption(option);

		var option:Option = new Option('Disable Reset Button', "If checked, pressing Reset won't do anything.", 'noReset', BOOL);
		addOption(option);

		#if mobile
		var option:Option = new Option('Game Over Vibration', "If checked, your device will vibrate at game over.", 'gameOverVibration', BOOL);
		addOption(option);
		option.onChange = onChangeVibration;
		#end

		var option:Option = new Option('Sustains as One Note',
			"If checked, Hold Notes can't be pressed if you miss,\nand count as a single Hit/Miss.\nUncheck this if you prefer the old Input System.",
			'guitarHeroSustains', BOOL);
		addOption(option);

		var option:Option = new Option('Rating Offset',
			'Changes how late/early you have to hit for a "Peak!!"\nHigher values mean you have to hit later.', 'ratingOffset', INT);
		option.displayFormat = '%vms';
		option.scrollSpeed = 20;
		option.minValue = -30;
		option.maxValue = 30;
		addOption(option);

		var option:Option = new Option('Use Peak Rating', 'If checked, adds a tighter "Peak!!" judgement above Sick.', 'usePeakRating', BOOL,
			null, 'use_peak_rating');
		addOption(option);

		var option:Option = new Option('Over Accuracy',
			'If checked, perfect play can push accuracy past 100%, up to 200% by the end of the song.', 'overAccuracy', BOOL, null,
			'over_accuracy');
		addOption(option);

		var option:Option = new Option('Peak!! Hit Window', 'Changes the amount of time you have\nfor hitting a "Peak!!" in milliseconds.',
			'peakWindow', FLOAT);
		option.displayFormat = '%vms';
		option.scrollSpeed = 5;
		option.minValue = 15.0;
		option.maxValue = 25.0;
		option.changeValue = 0.1;
		option.selectableCondition = function() return ClientPrefs.data.usePeakRating;
		addOption(option);

		var option:Option = new Option('Sick! Hit Window', 'Changes the amount of time you have\nfor hitting a "Sick!" in milliseconds.', 'sickWindow', FLOAT);
		option.displayFormat = '%vms';
		option.scrollSpeed = 15;
		option.minValue = 15.0;
		option.maxValue = 45.0;
		option.changeValue = 0.1;
		addOption(option);

		var option:Option = new Option('Good Hit Window', 'Changes the amount of time you have\nfor hitting a "Good" in milliseconds.', 'goodWindow', FLOAT);
		option.displayFormat = '%vms';
		option.scrollSpeed = 30;
		option.minValue = 15.0;
		option.maxValue = 90.0;
		option.changeValue = 0.1;
		addOption(option);

		var option:Option = new Option('Bad Hit Window', 'Changes the amount of time you have\nfor hitting a "Bad" in milliseconds.', 'badWindow', FLOAT);
		option.displayFormat = '%vms';
		option.scrollSpeed = 60;
		option.minValue = 15.0;
		option.maxValue = 135.0;
		option.changeValue = 0.1;
		addOption(option);

		var option:Option = new Option('Safe Frames', 'Changes how many frames you have for\nhitting a note earlier or late.', 'safeFrames', FLOAT);
		option.scrollSpeed = 5;
		option.minValue = 2;
		option.maxValue = 10;
		option.changeValue = 0.1;
		addOption(option);

		var option:Option = new Option('System Score Multiplier', "Choose the scoring system for note hits", 'systemScoreMultiplier', STRING,
			['Psych', 'Codename']);
		addOption(option);
		// === QT FUCKED OPTIONS ===
		var option:Option = new Option('Sawblade Hit Logic:',
			'Cambia el comportamiento de el Sawblade Hit',
			'hitLayerLogic',
			STRING,
			['kbBar', 'hitLayer', 'Legend']);
		addOption(option);

		var option:Option = new Option('Sawblade Hits:',
			'Cantidad de Golpes / Hits que podras recibir de la Sierra antes de Morir\n(Solo si la logica del Sawblade Hit es kbBar)',
			'sawsHits',
			FLOAT);
		option.scrollSpeed = 10;
		option.minValue = 0;
		option.maxValue = 10;
		option.changeValue = 2;
		option.decimals = 0;
		addOption(option);

		var option:Option = new Option('Modo Memorized',
			'Te apetece mas Dificultad? Prueba este modo y juega QT sin ninguna Alerta',
			'MemorizedMode',
			BOOL);
		addOption(option);

		var option:Option = new Option('Alert Skin:',
			'Cambia el Aspecto / Skin de las Alertas',
			'qtAlertSkin',
			STRING,
			['Evito', 'Red', 'Blue', 'Extreme-Evito', 'Extreme-Purple', 'Extreme-Liriuz', 'Evito-Blue', 'Red-Saws']);
		addOption(option);

		var option:Option = new Option('Sawblade Skin:',
			'Cambia el Aspecto / Skin de las Sierras',
			'qtSawSkin',
			STRING,
			['Default', 'OG', 'Rewired-EX', 'RAM']);
		addOption(option);

		var option:Option = new Option('Usar la Skin KB',
			'Decide si usar las Alertas KB o las que elegiste en Alert Skin\n(Tambien aplica a los Sonidos de las Alertas)',
			'useKBSkin',
			BOOL);
		addOption(option);

		var option:Option = new Option('Alert / Sawblade Sounds:',
			'Cambia los Sonidos que Usaran las Alertas y Sierras desde la carpeta mechanics',
			'qtSoundPath',
			STRING,
			['Default', 'Hazard', 'Kade']);
		addOption(option);

		var option:Option = new Option('Vol. de Alertas:',
			'Cambia el Volumen de las Alertas',
			'alertVol',
			FLOAT);
		option.scrollSpeed = 1;
		option.minValue = 0;
		option.maxValue = 1;
		option.changeValue = 0.05;
		option.decimals = 2;
		addOption(option);

		var option:Option = new Option('Vol. de Sierras:',
			'Cambia el Volumen de las Sierras',
			'sawbladeVol',
			FLOAT);
		option.scrollSpeed = 1;
		option.minValue = 0;
		option.maxValue = 1;
		option.changeValue = 0.05;
		option.decimals = 2;
		addOption(option);

		var option:Option = new Option('Vol. de SawHit:',
			'Cambia el Volumen del SawHit',
			'sawHitVol',
			FLOAT);
		option.scrollSpeed = 1;
		option.minValue = 0;
		option.maxValue = 1;
		option.changeValue = 0.1;
		option.decimals = 1;
		addOption(option);

		var option:Option = new Option('Sonido del SawHit:',
			'Cambia el sonido del SawHit',
			'sawHitSound',
			STRING,
			['sawbladeHit', 'bonk']);
		addOption(option);

		var option:Option = new Option('CM / Camera Movement',
			'Movimiento de Camara cuando Tú o el Oponente Canta',
			'moveCamera',
			BOOL);
		addOption(option);

		var option:Option = new Option('Intensidad de CM:',
			'Intensidad del Movimiento de Camara',
			'Intensity',
			FLOAT);
		option.scrollSpeed = 25;
		option.minValue = 0;
		option.maxValue = 50;
		option.changeValue = 5;
		option.decimals = 0;
		addOption(option);

		var option:Option = new Option('Voces Clásicas',
			'Cambia las Voces de la canción actual por las clásicas\n(Solo si la canción tiene Voices-classic)',
			'classicVoices',
			BOOL);
		addOption(option);

		var option:Option = new Option('Color del TimeBar Error:',
			'Cambia el color del Time Bar durante el streetError / Pantallazo',
			'timeColor',
			STRING,
			['Azul', 'Rojo']);
		addOption(option);

		super();
	}

	function onChangeAutoPause()
		FlxG.autoPause = ClientPrefs.data.autoPause;

	#if MODS_ALLOWED
	function onChangeModSecurity()
	{
		ClientPrefs.saveSettings();
		if (ClientPrefs.data.modSecure)
			backend.ModSecurity.rescanAll();
	}
	#end

	#if windows
	function onChangeWindowsGDIEffects()
	{
		if (!ClientPrefs.data.windowsGDIEffects)
			slushithings.windows.WindowsAPI.stopGDIThread();
	}
	#end

	function onChangeVibration()
	{
		if (ClientPrefs.data.gameOverVibration)
			lime.ui.Haptic.vibrate(0, 500);
	}
}

