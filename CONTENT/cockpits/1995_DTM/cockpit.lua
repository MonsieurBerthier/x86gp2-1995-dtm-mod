local SCALE = 480.0 / 1080.0

local HIDDEN = {
	FROM_COCKPIT = -100,
	FROM_LCD = 0 }
	
local LCD_LINE1 = {
	X = -8,
	Y = 141 }
local LCD_LINE2 = {
	X = -64,
	Y = 120 }
local LCD_LINE3 = {
	X = -78,
	Y = 101 }
local LCD_LINE4 = {
	X = -103,
	Y = 84 }

local LCD_TEXT_SHADOW = {
	RED = 106,  
	GREEN = 102, 
	BLUE = 59,
	OFFSET = 2 }

local LCD_RPM_GAUGE = {
	RED = 44, 
	GREEN = 44, 
	BLUE = 28 }

local LCD_TEXT = {
	RED = 44, 
	GREEN = 44, 
	BLUE = 42 }
	
local LCD_DIGIT = {
	RED = 47, 
	GREEN = 47, 
	BLUE = 42 }

local MEMORY = {
	SPEED = "speed",
	RPM = "rpm",
	GEAR = "gear",
	FUEL_LAPS = "fuel laps",
	CAR_NUMBER = "car number",
	POSITION = "position",
	RUNNERS = "runners",
	LAP_NUMBER = "lap number",
	LAPS_THIS_RACE = "lapsthisrace" }

local LCD_MODE = {
	GAP = "gap",
	LAP_TIME = "laptime",
	PIT_MESSAGE = "pitmessage",
	FAILURE = "failure",
	LOGGER = "logger",
	PIT_MENU = "pitmenu" }

local FAILURE = {
	NONE = -1,
	SUSPENSION = 0,
	LOOSE_WHEEL = 1, 
	PUNCTURE = 2,
	ENGINE_PROBLEM = 3,
	TRANSMISSION_PROBLEM = 4,
	OIL_LEAK = 5,
	THROTTLE_PROBLEM = 6,
	ELECTRIC_PROBLEM = 7,
	WATER_LEAK = 8,
	BRAKE_PROBLEM = 9 }

local DAMAGE = {
	FRONT_WING = "DMG Front Wing",
	WHEEL_LF = "DMG Wheel LF",
	WHEEL_RF = "DMG Wheel RF",
	PLANK_FRONT = "DMG Plank Front",
	PLANK_REAR = "DMG Plank Rear",
	WHEEL_LR = "DMG Wheel LR",
	WHEEL_RR = "DMG Wheel RR",
	REAR_WING = "DMG Rear Wing" }

local PIT_MESSAGE = {
	NONE = -1,
	COME_IN_NOW_1 = 0,
	COME_IN_NOW_2 = 1,
	COME_IN_NOW_3 = 2,
	TIMES_DISQUALIFIED = 3,
	WORN_TIRES = 4 }
	
local SESSION = {
	TESTING = 0,
	FRIDAY_PRACTICE = 1,
	FRIDAY_QUALIFYING = 2,
	SATURDAY_PRACTICE = 3,
	SATURDAY_QUALIFYING = 4,
	WARMUP = 5,
	RACE = 6 }
	
local TIME = {
	CURRENT_LAP = "CURRENT LAP",
	CURRENT_LAP_NO_MILLI = "CURRENT LAP NO MILLI",
	PREVIOUS_LAP = "PREVIOUS LAP",
	BEST_TIME = "BEST TIME",
	SPLIT_TIME_1 = "SPLIT TIME #1",
	SPLIT_TIME_2 = "SPLIT TIME #2",
	GAP_SPLIT_1 = "GAP SPLIT #1",
	GAP_SPLIT_2 = "GAP SPLIT #2",
	GAP_RACE_AHEAD = "GAP RACE AHEAD",
	GAP_RACE_BEHIND = "GAP RACE BEHIND" }
	
local DATA = {
	GAP_DRIVER_AHEAD = "GAP DRIVER AHEAD",
	GAP_DRIVER_BEHIND = "GAP DRIVER BEHIND" }


function config()

	-- Set cockpit camera position
	Cockpit("view", -68, 50, 0)    -- X, Y, Z
	
	-- Hide x86GP2 wheels
	Cockpit("tyres", "hide")
	
	-- Hide unused or replaced indicators
	Cockpit("hide", "Gear Indicator")
	Cockpit("hide", "Opponent Spread")
	Cockpit("hide", "Opponent Skill Level")
	Cockpit("hide", "Damage Indicator")
	Cockpit("dash", "Suggested Gear", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Revs Led #1", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Revs Led #2", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Revs Led #4", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Driver Status", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Low Fuel", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Split Time", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	Cockpit("dash", "Pit Message", HIDDEN.FROM_COCKPIT, HIDDEN.FROM_COCKPIT)
	
	-- Hide unused or replaced LCD data
	Cockpit("hide", "Prev Best Time")
	Cockpit("hide", "Last Lap Time")
	Cockpit("hide", "Last Split Time")
	Cockpit("hide", "Best Split Time")
	Cockpit("hide", "Current Lap Time")
	Cockpit("hide", "Time Gap")
	Cockpit("hide", "Failures")
	Cockpit("hide", "Come In Now")
	Cockpit("hide", "Laps To Go")
	
	-- Elements positioned to the left of the steering wheel
	Cockpit("dash", "DA Auto Brakes", 99, 405)				-- X, Y
	Cockpit("dash", "DA Auto Gears", 116, 405)				-- X, Y
	Cockpit("dash", "DA Spin Correction", 133, 405)			-- X, Y
	Cockpit("dash", "DA Racing Line", 99, 421)				-- X, Y
	Cockpit("dash", "DA Indestructibility", 116, 421)		-- X, Y
	Cockpit("dash", "DA Suggested Gear", 133, 421)			-- X, Y
	Cockpit("dash", "DA Throttle Help", 99, 437)			-- X, Y
	Cockpit("dash", "Graphics Detail High", 136, 437)		-- X, Y
	Cockpit("dash", "Graphics Detail Medium", 136, 441)		-- X, Y
	Cockpit("dash", "Graphics Detail Low", 136, 445)		-- X, Y
	Cockpit("dash", "Revs Led #3", 194, 402)				-- X, Y

	-- Elements positioned to the right of the steering wheel
	Cockpit("dash", "Pitstop Status", 492, 452)				-- X, Y
	Cockpit("dash", "Reliability Problem", 430, 402)		-- X, Y
	
	-- LCD screen configuration for practice
	Cockpit("LCD session", "practice")
		Cockpit("LCD value", "speed", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "position", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "fuel laps", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "car number", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
	Cockpit("LCD session", "end")

	-- LCD screen configuration for qualifying
	Cockpit("LCD session", "qualifying")
		Cockpit("LCD value", "speed", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "position", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "fuel laps", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "car number", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
	Cockpit("LCD session", "end")

	-- LCD screen configuration for race
	Cockpit("LCD session", "race")
		Cockpit("LCD value", "speed", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "position", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "fuel laps", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "car number", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "lap number", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "cars running", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
		Cockpit("LCD value", "race lap count", HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD, HIDDEN.FROM_LCD)
	Cockpit("LCD session", "end")
	
end


function load()

	-- Load the gear display font
	font_LCDGear = rl.LoadFont("digital_display.ttf", 26)			-- Font file, Font size
	font_LCDDigit = rl.LoadFont("digital_display.ttf", 14)			-- Font file, Font size
	font_LCDText = rl.LoadFont("pixel_splitter.ttf", 16.9)			-- Font file, Font size

	-- Load cockpit textures
	tex_CockpitInside = rl.LoadTexture("interior.png")
	tex_CockpitRim = rl.LoadTexture("rim.png")
	tex_CockpitMirrors = rl.LoadTexture("mirrors.png")
	tex_CockpitSteeringWheel = rl.LoadTexture("steering_wheel.png")
	
	-- Load car damage indicator textures
	tex_DamageBumperF = {
		OFF = rl.LoadTexture("damage_bumper_front_off.png"),
		ON = rl.LoadTexture("damage_bumper_front_on.png") }
	tex_DamagePlank1F = {
		OFF = rl.LoadTexture("damage_plank1_front_off.png"),
		ON = rl.LoadTexture("damage_plank1_front_on.png")}
	tex_DamagePlank2F = {
		OFF = rl.LoadTexture("damage_plank2_front_off.png"),
		ON = rl.LoadTexture("damage_plank2_front_on.png") }
	tex_DamagePlank3F = {
		OFF = rl.LoadTexture("damage_plank3_front_off.png"),
		ON = rl.LoadTexture("damage_plank3_front_on.png") }
	tex_DamagePlank4F = {
		OFF = rl.LoadTexture("damage_plank4_front_off.png"),
		ON = rl.LoadTexture("damage_plank4_front_on.png") }
	tex_DamageEngine = {
		OFF = rl.LoadTexture("damage_engine_off.png"),
		ON = rl.LoadTexture("damage_engine_on.png") }
	tex_DamageWheelFL = {
		OFF = rl.LoadTexture("damage_wheel_fl_off.png"),
		ON = rl.LoadTexture("damage_wheel_fl_on.png") }
	tex_DamageWheelFR = {
		OFF = rl.LoadTexture("damage_wheel_fr_off.png"),
		ON = rl.LoadTexture("damage_wheel_fr_on.png")}
	tex_DamageTransmission1 = {
		OFF = rl.LoadTexture("damage_transmission1_off.png"),
		ON = rl.LoadTexture("damage_transmission1_on.png") }
	tex_DamageTransmission2 = {
		OFF = rl.LoadTexture("damage_transmission2_off.png"),
		ON = rl.LoadTexture("damage_transmission2_on.png") }
	tex_DamageTransmission3 = {
		OFF = rl.LoadTexture("damage_transmission3_off.png"),
		ON = rl.LoadTexture("damage_transmission3_on.png") }
	tex_DamagePlank1R = {
		OFF = rl.LoadTexture("damage_plank1_rear_off.png"),
		ON = rl.LoadTexture("damage_plank1_rear_on.png") }
	tex_DamagePlank2R = {
		OFF = rl.LoadTexture("damage_plank2_rear_off.png"),
		ON = rl.LoadTexture("damage_plank2_rear_on.png") }
	tex_DamagePlank3R = {
		OFF = rl.LoadTexture("damage_plank3_rear_off.png"),
		ON = rl.LoadTexture("damage_plank3_rear_on.png") }
	tex_DamageWheelRL = {
		OFF = rl.LoadTexture("damage_wheel_rl_off.png"),
		ON = rl.LoadTexture("damage_wheel_rl_on.png") }
	tex_DamageWheelRR = {
		OFF = rl.LoadTexture("damage_wheel_rr_off.png"),
		ON = rl.LoadTexture("damage_wheel_rr_on.png") }
	tex_DamageBumperR = {
		OFF = rl.LoadTexture("damage_bumper_rear_off.png"),
		ON = rl.LoadTexture("damage_bumper_rear_on.png") }
	
end


function PadLeft(text, nb_pads)

    return string.format("%" .. nb_pads .. "s", tostring(text))
	
end


function DrawFontWithShadow(text, font, red, green, blue, x, y)

	-- Draw text shadow
	rl.SetColor(LCD_TEXT_SHADOW.RED, LCD_TEXT_SHADOW.GREEN, LCD_TEXT_SHADOW.BLUE)
	rl.DrawFont(font, text, x + LCD_TEXT_SHADOW.OFFSET, y - LCD_TEXT_SHADOW.OFFSET)
	
	-- Draw text
	rl.SetColor(red, green, blue)
	rl.DrawFont(font, text, x, y)

end


function DrawMirrors()

	rl.DrawMirrorImage("L", 0, 260)			-- Left mirror,    X, Y
	rl.DrawMirrorImage("C", 570, 10)		-- Central mirror, X, Y
		
end


function DrawMirrorsFrame()
	
	rl.SetMirrorColor()
	rl.DrawTexture(tex_CockpitMirrors, 0, 0, SCALE)		-- X, Y, Scale
	
end


function DrawCockpit()

	rl.ResetColor()
	rl.DrawTexture(tex_CockpitInside, 0, 0, SCALE)		-- X, Y, Scale
	
	rl.SetCockpitColor()
	rl.DrawTexture(tex_CockpitRim, 0, 0, SCALE)			-- X, Y, Scale
	
end


function DrawCarDamageIndicator()

	local pos_Damage = {
		x = 184.75,
		y = 30 }
	
	local activeFailure = IsFailureActive()
	local frontBumperDamaged = IsLightActive(DAMAGE.FRONT_WING)
	local frontLeftWheelDamaged = IsLightActive(DAMAGE.WHEEL_LF)
	local frontRightWheelDamaged = IsLightActive(DAMAGE.WHEEL_RF)
	local frontPlankDamaged = IsLightActive(DAMAGE.PLANK_FRONT)
	local rearPlankDamaged = IsLightActive(DAMAGE.PLANK_REAR)
	local rearLeftWheelDamaged = IsLightActive(DAMAGE.WHEEL_LR)
	local rearRightWheelDamaged = IsLightActive(DAMAGE.WHEEL_RR)
	local rearWingDamaged = IsLightActive(DAMAGE.REAR_WING)
	
	rl.ResetColor()
	
	-- Front bumper damage indicator
	if frontBumperDamaged then
		rl.DrawTexture(tex_DamageBumperF.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageBumperF.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Front-left wheel damage indicator
	if frontLeftWheelDamaged then
		rl.DrawTexture(tex_DamageWheelFL.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageWheelFL.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Front-right wheel damage indicator
	if frontRightWheelDamaged then
		rl.DrawTexture(tex_DamageWheelFR.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageWheelFR.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Engine damage indicator
	if activeFailure == FAILURE.ENGINE_PROBLEM or 
	   activeFailure == FAILURE.OIL_LEAK or 
	   activeFailure == FAILURE.THROTTLE_PROBLEM or 
	   activeFailure == FAILURE.WATER_LEAK then
		rl.DrawTexture(tex_DamageEngine.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageEngine.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Transmission damage indicator
	if activeFailure == FAILURE.TRANSMISSION_PROBLEM then
		rl.DrawTexture(tex_DamageTransmission1.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageTransmission2.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageTransmission3.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageTransmission1.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageTransmission2.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageTransmission3.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Front plank damage indicator
	if frontPlankDamaged then
		rl.DrawTexture(tex_DamagePlank1F.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2F.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3F.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank4F.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamagePlank1F.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2F.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3F.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank4F.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Rear plank damage indicator
	if rearPlankDamaged then
		rl.DrawTexture(tex_DamagePlank1R.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2R.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3R.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamagePlank1R.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2R.OFF, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3R.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Rear-left wheel damage indicator
	if rearLeftWheelDamaged then
		rl.DrawTexture(tex_DamageWheelRL.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageWheelRL.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Rear-right wheel damage indicator
	if rearRightWheelDamaged then
		rl.DrawTexture(tex_DamageWheelRR.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageWheelRR.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Rear bumper damage indicator
	if rearWingDamaged then
		rl.DrawTexture(tex_DamageBumperR.ON, pos_Damage.x, pos_Damage.y, SCALE)
	else
		rl.DrawTexture(tex_DamageBumperR.OFF, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
	-- Electrical system failure ("random" warning lights activated)
	if activeFailure == FAILURE.ELECTRIC_PROBLEM then
		rl.DrawTexture(tex_DamageTransmission1.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageBumperF.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2F.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3F.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageWheelFR.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank2R.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamagePlank3R.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageWheelRL.ON, pos_Damage.x, pos_Damage.y, SCALE)
		rl.DrawTexture(tex_DamageWheelRR.ON, pos_Damage.x, pos_Damage.y, SCALE)
	end
	
end


function DrawLCDScreen()

	rl.ResetColor()
	rl.DrawLCD(0, 0)			-- X, Y
	
end


function DrawRPMGauge()

	local IGNORED = 0
	local pos_RPMGauge = {
		StartX = -25,
		StartY = 88,
		EndX = -53,
		EndY = 154,
		Point1X = -76,
		Point1Y = 140,
		Point2X = -50,
		Point2Y = 156 }
		
	-- Configure RPM indicator shadow colours
	rl.SetRPMIndicatorColor(IGNORED, IGNORED, IGNORED,     										-- Set to transparent after
							LCD_TEXT_SHADOW.RED, LCD_TEXT_SHADOW.GREEN, LCD_TEXT_SHADOW.BLUE, 	-- Normal RPM
							LCD_TEXT_SHADOW.RED, LCD_TEXT_SHADOW.GREEN, LCD_TEXT_SHADOW.BLUE)	-- Redline RPM
	rl.SetRPMIndicatorBgAlpha(0)																-- Alpha value : transparent
	rl.SetRPMSpikeColor(IGNORED, IGNORED, IGNORED, 0)     										-- Set to transparent
	
	-- Draw the RPM indicator shadow
	rl.DrawRPM(pos_RPMGauge.StartX+LCD_TEXT_SHADOW.OFFSET, pos_RPMGauge.StartY-LCD_TEXT_SHADOW.OFFSET,
			   pos_RPMGauge.EndX+LCD_TEXT_SHADOW.OFFSET, pos_RPMGauge.EndY-LCD_TEXT_SHADOW.OFFSET,
			   pos_RPMGauge.Point1X+LCD_TEXT_SHADOW.OFFSET, pos_RPMGauge.Point1Y-LCD_TEXT_SHADOW.OFFSET,
			   pos_RPMGauge.Point2X+LCD_TEXT_SHADOW.OFFSET, pos_RPMGauge.Point2Y-LCD_TEXT_SHADOW.OFFSET,
			   31,				-- Segments number,
			   6000)			-- Min RPM

	-- Configure the RPM indicator colours
	rl.SetRPMIndicatorColor(IGNORED, IGNORED, IGNORED,     										-- Set to transparent after
							LCD_RPM_GAUGE.RED, LCD_RPM_GAUGE.GREEN, LCD_RPM_GAUGE.BLUE, 		-- Normal RPM
							LCD_RPM_GAUGE.RED, LCD_RPM_GAUGE.GREEN, LCD_RPM_GAUGE.BLUE)			-- Redline RPM
	rl.SetRPMIndicatorBgAlpha(0)																-- Alpha value : transparent
	rl.SetRPMSpikeColor(IGNORED, IGNORED, IGNORED, 0)     										-- Set to transparent

	-- Draw the RPM indicator
	rl.DrawRPM(pos_RPMGauge.StartX, pos_RPMGauge.StartY,
			   pos_RPMGauge.EndX, pos_RPMGauge.EndY,
			   pos_RPMGauge.Point1X, pos_RPMGauge.Point1Y,
			   pos_RPMGauge.Point2X, pos_RPMGauge.Point2Y,
			   18,				-- Segments number,
			   6000)			-- Min RPM
	-- Smoothen the RPM indicator
	rl.DrawRPM(pos_RPMGauge.StartX, pos_RPMGauge.StartY,
			   pos_RPMGauge.EndX, pos_RPMGauge.EndY,
			   pos_RPMGauge.Point1X, pos_RPMGauge.Point1Y,
			   pos_RPMGauge.Point2X, pos_RPMGauge.Point2Y,
			   31,				-- Segments number,
			   6000)			-- Min RPM

end


function DrawGearNumber()
	
	local pos_Gear = {
		x = 30,
		y = 151 }
	local pos_GearOffset = 2
	
	-- Convert the gear values
	local str_CurrentGear = ""
	local int_CurrentGear = ReadMemParam(MEMORY.GEAR)
	if int_CurrentGear == 0 then
		str_CurrentGear = "N"
	elseif int_CurrentGear == -1 then
		str_CurrentGear = "R"
	else
		str_CurrentGear = tostring(int_CurrentGear)
	end
	
	-- Draw the gear display text shadow
	rl.SetColor(LCD_TEXT_SHADOW.RED, LCD_TEXT_SHADOW.GREEN, LCD_TEXT_SHADOW.BLUE)
	rl.DrawFont(font_LCDGear, str_CurrentGear, pos_Gear.x + pos_GearOffset, pos_Gear.y - pos_GearOffset)
	
	-- Draw the gear display text
	rl.SetColor(47, 47, 38)				-- Red, Green, Blue
	rl.DrawFont(font_LCDGear, str_CurrentGear, pos_Gear.x, pos_Gear.y)

end


function DrawSpeedometer()

	local int_Speed = ReadMemParam(MEMORY.SPEED)
	local str_SpeedPadded = PadLeft(int_Speed, 3)

	DrawFontWithShadow(
		str_SpeedPadded, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE1.X, LCD_LINE1.Y)

end


function DrawPitMessages()

	local str_Message = ""
	local int_ActiveFailure = IsFailureActive()
	local int_ActivePitMessage = IsPitCrewMessageActive()
	
	if int_ActiveFailure ~= FAILURE.NONE then
		if int_ActiveFailure == FAILURE.SUSPENSION then
			str_Message = string.rep(" ", 3) .. "SUSPENSION    PROBLEM"
		elseif int_ActiveFailure == FAILURE.LOOSE_WHEEL then
			str_Message = string.rep(" ", 15) .. "LOOSE    WHEEL"
		elseif int_ActiveFailure == FAILURE.PUNCTURE then
			str_Message = string.rep(" ", 21) .. "PUNCTURE"
		elseif int_ActiveFailure == FAILURE.ENGINE_PROBLEM then
			str_Message = string.rep(" ", 10) .. "ENGINE    PROBLEM"
		elseif int_ActiveFailure == FAILURE.TRANSMISSION_PROBLEM then
			str_Message = string.rep(" ", 0) .. "TRANSMISSION    PROBLEM"
		elseif int_ActiveFailure == FAILURE.OIL_LEAK then
			str_Message = string.rep(" ", 21) .. "OIL    LEAK"
		elseif int_ActiveFailure == FAILURE.THROTTLE_PROBLEM then
			str_Message = string.rep(" ", 7) .. "THROTTLE    PROBLEM"
		elseif int_ActiveFailure == FAILURE.ELECTRIC_PROBLEM then
			str_Message = string.rep(" ", 7) .. "ELECTRIC    PROBLEM"
		elseif int_ActiveFailure == FAILURE.WATER_LEAK then
			str_Message = string.rep(" ", 17) .. "WATER    LEAK"
		elseif int_ActiveFailure == FAILURE.BRAKE_PROBLEM then
			str_Message = string.rep(" ", 11) .. "BRAKE    PROBLEM"
		end
	elseif int_ActivePitMessage ~= PIT_MESSAGE.NONE then
		if int_ActivePitMessage == PIT_MESSAGE.COME_IN_NOW_1 or 
		   int_ActivePitMessage == PIT_MESSAGE.COME_IN_NOW_2 or 
		   int_ActivePitMessage == PIT_MESSAGE.COME_IN_NOW_3 then
			str_Message = string.rep(" ", 13) .. "COME    IN    NOW !"
		elseif int_ActivePitMessage == PIT_MESSAGE.TIMES_DISQUALIFIED then
			str_Message = string.rep(" ", 3) .. "TIMES    DISQUALIFIED !"
		elseif int_ActivePitMessage == PIT_MESSAGE.WORN_TIRES then
			str_Message = string.rep(" ", 15) .. "WORN    TIRES !"
		end
	end

	-- Display pit message
	DrawFontWithShadow(
		str_Message, 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE4.X, LCD_LINE4.Y)

end


function DrawRaceLastLapTime()

	local str_LastLapTime = GetTimeString(TIME.PREVIOUS_LAP)

	-- Display "LAP" static text
	DrawFontWithShadow(
		"LAP", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE2.X+22, LCD_LINE2.Y)

	-- Display last lap time
	DrawFontWithShadow(
		str_LastLapTime, 
		font_LCDDigit, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE2.X+65, LCD_LINE2.Y+1)

end



function DrawTimeAttackLastLapTime()

	local str_LastLapTime = GetTimeString(TIME.PREVIOUS_LAP)

	-- Display last lap time static text
	DrawFontWithShadow(
		"T", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE2.X+67, LCD_LINE2.Y)

	-- Display current lap time
	DrawFontWithShadow(
	str_LastLapTime, 
	font_LCDDigit, 
	LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
	LCD_LINE2.X+90, LCD_LINE2.Y+1)

end


function hasLapJustStarted(timeslot1)

	-- First time slot to display data on the LCD scree: 0 s to flt_TimeSlot1End s 
	local flt_TimeSlot1End = 6.0
	-- Second time slot to display data on the LCD scree: flt_TimeSlot1End s to 12 s
	
	-- Check if LCD mode corresponds to a new lap
	if IsLCDActive(LCD_MODE.GAP) or IsLCDActive(LCD_MODE.LAP_TIME) then
	
		str_CurrentLap = GetTimeString(TIME.CURRENT_LAP)
		str_CurrentLapSeconds = string.sub(str_CurrentLap, 3, 8)
		int_CurrentLapSeconds = tonumber(str_CurrentLapSeconds)
		
		if int_CurrentLapSeconds == nil then
			return false
		end
		
		if timeslot1 then       -- The first time slot is the one wanted
			return int_CurrentLapSeconds >= 0 and 
				   int_CurrentLapSeconds <= flt_TimeSlot1End
		else				-- The second time slot is the one wanted
			return int_CurrentLapSeconds > flt_TimeSlot1End
		end
		
	end

end


function DrawRaceFuelLaps()

	local flt_FuelLapsRaw = ReadMemParam(MEMORY.FUEL_LAPS)
	local flt_FualLapsFloored = math.modf(flt_FuelLapsRaw * 10) / 10
	local str_FuelLaps = PadLeft(tostring(flt_FualLapsFloored), 4)

	-- Display "FUEL LAPS" static text
	DrawFontWithShadow(
		"FUEL   LAPS", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE2.X+11, LCD_LINE2.Y)

	-- Display remaining fuel laps
	DrawFontWithShadow(
		str_FuelLaps, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE2.X+112, LCD_LINE2.Y+1)

end


function DrawTimeAttackFuelLaps()

	local flt_FuelLapsRaw = ReadMemParam(MEMORY.FUEL_LAPS)
	local flt_FualLapsFloored = math.modf(flt_FuelLapsRaw * 10) / 10
	local str_FuelLaps = PadLeft(tostring(flt_FualLapsFloored), 4)

	--Display "F" static text
	DrawFontWithShadow(
		"F", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE3.X+7, LCD_LINE3.Y)

	-- Display remaining fuel laps
	DrawFontWithShadow(
		str_FuelLaps, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE3.X+27, LCD_LINE3.Y+1)

end


function DrawRacePosition()

	local int_RacePositionRaw = ReadMemParam(MEMORY.POSITION)
	local int_RacePosition = PadLeft(tostring(int_RacePositionRaw), 2)
	local int_RaceRunnersRaw = ReadMemParam(MEMORY.RUNNERS)
	local int_RaceRunners = PadLeft(tostring(int_RaceRunnersRaw), 2)
	
	-- Display "P ../.." static text
	DrawFontWithShadow(
		"P           /", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE3.X+7, LCD_LINE3.Y)
	
	-- Display race position
	DrawFontWithShadow(
		int_RacePosition, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE3.X+31, LCD_LINE3.Y+1)
		
	-- Display race total runners
	DrawFontWithShadow(
		int_RaceRunners, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE3.X+63, LCD_LINE3.Y+1)

end


function DrawRaceLaps()

	local int_RaceLapNumberRaw = ReadMemParam(MEMORY.LAP_NUMBER)
	local int_RaceLapNumber = PadLeft(tostring(int_RaceLapNumberRaw), 2)
	local int_RaceTotalLapsRaw = ReadMemParam(MEMORY.LAPS_THIS_RACE)
	local int_RaceTotalLaps = PadLeft(tostring(int_RaceTotalLapsRaw), 2)
	
	-- Display "L ../.." static text
	DrawFontWithShadow(
		"L           /", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE3.X+103, LCD_LINE3.Y)
	
	-- Display race current lap number
	DrawFontWithShadow(
		int_RaceLapNumber, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE3.X+126, LCD_LINE3.Y+1)
		
	-- Display race total laps number
	DrawFontWithShadow(
		int_RaceTotalLaps, 
		font_LCDDigit, 
		LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
		LCD_LINE3.X+158, LCD_LINE3.Y+1)

end


function DrawRaceTimeGaps()

	local str_DriverAheadGap = GetTimeString(TIME.GAP_RACE_AHEAD)
	local str_DriverAheadName = GetDataString(DATA.GAP_DRIVER_AHEAD)
	local str_DriverBehindGap = GetTimeString(TIME.GAP_RACE_BEHIND)
	local str_DriverBehindName = GetDataString(DATA.GAP_DRIVER_BEHIND)
	
	-- Display drivers ahead data if necessary
	if str_DriverAheadGap ~= "" then
		DrawFontWithShadow(
			"- " .. PadLeft(str_DriverAheadGap, 6), 
			font_LCDDigit, 
			LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
			LCD_LINE4.X+8, LCD_LINE2.Y+1)
		DrawFontWithShadow(
			"-", 
			font_LCDDigit, 
			LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
			LCD_LINE4.X+12, LCD_LINE2.Y+1)
		DrawFontWithShadow(
			str_DriverAheadName, 
			font_LCDText, 
			LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
			LCD_LINE4.X+95, LCD_LINE2.Y)
	end

	-- Display drivers behind data if necessary
	if str_DriverBehindGap ~= "" then
		DrawFontWithShadow(
			"+ " .. PadLeft(str_DriverBehindGap, 6), 
			font_LCDDigit, 
			LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
			LCD_LINE4.X+8, LCD_LINE3.Y+1)
		DrawFontWithShadow(
			"-", 
			font_LCDDigit, 
			LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
			LCD_LINE4.X+14, LCD_LINE3.Y+1)
		DrawFontWithShadow(
			str_DriverBehindName, 
			font_LCDText, 
			LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
			LCD_LINE4.X+95, LCD_LINE3.Y)
	end

end


function DrawTimeAttackCurrentTime()

	local int_CurrentTime = GetTimeString(TIME.CURRENT_LAP_NO_MILLI)
	
	-- Display current lap time static text
	DrawFontWithShadow(
		"T", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE2.X+67, LCD_LINE2.Y)

	-- Display current lap time
	DrawFontWithShadow(
	int_CurrentTime, 
	font_LCDDigit, 
	LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
	LCD_LINE2.X+90, LCD_LINE2.Y+1)

end


function DrawTimeAttackBestTime()

	local int_CurrentTime = GetTimeString(TIME.BEST_TIME)

	-- Display best lap time static text
	DrawFontWithShadow(
		"B", 
		font_LCDText, 
		LCD_TEXT.RED, LCD_TEXT.GREEN, LCD_TEXT.BLUE, 
		LCD_LINE3.X+80, LCD_LINE3.Y)

	-- Display best lap time
	DrawFontWithShadow(
	int_CurrentTime, 
	font_LCDDigit, 
	LCD_DIGIT.RED, LCD_DIGIT.GREEN, LCD_DIGIT.BLUE, 
	LCD_LINE3.X+104, LCD_LINE3.Y+1)

end


function DrawLCD()

	-- Always draw the LCD screen
	DrawLCDScreen()
	
	if not IsLCDActive(LCD_MODE.PIT_MENU) and 
	   not IsLCDActive(LCD_MODE.LOGGER) then
	
		-- During race sessions
		if SessionType() == SESSION.RACE then
				   
			DrawGearNumber()
			DrawSpeedometer()
			DrawPitMessages()

			-- Lap just started, time slot 1
			if hasLapJustStarted(true) then			
				DrawRPMGauge()
				DrawRaceLastLapTime()
				DrawRacePosition()
				DrawRaceLaps()
			-- Lap just started, time slot 2
			elseif hasLapJustStarted(false) then
				DrawRaceTimeGaps()
			-- Lap not just started
			else				
				DrawRPMGauge()
				DrawRaceFuelLaps()
				DrawRacePosition()
				DrawRaceLaps()
			end
			
		-- During time attack sessions
		else
			   
			DrawRPMGauge()
			DrawGearNumber()
			DrawSpeedometer()
			DrawTimeAttackFuelLaps()
			DrawTimeAttackBestTime()
			DrawPitMessages()

			-- Lap just started, time slot 1
			if hasLapJustStarted(true) then			
				DrawTimeAttackLastLapTime()
			-- Lap not just started
			else				
				DrawTimeAttackCurrentTime()
			end
			
		end
	end
end


function DrawSteeringWheel()

	rl.ResetColor()
	rl.DrawSteeringWheel(tex_CockpitSteeringWheel, 0, 34, SCALE)		-- X, Y, Scale

end


function cockpit()

	DrawMirrors()
	DrawCockpit()
	DrawMirrorsFrame()
	DrawCarDamageIndicator()
	DrawLCD()
	DrawSteeringWheel()

end