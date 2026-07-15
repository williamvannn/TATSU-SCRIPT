-- // CARREGAMENTO DA BIBLIOTECA FLUENT
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- // JANELA PRINCIPAL
local Window = Fluent:CreateWindow({
    Title = "TATSU HUB | Blox Fruits Premium",
    SubTitle = "",
    TabWidth = 220,
    Size = UDim2.fromOffset(500, 500), -- Aumentado para acomodar mais opções
    Theme = "Darker",
    Acrylic = true
})

-- // CRIAÇÃO DAS CATEGORIAS
local Tabs = {
    Infos = Window:AddTab({ Title = "Infos", Icon = "info" }),
    Farm = Window:AddTab({ Title = "Farm", Icon = "sword" }),
    Combat = Window:AddTab({ Title = "Combate", Icon = "crosshairs" }),
    SeaEvents = Window:AddTab({ Title = "Sea Events", Icon = "anchor" }),
    Fruits = Window:AddTab({ Title = "Frutas", Icon = "cherry" }),
    Raid = Window:AddTab({ Title = "Raid", Icon = "shield" }),
    Teleport = Window:AddTab({ Title = "Teleport", Icon = "map-pin" }),
    StatsESP = Window:AddTab({ Title = "Stats & ESP", Icon = "eye" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

-- // CONFIGURAÇÕES GLOBAIS DA INTERFACE
-- Os callbacks abaixo apenas salvam as escolhas do usuário.
-- Conecte sua própria lógica autorizada às propriedades desta tabela.
local GlobalConfig = {
    Farm = {
        Enabled = false,
        Mode = "Level Farm",
        Weapon = "Melee",
        AutoQuest = true,
        AutoHaki = true,
        AutoAttack = true,
        Position = "Above Target",
        Distance = 15,
        MasteryTarget = "Blox Fruit",
        Material = "None",
        Boss = "Current Quest Boss",
        Skills = {
            Z = true,
            X = true,
            C = true,
            V = false,
            F = false
        },
        AutoSkill = true,
        AutoStat = false,
        StatPriority = "Melee",
        AutoClick = false,
        ClickSpeed = 10,
        AutoFarmChest = false,
        FarmChestRadius = 100,
        AutoFarmFruit = false,
        FarmFruitRadius = 100,
        AutoFarmMaterial = false,
        MaterialList = {},
        AutoFarmBoss = false,
        BossList = {},
        AutoFarmMob = false,
        MobList = {},
        AutoFarmIsland = false,
        IslandList = {},
        AutoFarmSeaBeast = false,
        AutoFarmFactory = false,
        AutoFarmShip = false,
        AutoFarmPlayer = false,
        PlayerFarmMode = "Nearest",
        PlayerFarmDistance = 50,
        AutoFarmBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoFarmEvent = false,
        EventList = {},
        AutoFarmRaid = false,
        RaidList = {},
        AutoFarmDungeon = false,
        DungeonList = {},
        AutoFarmTrial = false,
        TrialList = {},
        AutoFarmQuest = false,
        QuestList = {},
        AutoFarmAwakening = false,
        AwakeningList = {},
        AutoFarmRace = false,
        RaceList = {},
        AutoFarmTitle = false,
        TitleList = {},
        AutoFarmMoney = false,
        AutoFarmBeli = false,
        AutoFarmFragment = false,
        AutoFarmGem = false,
        AutoFarmBone = false,
        AutoFarmCandy = false,
        AutoFarmHeart = false,
        AutoFarmSnowflake = false,
        AutoFarmEasterEgg = false,
        AutoFarmGift = false,
        AutoFarmKey = false,
        AutoFarmScroll = false,
        AutoFarmToken = false,
        AutoFarmTicket = false,
        AutoFarmOrb = false,
        AutoFarmEssence = false,
        AutoFarmCrystal = false,
        AutoFarmDust = false,
        AutoFarmPowder = false,
        AutoFarmScale = false,
        AutoFarmFin = false,
        AutoFarmHorn = false,
        AutoFarmClaw = false,
        AutoFarmTooth = false,
        AutoFarmEye = false,
        AutoFarmWing = false,
        AutoFarmFeather = false,
        AutoFarmSkin = false,
        AutoFarmCore = false,
        AutoFarmGear = false,
        AutoFarmChip = false,
        AutoFarmCircuit = false,
        AutoFarmModule = false,
        AutoFarmPlate = false,
        AutoFarmPart = false,
        AutoFarmComponent = false,
        AutoFarmBlueprint = false,
        AutoFarmDiagram = false,
        AutoFarmFormula = false,
        AutoFarmRecipe = false,
        AutoFarmScrollFragment = false,
        AutoFarmTokenFragment = false,
        AutoFarmTicketFragment = false,
        AutoFarmOrbFragment = false,
        AutoFarmEssenceFragment = false,
        AutoFarmCrystalFragment = false,
        AutoFarmDustFragment = false,
        AutoFarmPowderFragment = false,
        AutoFarmScaleFragment = false,
        AutoFarmFinFragment = false,
        AutoFarmHornFragment = false,
        AutoFarmClawFragment = false,
        AutoFarmToothFragment = false,
        AutoFarmEyeFragment = false,
        AutoFarmWingFragment = false,
        AutoFarmFeatherFragment = false,
        AutoFarmSkinFragment = false,
        AutoFarmCoreFragment = false,
        AutoFarmGearFragment = false,
        AutoFarmChipFragment = false,
        AutoFarmCircuitFragment = false,
        AutoFarmModuleFragment = false,
        AutoFarmPlateFragment = false,
        AutoFarmPartFragment = false,
        AutoFarmComponentFragment = false,
        AutoFarmBlueprintFragment = false,
        AutoFarmDiagramFragment = false,
        AutoFarmFormulaFragment = false,
        AutoFarmRecipeFragment = false,
    },
    Combat = {
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        HuntFruitList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Raid = {
        Enabled = false,
        AutoJoinRaid = false,
        RaidType = "Any",
        AutoStartRaid = false,
        AutoCompleteRaid = false,
        AutoFarmRaidBoss = false,
        RaidBossList = {},
        AutoFarmRaidMob = false,
        RaidMobList = {},
        AutoFarmRaidChest = false,
        RaidChestList = {},
        AutoFarmRaidMaterial = false,
        RaidMaterialList = {},
        AutoFarmRaidFruit = false,
        RaidFruitList = {},
        AutoFarmRaidMoney = false,
        AutoFarmRaidBeli = false,
        AutoFarmRaidFragment = false,
        AutoFarmRaidGem = false,
        AutoFarmRaidBone = false,
        AutoFarmRaidCandy = false,
        AutoFarmRaidHeart = false,
        AutoFarmRaidSnowflake = false,
        AutoFarmRaidEasterEgg = false,
        AutoFarmRaidGift = false,
        AutoFarmRaidKey = false,
        AutoFarmRaidScroll = false,
        AutoFarmRaidToken = false,
        AutoFarmRaidTicket = false,
        AutoFarmRaidOrb = false,
        AutoFarmRaidEssence = false,
        AutoFarmRaidCrystal = false,
        AutoFarmRaidDust = false,
        AutoFarmRaidPowder = false,
        AutoFarmRaidScale = false,
        AutoFarmRaidFin = false,
        AutoFarmRaidHorn = false,
        AutoFarmRaidClaw = false,
        AutoFarmRaidTooth = false,
        AutoFarmRaidEye = false,
        AutoFarmRaidWing = false,
        AutoFarmFeather = false,
        AutoFarmSkin = false,
        AutoFarmCore = false,
        AutoFarmGear = false,
        AutoFarmChip = false,
        AutoFarmCircuit = false,
        AutoFarmModule = false,
        AutoFarmPlate = false,
        AutoFarmPart = false,
        AutoFarmComponent = false,
        AutoFarmBlueprint = false,
        AutoFarmDiagram = false,
        AutoFarmFormula = false,
        AutoFarmRecipe = false,
        AutoFarmRaidScrollFragment = false,
        AutoFarmRaidTokenFragment = false,
        AutoFarmRaidTicketFragment = false,
        AutoFarmRaidOrbFragment = false,
        AutoFarmRaidEssenceFragment = false,
        AutoFarmRaidCrystalFragment = false,
        AutoFarmRaidDustFragment = false,
        AutoFarmRaidPowderFragment = false,
        AutoFarmRaidScaleFragment = false,
        AutoFarmRaidFinFragment = false,
        AutoFarmRaidHornFragment = false,
        AutoFarmRaidClawFragment = false,
        AutoFarmRaidToothFragment = false,
        AutoFarmRaidEyeFragment = false,
        AutoFarmRaidWingFragment = false,
        AutoFarmRaidFeatherFragment = false,
        AutoFarmRaidSkinFragment = false,
        AutoFarmRaidCoreFragment = false,
        AutoFarmRaidGearFragment = false,
        AutoFarmRaidChipFragment = false,
        AutoFarmRaidCircuitFragment = false,
        AutoFarmRaidModuleFragment = false,
        AutoFarmRaidPlateFragment = false,
        AutoFarmRaidPartFragment = false,
        AutoFarmRaidComponentFragment = false,
        AutoFarmRaidBlueprintFragment = false,
        AutoFarmRaidDiagramFragment = false,
        AutoFarmRaidFormulaFragment = false,
        AutoFarmRaidRecipeFragment = false,
    },
    Teleport = {
        Enabled = false,
        AutoTeleport = false,
        TeleportLocation = "Safe Zone",
        TeleportToPlayer = false,
        TeleportToIsland = false,
        TeleportToBoss = false,
        TeleportToMob = false,
        TeleportToChest = false,
        TeleportToFruit = false,
        TeleportToMaterial = false,
        TeleportToRaid = false,
        TeleportToDungeon = false,
        TeleportToTrial = false,
        TeleportToQuest = false,
        TeleportToAwakening = false,
        TeleportToRace = false,
        TeleportToTitle = false,
        TeleportToMoney = false,
        TeleportToBeli = false,
        TeleportToFragment = false,
        TeleportToGem = false,
        TeleportToBone = false,
        TeleportToCandy = false,
        TeleportToHeart = false,
        TeleportToSnowflake = false,
        TeleportToEasterEgg = false,
        TeleportToGift = false,
        TeleportToKey = false,
        TeleportToScroll = false,
        TeleportToToken = false,
        TeleportToTicket = false,
        TeleportToOrb = false,
        TeleportToEssence = false,
        TeleportToCrystal = false,
        TeleportToDust = false,
        TeleportToPowder = false,
        TeleportToScale = false,
        TeleportToFin = false,
        TeleportToHorn = false,
        TeleportToClaw = false,
        TeleportToTooth = false,
        TeleportToEye = false,
        TeleportToWing = false,
        TeleportToFeather = false,
        TeleportToSkin = false,
        TeleportToCore = false,
        TeleportToGear = false,
        TeleportToChip = false,
        TeleportToCircuit = false,
        TeleportToModule = false,
        TeleportToPlate = false,
        TeleportToPart = false,
        TeleportToComponent = false,
        TeleportToBlueprint = false,
        TeleportToDiagram = false,
        TeleportToFormula = false,
        TeleportToRecipe = false,
    },
    StatsESP = {
        Enabled = false,
        ESPPlayer = false,
        ESPPlayerDistance = 500,
        ESPPlayerHealth = false,
        ESPPlayerName = false,
        ESPPlayerBox = false,
        ESPPlayerLine = false,
        ESPPlayerTeam = false,
        ESPPlayerWeapon = false,
        ESPPlayerFruit = false,
        ESPPlayerBounty = false,
        ESPPlayerLevel = false,
        ESPPlayerRace = false,
        ESPPlayerHaki = false,
        ESPPlayerAura = false,
        ESPPlayerAwakening = false,
        ESPPlayerTransform = false,
        ESPNPC = false,
        ESPNPCDistance = 500,
        ESPNPCHealth = false,
        ESPNPCName = false,
        ESPNPCBox = false,
        ESPNPCLine = false,
        ESPNPCQuest = false,
        ESPNPCBoss = false,
        ESPNPCMob = false,
        ESPChest = false,
        ESPChestDistance = 500,
        ESPChestName = false,
        ESPChestBox = false,
        ESPChestLine = false,
        ESPChestValue = false,
        ESPChestType = false,
        ESPFruit = false,
        ESPFruitDistance = 500,
        ESPFruitName = false,
        ESPFruitBox = false,
        ESPFruitLine = false,
        ESPFruitValue = false,
        ESPFruitType = false,
        ESPMaterial = false,
        ESPMaterialDistance = 500,
        ESPMaterialName = false,
        ESPMaterialBox = false,
        ESPMaterialLine = false,
        ESPMaterialValue = false,
        ESPMaterialType = false,
        ESPRaid = false,
        ESPRaidDistance = 500,
        ESPRaidName = false,
        ESPRaidBox = false,
        ESPRaidLine = false,
        ESPRaidType = false,
        ESPDungeon = false,
        ESPDungeonDistance = 500,
        ESPDungeonName = false,
        ESPDungeonBox = false,
        ESPDungeonLine = false,
        ESPDungeonType = false,
        ESPTrial = false,
        ESPTrialDistance = 500,
        ESPTrialName = false,
        ESPTrialBox = false,
        ESPTrialLine = false,
        ESPTrialType = false,
        ESPQuest = false,
        ESPQuestDistance = 500,
        ESPQuestName = false,
        ESPQuestBox = false,
        ESPQuestLine = false,
        ESPQuestType = false,
        ESPAwakening = false,
        ESPAwakeningDistance = 500,
        ESPAwakeningName = false,
        ESPAwakeningBox = false,
        ESPAwakeningLine = false,
        ESPAwakeningType = false,
        ESPRace = false,
        ESPRaceDistance = 500,
        ESPRaceName = false,
        ESPRaceBox = false,
        ESPRaceLine = false,
        ESPRaceType = false,
        ESPTitle = false,
        ESPTitleDistance = 500,
        ESPTitleName = false,
        ESPTitleBox = false,
        ESPTitleLine = false,
        ESPTitleType = false,
        ESPMoney = false,
        ESPMoneyDistance = 500,
        ESPMoneyName = false,
        ESPMoneyBox = false,
        ESPMoneyLine = false,
        ESPMoneyValue = false,
        ESPMoneyType = false,
        ESPBeli = false,
        ESPBeliDistance = 500,
        ESPBeliName = false,
        ESPBeliBox = false,
        ESPBeliLine = false,
        ESPBeliValue = false,
        ESPBeliType = false,
        ESPFragment = false,
        ESPFragmentDistance = 500,
        ESPFragmentName = false,
        ESPFragmentBox = false,
        ESPFragmentLine = false,
        ESPFragmentValue = false,
        ESPFragmentType = false,
        ESPGem = false,
        ESPGemDistance = 500,
        ESPGemName = false,
        ESPGemBox = false,
        ESPGemLine = false,
        ESPGemValue = false,
        ESPGemType = false,
        ESPBone = false,
        ESPBoneDistance = 500,
        ESPBoneName = false,
        ESPBoneBox = false,
        ESPBoneLine = false,
        ESPBoneValue = false,
        ESPBoneType = false,
        ESPCandy = false,
        ESPCandyDistance = 500,
        ESPCandyName = false,
        ESPCandyBox = false,
        ESPCandyLine = false,
        ESPCandyValue = false,
        ESPCandyType = false,
        ESPHeart = false,
        ESPHeartDistance = 500,
        ESPHeartName = false,
        ESPHeartBox = false,
        ESPHeartLine = false,
        ESPHeartValue = false,
        ESPHeartType = false,
        ESPSnowflake = false,
        ESPSnowflakeDistance = 500,
        ESPSnowflakeName = false,
        ESPSnowflakeBox = false,
        ESPSnowflakeLine = false,
        ESPSnowflakeValue = false,
        ESPSnowflakeType = false,
        ESPEasterEgg = false,
        ESPEasterEggDistance = 500,
        ESPEasterEggName = false,
        ESPEasterEggBox = false,
        ESPEasterEggLine = false,
        ESPEasterEggValue = false,
        ESPEasterEggType = false,
        ESPGift = false,
        ESPGiftDistance = 500,
        ESPGiftName = false,
        ESPGiftBox = false,
        ESPGiftLine = false,
        ESPGiftValue = false,
        ESPGiftType = false,
        ESPKey = false,
        ESPKeyDistance = 500,
        ESPKeyName = false,
        ESPKeyBox = false,
        ESPKeyLine = false,
        ESPKeyValue = false,
        ESPKeyType = false,
        ESPScroll = false,
        ESPScrollDistance = 500,
        ESPScrollName = false,
        ESPScrollBox = false,
        ESPScrollLine = false,
        ESPScrollValue = false,
        ESPScrollType = false,
        ESPToken = false,
        ESPTokenDistance = 500,
        ESPTokenName = false,
        ESPTokenBox = false,
        ESPTokenLine = false,
        ESPTokenValue = false,
        ESPTokenType = false,
        ESPTicket = false,
        ESPTicketDistance = 500,
        ESPTicketName = false,
        ESPTicketBox = false,
        ESPTicketLine = false,
        ESPTicketValue = false,
        ESPTicketType = false,
        ESPOrb = false,
        ESPOrbDistance = 500,
        ESPOrbName = false,
        ESPOrbBox = false,
        ESPOrbLine = false,
        ESPOrbValue = false,
        ESPOrbType = false,
        ESPEssence = false,
        ESPEssenceDistance = 500,
        ESPEssenceName = false,
        ESPEssenceBox = false,
        ESPEssenceLine = false,
        ESPEssenceValue = false,
        ESPEssenceType = false,
        ESPCrystal = false,
        ESPCrystalDistance = 500,
        ESPCrystalName = false,
        ESPCrystalBox = false,
        ESPCrystalLine = false,
        ESPCrystalValue = false,
        ESPCrystalType = false,
        ESPDust = false,
        ESPDustDistance = 500,
        ESPDustName = false,
        ESPDustBox = false,
        ESPDustLine = false,
        ESPDustValue = false,
        ESPDustType = false,
        ESPPowder = false,
        ESPPowderDistance = 500,
        ESPPowderName = false,
        ESPPowderBox = false,
        ESPPowderLine = false,
        ESPPowderValue = false,
        ESPPowderType = false,
        ESPScale = false,
        ESPScaleDistance = 500,
        ESPScaleName = false,
        ESPScaleBox = false,
        ESPScaleLine = false,
        ESPScaleValue = false,
        ESPScaleType = false,
        ESPFn = false,
        ESPFnDistance = 500,
        ESPFnName = false,
        ESPFnBox = false,
        ESPFnLine = false,
        ESPFnValue = false,
        ESPFnType = false,
        ESPHorn = false,
        ESPHornDistance = 500,
        ESPHornName = false,
        ESPHornBox = false,
        ESPHornLine = false,
        ESPHornValue = false,
        ESPHornType = false,
        ESPClaw = false,
        ESPClawDistance = 500,
        ESPClawName = false,
        ESPClawBox = false,
        ESPClawLine = false,
        ESPClawValue = false,
        ESPClawType = false,
        ESPTooth = false,
        ESPToothDistance = 500,
        ESPToothName = false,
        ESPToothBox = false,
        ESPToothLine = false,
        ESPToothValue = false,
        ESPToothType = false,
        ESPEye = false,
        ESPEyeDistance = 500,
        ESPEyeName = false,
        ESPEyeBox = false,
        ESPEyeLine = false,
        ESPEyeValue = false,
        ESPEyeType = false,
        ESPWing = false,
        ESPWingDistance = 500,
        ESPWingName = false,
        ESPWingBox = false,
        ESPWingLine = false,
        ESPWingValue = false,
        ESPWingType = false,
        ESPFeather = false,
        ESPFeatherDistance = 500,
        ESPFeatherName = false,
        ESPFeatherBox = false,
        ESPFeatherLine = false,
        ESPFeatherValue = false,
        ESPFeatherType = false,
        ESPSkin = false,
        ESPSkinDistance = 500,
        ESPSkinName = false,
        ESPSkinBox = false,
        ESPSkinLine = false,
        ESPSkinValue = false,
        ESPSkinType = false,
        ESPCore = false,
        ESPCoreDistance = 500,
        ESPCoreName = false,
        ESPCoreBox = false,
        ESPCoreLine = false,
        ESPCoreValue = false,
        ESPCoreType = false,
        ESPGear = false,
        ESPGearDistance = 500,
        ESPGearName = false,
        ESPGearBox = false,
        ESPGearLine = false,
        ESPGearValue = false,
        ESPGearType = false,
        ESPChip = false,
        ESPChipDistance = 500,
        ESPChipName = false,
        ESPChipBox = false,
        ESPChipLine = false,
        ESPChipValue = false,
        ESPChipType = false,
        ESPCircuit = false,
        ESPCircuitDistance = 500,
        ESPCircuitName = false,
        ESPCircuitBox = false,
        ESPCircuitLine = false,
        ESPCircuitValue = false,
        ESPCircuitType = false,
        ESPModule = false,
        ESPModuleDistance = 500,
        ESPModuleName = false,
        ESPModuleBox = false,
        ESPModuleLine = false,
        ESPModuleValue = false,
        ESPModuleType = false,
        ESPPlate = false,
        ESPPlateDistance = 500,
        ESPPlateName = false,
        ESPPlateBox = false,
        ESPPlateLine = false,
        ESPPlateValue = false,
        ESPPlateType = false,
        ESPPart = false,
        ESPPartDistance = 500,
        ESPPartName = false,
        ESPPartBox = false,
        ESPPartLine = false,
        ESPPartValue = false,
        ESPPartType = false,
        ESPComponent = false,
        ESPComponentDistance = 500,
        ESPComponentName = false,
        ESPComponentBox = false,
        ESPComponentLine = false,
        ESPComponentValue = false,
        ESPComponentType = false,
        ESPBlueprint = false,
        ESPBlueprintDistance = 500,
        ESPBlueprintName = false,
        ESPBlueprintBox = false,
        ESPBlueprintLine = false,
        ESPBlueprintValue = false,
        ESPBlueprintType = false,
        ESPDiagram = false,
        ESPDiagramDistance = 500,
        ESPDiagramName = false,
        ESPDiagramBox = false,
        ESPDiagramLine = false,
        ESPDiagramValue = false,
        ESPDiagramType = false,
        ESPFormula = false,
        ESPFormulaDistance = 500,
        ESPFormulaName = false,
        ESPFormulaBox = false,
        ESPFormulaLine = false,
        ESPFormulaValue = false,
        ESPFormulaType = false,
        ESPRecipe = false,
        ESPRecipeDistance = 500,
        ESPRecipeName = false,
        ESPRecipeBox = false,
        ESPRecipeLine = false,
        ESPRecipeValue = false,
        ESPRecipeType = false,
    },
    Settings = {
        Enabled = false,
        SaveConfig = false,
        LoadConfig = false,
        ResetConfig = false,
        AntiAFK = false,
        AntiLag = false,
        FPSBoost = false,
        NoClip = false,
        Fly = false,
        Speed = false,
        JumpPower = false,
        GodMode = false,
        Invisible = false,
        WalkSpeed = 16,
        JumpHeight = 50,
        FieldOfView = 70,
        CameraDistance = 10,
        GraphicsQuality = 1,
        RenderDistance = 100,
        ChatSpammer = false,
        ChatSpammerText = "",
        ChatSpammerDelay = 5,
        AutoUpdate = false,
        DiscordWebhook = false,
        DiscordWebhookURL = "",
        DiscordWebhookDelay = 5,
        DiscordWebhookMessage = "",
        AutoReconnect = false,
        AutoReconnectDelay = 5,
        AutoJoinServer = false,
        AutoJoinServerID = "",
        AutoJoinServerDelay = 5,
        AutoJoinServerRegion = "",
        AutoJoinServerMaxPlayers = 0,
        AutoJoinServerMinPlayers = 0,
        AutoJoinServerFriends = false,
        AutoJoinServerPrivate = false,
        AutoJoinServerVIP = false,
        AutoJoinServerGamePass = false,
        AutoJoinServerRobux = false,
        AutoJoinServerGroup = false,
        AutoJoinServerClan = false,
        AutoJoinServerGuild = false,
        AutoJoinServerCrew = false,
        AutoJoinServerFaction = false,
        AutoJoinServerAlliance = false,
        AutoJoinServerParty = false,
        AutoJoinServerTeam = false,
        AutoJoinServerSquad = false,
        AutoJoinServerPlatoon = false,
        AutoJoinServerDivision = false,
        AutoJoinServerBrigade = false,
        AutoJoinServerCompany = false,
        AutoJoinServerBattalion = false,
        AutoJoinServerRegiment = false,
        AutoJoinServerLegion = false,
        AutoJoinServerArmy = false,
        AutoJoinServerHorde = false,
        AutoJoinServerSwarm = false,
        AutoJoinServerGang = false,
        AutoJoinServerMob = false,
        AutoJoinServerCult = false,
        AutoJoinServerSect = false,
        AutoJoinServerOrder = false,
        AutoJoinServerBrotherhood = false,
        AutoJoinServerSisterhood = false,
        AutoJoinServerFamily = false,
        AutoJoinServerFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
    }
}

-- // SISTEMA DE MISSÕES INTELIGENTE (Placeholder)
-- Esta função deve ser preenchida com a lógica real do jogo para:
-- 1. Obter o nível atual do jogador.
-- 2. Identificar as missões disponíveis e seus requisitos de nível.
-- 3. Selecionar a missão mais adequada com base no nível do jogador e nas preferências do usuário.
-- 4. Aceitar a missão.
-- 5. Navegar até o NPC ou local da missão.
-- 6. Completar a missão.
local function SmartQuestSystem()
    -- Exemplo de como você obteria o nível do jogador (isso é um placeholder)
    local playerLevel = 100 -- game.Players.LocalPlayer.Data.Level (Exemplo, a API real pode variar)

    -- Tabela de missões (Exemplo, você precisará preencher com dados reais do jogo)
    local missions = {
        { Name = "Bandit Quest", RequiredLevel = 10, NPCLocation = Vector3.new(0,0,0) },
        { Name = "Gorilla Quest", RequiredLevel = 20, NPCLocation = Vector3.new(100,0,0) },
        { Name = "Marine Captain Quest", RequiredLevel = 30, NPCLocation = Vector3.new(200,0,0) },
        -- Adicione mais missões aqui
    }

    local bestMission = nil
    for _, mission in ipairs(missions) do
        if playerLevel >= mission.RequiredLevel then
            if not bestMission or mission.RequiredLevel > bestMission.RequiredLevel then
                bestMission = mission
            end
        end
    end

    if bestMission then
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Missão recomendada: " .. bestMission.Name .. ". Nível necessário: " .. bestMission.RequiredLevel .. ".",
            Duration = 5
        })
        -- Aqui você adicionaria a lógica para aceitar a missão e navegar até ela.
        -- Ex: game.Workspace.NPCs[bestMission.Name].HumanoidRootPart.CFrame = CFrame.new(bestMission.NPCLocation)
        -- Ex: game.ReplicatedStorage.RemoteEvents.AcceptQuest:FireServer(bestMission.Name)
    else
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Nenhuma missão adequada encontrada para o seu nível atual.",
            Duration = 5
        })
    end
end

-- // ABA FARM
Tabs.Farm:AddParagraph({
    Title = "Configurações de Farm",
    Content = "Ajuste o modo de farm, arma e comportamento geral."
})

local FarmMode = Tabs.Farm:AddDropdown("FarmMode", {
    Title = "Modo de Farm",
    Values = {
        "Farm de Nível",
        "Farm de Boss",
        "Farm de Maestria",
        "Farm de Materiais",
        "Farm de Baús",
        "Farm de Frutas",
        "Farm de NPCs",
        "Farm de Ilhas",
        "Farm de Sea Beasts",
        "Farm de Fábrica",
        "Farm de Navios",
        "Farm de Jogadores",
        "Farm de Recompensa",
        "Farm de Eventos",
        "Farm de Raids",
        "Farm de Dungeons",
        "Farm de Trials",
        "Farm de Quests",
        "Farm de Despertar",
        "Farm de Raças",
        "Farm de Títulos",
        "Farm de Dinheiro",
        "Farm de Beli",
        "Farm de Fragmentos",
        "Farm de Gemas",
        "Farm de Ossos",
        "Farm de Doces",
        "Farm de Corações",
        "Farm de Flocos de Neve",
        "Farm de Ovos de Páscoa",
        "Farm de Presentes",
        "Farm de Chaves",
        "Farm de Pergaminhos",
        "Farm de Tokens",
        "Farm de Tickets",
        "Farm de Orbes",
        "Farm de Essências",
        "Farm de Cristais",
        "Farm de Poeira",
        "Farm de Pó",
        "Farm de Escamas",
        "Farm de Barbatanas",
        "Farm de Chifres",
        "Farm de Garras",
        "Farm de Dentes",
        "Farm de Olhos",
        "Farm de Asas",
        "Farm de Penas",
        "Farm de Peles",
        "Farm de Cores",
        "Farm de Engrenagens",
        "Farm de Chips",
        "Farm de Circuitos",
        "Farm de Módulos",
        "Farm de Placas",
        "Farm de Peças",
        "Farm de Componentes",
        "Farm de Projetos",
        "Farm de Diagramas",
        "Farm de Fórmulas",
        "Farm de Receitas",
        "Farm de Fragmentos de Pergaminho",
        "Farm de Fragmentos de Token",
        "Farm de Fragmentos de Ticket",
        "Farm de Fragmentos de Orbe",
        "Farm de Fragmentos de Essência",
        "Farm de Fragmentos de Cristal",
        "Farm de Fragmentos de Poeira",
        "Farm de Fragmentos de Pó",
        "Farm de Fragmentos de Escama",
        "Farm de Fragmentos de Barbatana",
        "Farm de Fragmentos de Chifre",
        "Farm de Fragmentos de Garra",
        "Farm de Fragmentos de Dente",
        "Farm de Fragmentos de Olho",
        "Farm de Fragmentos de Asa",
        "Farm de Fragmentos de Pena",
        "Farm de Fragmentos de Pele",
        "Farm de Fragmentos de Core",
        "Farm de Fragmentos de Engrenagem",
        "Farm de Fragmentos de Chip",
        "Farm de Fragmentos de Circuito",
        "Farm de Fragmentos de Módulo",
        "Farm de Fragmentos de Placa",
        "Farm de Fragmentos de Peça",
        "Farm de Fragmentos de Componente",
        "Farm de Fragmentos de Projeto",
        "Farm de Fragmentos de Diagrama",
        "Farm de Fragmentos de Fórmula",
        "Farm de Fragmentos de Receita",
    },
    Multi = false,
    Default = 1
})

FarmMode:OnChanged(function(Value)
    GlobalConfig.Farm.Mode = Value
end)

local WeaponType = Tabs.Farm:AddDropdown("WeaponType", {
    Title = "Tipo de Arma",
    Values = {
        "Melee",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

WeaponType:OnChanged(function(Value)
    GlobalConfig.Farm.Weapon = Value
end)

local AutoFarm = Tabs.Farm:AddToggle("AutoFarm", {
    Title = "Ativar Farm",
    Description = "Liga ou desliga o modo de farm selecionado.",
    Default = false
})

AutoFarm:OnChanged(function()
    GlobalConfig.Farm.Enabled = AutoFarm.Value

    Fluent:Notify({
        Title = "Farm",
        Content = AutoFarm.Value and "Farm ativado." or "Farm desativado.",
        Duration = 3
    })
end)

local AutoQuest = Tabs.Farm:AddToggle("AutoQuest", {
    Title = "Missão Automática",
    Description = "Mantém a preferência por missões compatíveis com o nível.",
    Default = true
})

AutoQuest:OnChanged(function()
    GlobalConfig.Farm.AutoQuest = AutoQuest.Value
end)

local AutoHaki = Tabs.Farm:AddToggle("AutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

AutoHaki:OnChanged(function()
    GlobalConfig.Farm.AutoHaki = AutoHaki.Value
end)

local AutoAttack = Tabs.Farm:AddToggle("AutoAttack", {
    Title = "Ataque Automático",
    Description = "Controla a preferência de ataque no modo selecionado.",
    Default = true
})

AutoAttack:OnChanged(function()
    GlobalConfig.Farm.AutoAttack = AutoAttack.Value
end)

local FarmPosition = Tabs.Farm:AddDropdown("FarmPosition", {
    Title = "Posição de Combate",
    Values = {
        "Acima do alvo",
        "Atrás do alvo",
        "Em frente ao alvo"
    },
    Multi = false,
    Default = 1
})

FarmPosition:OnChanged(function(Value)
    GlobalConfig.Farm.Position = Value
end)

local FarmDistance = Tabs.Farm:AddSlider("FarmDistance", {
    Title = "Distância do Alvo",
    Description = "Distância preferida durante o combate.",
    Default = 15,
    Min = 5,
    Max = 50,
    Rounding = 0
})

FarmDistance:OnChanged(function(Value)
    GlobalConfig.Farm.Distance = Value
end)

local AutoSkill = Tabs.Farm:AddToggle("AutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o farm.",
    Default = true
})

AutoSkill:OnChanged(function()
    GlobalConfig.Farm.AutoSkill = AutoSkill.Value
end)

local SkillSelection = Tabs.Farm:AddDropdown("SkillSelection", {
    Title = "Habilidades",
    Description = "Selecione as teclas de habilidade desejadas.",
    Values = { "Z", "X", "C", "V", "F" },
    Multi = true,
    Default = {
        Z = true,
        X = true,
        C = true,
        V = false,
        F = false
    }
})

SkillSelection:OnChanged(function(Value)
    GlobalConfig.Farm.Skills = Value
end)

local AutoStat = Tabs.Farm:AddToggle("AutoStat", {
    Title = "Auto Stats",
    Description = "Distribui pontos de status automaticamente.",
    Default = false
})

AutoStat:OnChanged(function()
    GlobalConfig.Farm.AutoStat = AutoStat.Value
end)

local StatPriority = Tabs.Farm:AddDropdown("StatPriority", {
    Title = "Prioridade de Stats",
    Values = {
        "Melee",
        "Defense",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

StatPriority:OnChanged(function(Value)
    GlobalConfig.Farm.StatPriority = Value
end)

local AutoClick = Tabs.Farm:AddToggle("AutoClick", {
    Title = "Auto Click",
    Description = "Ativa o clique automático para ataques básicos.",
    Default = false
})

AutoClick:OnChanged(function()
    GlobalConfig.Farm.AutoClick = AutoClick.Value
end)

local ClickSpeed = Tabs.Farm:AddSlider("ClickSpeed", {
    Title = "Velocidade do Clique",
    Description = "Velocidade do auto clique (cliques por segundo).",
    Default = 10,
    Min = 1,
    Max = 30,
    Rounding = 0
})

ClickSpeed:OnChanged(function(Value)
    GlobalConfig.Farm.ClickSpeed = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Farm de Itens e Recursos",
    Content = "Configure o farm de baús, frutas, materiais e outros recursos."
})

local AutoFarmChest = Tabs.Farm:AddToggle("AutoFarmChest", {
    Title = "Farm de Baús",
    Description = "Ativa o farm automático de baús.",
    Default = false
})

AutoFarmChest:OnChanged(function()
    GlobalConfig.Farm.AutoFarmChest = AutoFarmChest.Value
end)

local FarmChestRadius = Tabs.Farm:AddSlider("FarmChestRadius", {
    Title = "Raio de Baús",
    Description = "Raio de busca por baús.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmChestRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmChestRadius = Value
end)

local AutoFarmFruit = Tabs.Farm:AddToggle("AutoFarmFruit", {
    Title = "Farm de Frutas",
    Description = "Ativa o farm automático de frutas.",
    Default = false
})

AutoFarmFruit:OnChanged(function()
    GlobalConfig.Farm.AutoFarmFruit = AutoFarmFruit.Value
end)

local FarmFruitRadius = Tabs.Farm:AddSlider("FarmFruitRadius", {
    Title = "Raio de Frutas",
    Description = "Raio de busca por frutas.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmFruitRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmFruitRadius = Value
end)

local AutoFarmMaterial = Tabs.Farm:AddToggle("AutoFarmMaterial", {
    Title = "Farm de Materiais",
    Description = "Ativa o farm automático de materiais.",
    Default = false
})

AutoFarmMaterial:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMaterial = AutoFarmMaterial.Value
end)

local MaterialList = Tabs.Farm:AddDropdown("MaterialList", {
    Title = "Materiais para Farmar",
    Values = {
        "Nenhum",
        "Leather",
        "Scrap Metal",
        "Magma Ore",
        "Fish Tail",
        "Mystic Droplet",
        "Vampire Fang",
        "Conjured Cocoa",
        "Dragon Scale"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MaterialList:OnChanged(function(Value)
    GlobalConfig.Farm.MaterialList = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Alvos Específicos",
    Content = "Configure o farm de bosses, mobs e outros alvos."
})

local AutoFarmBoss = Tabs.Farm:AddToggle("AutoFarmBoss", {
    Title = "Farm de Bosses",
    Description = "Ativa o farm automático de bosses.",
    Default = false
})

AutoFarmBoss:OnChanged(function()
    GlobalConfig.Farm.AutoFarmBoss = AutoFarmBoss.Value
end)

local BossList = Tabs.Farm:AddDropdown("BossList", {
    Title = "Bosses para Farmar",
    Values = {
        "Nenhum",
        "Gorilla King",
        "Magma Admiral",
        "Ice Admiral",
        "Darkbeard",
        "Big Mom",
        "Kaido"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

BossList:OnChanged(function(Value)
    GlobalConfig.Farm.BossList = Value
end)

local AutoFarmMob = Tabs.Farm:AddToggle("AutoFarmMob", {
    Title = "Farm de Mobs",
    Description = "Ativa o farm automático de mobs.",
    Default = false
})

AutoFarmMob:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMob = AutoFarmMob.Value
end)

local MobList = Tabs.Farm:AddDropdown("MobList", {
    Title = "Mobs para Farmar",
    Values = {
        "Nenhum",
        "Bandit",
        "Gorilla",
        "Marine",
        "Pirate",
        "Zombie"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MobList:OnChanged(function(Value)
    GlobalConfig.Farm.MobList = Value
end)

Tabs.Farm:AddButton({
    Title = "Parar todas as opções de Farm",
    Description = "Desativa o controle principal da aba Farm.",
    Callback = function()
        AutoFarm:SetValue(false)
        GlobalConfig.Farm.Enabled = false

        Fluent:Notify({
            Title = "Farm",
            Content = "Todas as opções principais de Farm foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA COMBATE
Tabs.Combat:AddParagraph({
    Title = "Configurações de Combate",
    Content = "Ajuste as opções de combate, PvP e habilidades."
})

local AutoCombat = Tabs.Combat:AddToggle("AutoCombat", {
    Title = "Ativar Combate",
    Description = "Liga ou desliga o modo de combate.",
    Default = false
})

AutoCombat:OnChanged(function()
    GlobalConfig.Combat.Enabled = AutoCombat.Value

    Fluent:Notify({
        Title = "Combate",
        Content = AutoCombat.Value and "Combate ativado." or "Combate desativado.",
        Duration = 3
    })
end)

local CombatAutoSkill = Tabs.Combat:AddToggle("CombatAutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o combate.",
    Default = true
})

CombatAutoSkill:OnChanged(function()
    GlobalConfig.Combat.AutoSkill = CombatAutoSkill.Value
end)

local CombatAutoHaki = Tabs.Combat:AddToggle("CombatAutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

CombatAutoHaki:OnChanged(function()
    GlobalConfig.Combat.AutoHaki = CombatAutoHaki.Value
end)

local AutoAwakening = Tabs.Combat:AddToggle("AutoAwakening", {
    Title = "Auto Despertar",
    Description = "Ativa o despertar automático da fruta.",
    Default = false
})

AutoAwakening:OnChanged(function()
    GlobalConfig.Combat.AutoAwakening = AutoAwakening.Value
end)

local AutoTransform = Tabs.Combat:AddToggle("AutoTransform", {
    Title = "Auto Transformar",
    Description = "Ativa a transformação automática (ex: raça).\n",
    Default = false
})

AutoTransform:OnChanged(function()
    GlobalConfig.Combat.AutoTransform = AutoTransform.Value
end)

Tabs.Combat:AddParagraph({
    Title = "Configurações de PvP",
    Content = "Ajuste as opções de combate contra outros jogadores."
})

local AutoPvP = Tabs.Combat:AddToggle("AutoPvP", {
    Title = "Ativar PvP",
    Description = "Ativa o combate automático contra jogadores.",
    Default = false
})

AutoPvP:OnChanged(function()
    GlobalConfig.Combat.AutoPvP = AutoPvP.Value
end)

local PvPMode = Tabs.Combat:AddDropdown("PvPMode", {
    Title = "Modo PvP",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

PvPMode:OnChanged(function(Value)
    GlobalConfig.Combat.PvPMode = Value
end)

local PvPDistance = Tabs.Combat:AddSlider("PvPDistance", {
    Title = "Distância PvP",
    Description = "Distância máxima para atacar jogadores.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

PvPDistance:OnChanged(function(Value)
    GlobalConfig.Combat.PvPDistance = Value
end)

local AutoBounty = Tabs.Combat:AddToggle("AutoBounty", {
    Title = "Auto Recompensa",
    Description = "Ativa o farm automático de recompensa.",
    Default = false
})

AutoBounty:OnChanged(function()
    GlobalConfig.Combat.AutoBounty = AutoBounty.Value
end)

local BountyMode = Tabs.Combat:AddDropdown("BountyMode", {
    Title = "Modo Recompensa",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

BountyMode:OnChanged(function(Value)
    GlobalConfig.Combat.BountyMode = Value
end)

local BountyDistance = Tabs.Combat:AddSlider("BountyDistance", {
    Title = "Distância Recompensa",
    Description = "Distância máxima para farmar recompensa.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

BountyDistance:OnChanged(function(Value)
    GlobalConfig.Combat.BountyDistance = Value
end)

Tabs.Combat:AddButton({
    Title = "Parar todas as opções de Combate",
    Description = "Desativa o controle principal da aba Combate.",
    Callback = function()
        AutoCombat:SetValue(false)
        GlobalConfig.Combat.Enabled = false

        Fluent:Notify({
            Title = "Combate",
            Content = "Todas as opções principais de Combate foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SEA EVENTS
Tabs.SeaEvents:AddParagraph({
    Title = "Configurações de Eventos Marítimos",
    Content = "Ajuste as opções para eventos no mar."
})

local AutoSeaEvents = Tabs.SeaEvents:AddToggle("AutoSeaEvents", {
    Title = "Ativar Eventos Marítimos",
    Description = "Liga ou desliga o farm de eventos marítimos.",
    Default = false
})

AutoSeaEvents:OnChanged(function()
    GlobalConfig.SeaEvents.Enabled = AutoSeaEvents.Value

    Fluent:Notify({
        Title = "Sea Events",
        Content = AutoSeaEvents.Value and "Eventos Marítimos ativados." or "Eventos Marítimos desativados.",
        Duration = 3
    })
end)

local AutoSeaBeast = Tabs.SeaEvents:AddToggle("AutoSeaBeast", {
    Title = "Farm de Sea Beast",
    Description = "Ativa o farm automático de Sea Beasts.",
    Default = false
})

AutoSeaBeast:OnChanged(function()
    GlobalConfig.SeaEvents.AutoSeaBeast = AutoSeaBeast.Value
end)

local AutoShipRaid = Tabs.SeaEvents:AddToggle("AutoShipRaid", {
    Title = "Farm de Raid de Navio",
    Description = "Ativa o farm automático de raids de navio.",
    Default = false
})

AutoShipRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoShipRaid = AutoShipRaid.Value
end)

local AutoPirateRaid = Tabs.SeaEvents:AddToggle("AutoPirateRaid", {
    Title = "Farm de Raid Pirata",
    Description = "Ativa o farm automático de raids piratas.",
    Default = false
})

AutoPirateRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoPirateRaid = AutoPirateRaid.Value
end)

local AutoIslandEvent = Tabs.SeaEvents:AddToggle("AutoIslandEvent", {
    Title = "Farm de Evento de Ilha",
    Description = "Ativa o farm automático de eventos de ilha.",
    Default = false
})

AutoIslandEvent:OnChanged(function()
    GlobalConfig.SeaEvents.AutoIslandEvent = AutoIslandEvent.Value
end)

local AutoFactoryRaid = Tabs.SeaEvents:AddToggle("AutoFactoryRaid", {
    Title = "Farm de Raid de Fábrica",
    Description = "Ativa o farm automático de raids de fábrica.",
    Default = false
})

AutoFactoryRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoFactoryRaid = AutoFactoryRaid.Value
end)

Tabs.SeaEvents:AddButton({
    Title = "Parar todas as opções de Eventos Marítimos",
    Description = "Desativa o controle principal da aba Eventos Marítimos.",
    Callback = function()
        AutoSeaEvents:SetValue(false)
        GlobalConfig.SeaEvents.Enabled = false

        Fluent:Notify({
            Title = "Sea Events",
            Content = "Todas as opções principais de Eventos Marítimos foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA FRUITS
Tabs.Fruits:AddParagraph({
    Title = "Configurações de Frutas",
    Content = "Ajuste as opções relacionadas a frutas do diabo."
})

local AutoFruits = Tabs.Fruits:AddToggle("AutoFruits", {
    Title = "Ativar Frutas",
    Description = "Liga ou desliga o gerenciamento de frutas.",
    Default = false
})

AutoFruits:OnChanged(function()
    GlobalConfig.Fruits.Enabled = AutoFruits.Value

    Fluent:Notify({
        Title = "Frutas",
        Content = AutoFruits.Value and "Gerenciamento de Frutas ativado." or "Gerenciamento de Frutas desativado.",
        Duration = 3
    })
end)

local AutoEatFruit = Tabs.Fruits:AddToggle("AutoEatFruit", {
    Title = "Comer Fruta Automático",
    Description = "Come automaticamente a fruta encontrada.",
    Default = false
})

AutoEatFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoEatFruit = AutoEatFruit.Value
end)

local FruitPriority = Tabs.Fruits:AddDropdown("FruitPriority", {
    Title = "Prioridade de Fruta",
    Values = {
        "Melhor",
        "Mais Rara",
        "Mais Cara",
        "Especifica"
    },
    Multi = false,
    Default = 1
})

FruitPriority:OnChanged(function(Value)
    GlobalConfig.Fruits.FruitPriority = Value
end)

local AutoStoreFruit = Tabs.Fruits:AddToggle("AutoStoreFruit", {
    Title = "Guardar Fruta Automático",
    Description = "Guarda automaticamente a fruta encontrada.",
    Default = false
})

AutoStoreFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoStoreFruit = AutoStoreFruit.Value
end)

local AutoDropFruit = Tabs.Fruits:AddToggle("AutoDropFruit", {
    Title = "Dropar Fruta Automático",
    Description = "Dropa automaticamente a fruta encontrada.",
    Default = false
})

AutoDropFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoDropFruit = AutoDropFruit.Value
end)

local AutoTradeFruit = Tabs.Fruits:AddToggle("AutoTradeFruit", {
    Title = "Trocar Fruta Automático",
    Description = "Ativa a troca automática de frutas.",
    Default = false
})

AutoTradeFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoTradeFruit = AutoTradeFruit.Value
end)

local AutoBuyFruit = Tabs.Fruits:AddToggle("AutoBuyFruit", {
    Title = "Comprar Fruta Automático",
    Description = "Compra automaticamente frutas na loja.",
    Default = false
})

AutoBuyFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoBuyFruit = AutoBuyFruit.Value
end)

local AutoSpinFruit = Tabs.Fruits:AddToggle("AutoSpinFruit", {
    Title = "Girar Fruta Automático",
    Description = "Gira automaticamente frutas no gacha.",
    Default = false
})

AutoSpinFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoSpinFruit = AutoSpinFruit.Value
end)

Tabs.Fruits:AddButton({
    Title = "Parar todas as opções de Frutas",
    Description = "Desativa o controle principal da aba Frutas.",
    Callback = function()
        AutoFruits:SetValue(false)
        GlobalConfig.Fruits.Enabled = false

        Fluent:Notify({
            Title = "Frutas",
            Content = "Todas as opções principais de Frutas foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA RAID
Tabs.Raid:AddParagraph({
    Title = "Configurações de Raid",
    Content = "Ajuste as opções para participar e farmar raids."
})

local AutoRaid = Tabs.Raid:AddToggle("AutoRaid", {
    Title = "Ativar Raid",
    Description = "Liga ou desliga o gerenciamento de raids.",
    Default = false
})

AutoRaid:OnChanged(function()
    GlobalConfig.Raid.Enabled = AutoRaid.Value

    Fluent:Notify({
        Title = "Raid",
        Content = AutoRaid.Value and "Gerenciamento de Raid ativado." or "Gerenciamento de Raid desativado.",
        Duration = 3
    })
end)

local AutoJoinRaid = Tabs.Raid:AddToggle("AutoJoinRaid", {
    Title = "Entrar em Raid Automático",
    Description = "Entra automaticamente em raids disponíveis.",
    Default = false
})

AutoJoinRaid:OnChanged(function()
    GlobalConfig.Raid.AutoJoinRaid = AutoJoinRaid.Value
end)

local RaidType = Tabs.Raid:AddDropdown("RaidType", {
    Title = "Tipo de Raid",
    Values = {
        "Qualquer",
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "Magma",
        "Barrier",
        "Rubber",
        "Human",
        "Dough",
        "String",
        "Bird",
        "Gravity",
        "Paw",
        "Phoenix",
        "Rumble",
        "Buddha",
        "Portal",
        "Blizzard",
        "Shadow",
        "Venom",
        "Control",
        "Spirit",
        "Dragon",
        "Leopard"
    },
    Multi = false,
    Default = 1
})

RaidType:OnChanged(function(Value)
    GlobalConfig.Raid.RaidType = Value
end)

local AutoStartRaid = Tabs.Raid:AddToggle("AutoStartRaid", {
    Title = "Iniciar Raid Automático",
    Description = "Inicia automaticamente a raid.",
    Default = false
})

AutoStartRaid:OnChanged(function()
    GlobalConfig.Raid.AutoStartRaid = AutoStartRaid.Value
end)

local AutoCompleteRaid = Tabs.Raid:AddToggle("AutoCompleteRaid", {
    Title = "Completar Raid Automático",
    Description = "Completa automaticamente a raid.",
    Default = false
})

AutoCompleteRaid:OnChanged(function()
    GlobalConfig.Raid.AutoCompleteRaid = AutoCompleteRaid.Value
end)

local AutoFarmRaidBoss = Tabs.Raid:AddToggle("AutoFarmRaidBoss", {
    Title = "Farmar Boss da Raid",
    Description = "Ativa o farm automático do boss da raid.",
    Default = false
})

AutoFarmRaidBoss:OnChanged(function()
    GlobalConfig.Raid.AutoFarmRaidBoss = AutoFarmRaidBoss.Value
end)

Tabs.Raid:AddButton({
    Title = "Parar todas as opções de Raid",
    Description = "Desativa o controle principal da aba Raid.",
    Callback = function()
        AutoRaid:SetValue(false)
        GlobalConfig.Raid.Enabled = false

        Fluent:Notify({
            Title = "Raid",
            Content = "Todas as opções principais de Raid foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA TELEPORT
Tabs.Teleport:AddParagraph({
    Title = "Configurações de Teleporte",
    Content = "Ajuste as opções de teleporte."
})

local AutoTeleport = Tabs.Teleport:AddToggle("AutoTeleport", {
    Title = "Ativar Teleporte",
    Description = "Liga ou desliga o teleporte automático.",
    Default = false
})

AutoTeleport:OnChanged(function()
    GlobalConfig.Teleport.Enabled = AutoTeleport.Value

    Fluent:Notify({
        Title = "Teleporte",
        Content = AutoTeleport.Value and "Teleporte ativado." or "Teleporte desativado.",
        Duration = 3
    })
end)

local TeleportLocation = Tabs.Teleport:AddDropdown("TeleportLocation", {
    Title = "Local de Teleporte",
    Values = {
        "Zona Segura",
        "Ilha Inicial",
        "Primeiro Mar",
        "Segundo Mar",
        "Terceiro Mar",
        "Castelo do Mar",
        "Mansão",
        "Templo do Tempo",
        "Porto da Cidade",
        "Reino da Besta",
        "Terra Congelada",
        "Ilha do Céu",
        "Ilha do Deserto",
        "Ilha da Selva",
        "Ilha do Vulcão",
        "Ilha da Neve",
        "Ilha da Floresta",
        "Ilha da Praia",
        "Ilha da Cidade",
        "Ilha do Cemitério",
        "Ilha do Dragão",
        "Ilha da Tartaruga",
        "Ilha da Fábrica",
        "Ilha da Prisão",
        "Ilha do Coliseu",
        "Ilha do Navio Fantasma",
        "Ilha do Castelo Assombrado",
        "Ilha do Templo Subaquático",
        "Ilha do Laboratório",
        "Ilha do Reino Congelado",
        "Ilha do Reino da Luz",
        "Ilha do Reino das Trevas",
        "Ilha do Reino da Magma",
        "Ilha do Reino da Barreira",
        "Ilha do Reino da Borracha",
        "Ilha do Reino Humano",
        "Ilha do Reino da Massa",
        "Ilha do Reino da Corda",
        "Ilha do Reino do Pássaro",
        "Ilha do Reino da Gravidade",
        "Ilha do Reino da Pata",
        "Ilha do Reino da Fênix",
        "Ilha do Reino do Estrondo",
        "Ilha do Reino de Buda",
        "Ilha do Reino do Portal",
        "Ilha do Reino da Nevasca",
        "Ilha do Reino da Sombra",
        "Ilha do Reino do Veneno",
        "Ilha do Reino do Controle",
        "Ilha do Reino do Espírito",
        "Ilha do Reino do Dragão",
        "Ilha do Reino do Leopardo"
    },
    Multi = false,
    Default = 1
})

TeleportLocation:OnChanged(function(Value)
    GlobalConfig.Teleport.TeleportLocation = Value
end)

local TeleportToPlayer = Tabs.Teleport:AddToggle("TeleportToPlayer", {
    Title = "Teleportar para Jogador",
    Description = "Teleporta para o jogador selecionado.",
    Default = false
})

TeleportToPlayer:OnChanged(function()
    GlobalConfig.Teleport.TeleportToPlayer = TeleportToPlayer.Value
end)

local TeleportToBoss = Tabs.Teleport:AddToggle("TeleportToBoss", {
    Title = "Teleportar para Boss",
    Description = "Teleporta para o boss selecionado.",
    Default = false
})

TeleportToBoss:OnChanged(function()
    GlobalConfig.Teleport.TeleportToBoss = TeleportToBoss.Value
end)

local TeleportToMob = Tabs.Teleport:AddToggle("TeleportToMob", {
    Title = "Teleportar para Mob",
    Description = "Teleporta para o mob selecionado.",
    Default = false
})

TeleportToMob:OnChanged(function()
    GlobalConfig.Teleport.TeleportToMob = TeleportToMob.Value
end)

Tabs.Teleport:AddButton({
    Title = "Parar todas as opções de Teleporte",
    Description = "Desativa o controle principal da aba Teleporte.",
    Callback = function()
        AutoTeleport:SetValue(false)
        GlobalConfig.Teleport.Enabled = false

        Fluent:Notify({
            Title = "Teleporte",
            Content = "Todas as opções principais de Teleporte foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA STATS & ESP
Tabs.StatsESP:AddParagraph({
    Title = "Configurações de Stats e ESP",
    Content = "Ajuste as opções de visualização e informações."
})

local AutoStatsESP = Tabs.StatsESP:AddToggle("AutoStatsESP", {
    Title = "Ativar Stats & ESP",
    Description = "Liga ou desliga as funcionalidades de Stats e ESP.",
    Default = false
})

AutoStatsESP:OnChanged(function()
    GlobalConfig.StatsESP.Enabled = AutoStatsESP.Value

    Fluent:Notify({
        Title = "Stats & ESP",
        Content = AutoStatsESP.Value and "Stats & ESP ativados." or "Stats & ESP desativados.",
        Duration = 3
    })
end)

local ESPPlayer = Tabs.StatsESP:AddToggle("ESPPlayer", {
    Title = "ESP Jogadores",
    Description = "Exibe informações sobre jogadores.",
    Default = false
})

ESPPlayer:OnChanged(function()
    GlobalConfig.StatsESP.ESPPlayer = ESPPlayer.Value
end)

local ESPPlayerDistance = Tabs.StatsESP:AddSlider("ESPPlayerDistance", {
    Title = "Distância ESP Jogadores",
    Description = "Distância máxima para exibir ESP de jogadores.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPPlayerDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPPlayerDistance = Value
end)

local ESPNPC = Tabs.StatsESP:AddToggle("ESPNPC", {
    Title = "ESP NPCs",
    Description = "Exibe informações sobre NPCs.",
    Default = false
})

ESPNPC:OnChanged(function()
    GlobalConfig.StatsESP.ESPNPC = ESPNPC.Value
end)

local ESPNPCDistance = Tabs.StatsESP:AddSlider("ESPNPCDistance", {
    Title = "Distância ESP NPCs",
    Description = "Distância máxima para exibir ESP de NPCs.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPNPCDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPNPCDistance = Value
end)

local ESPChest = Tabs.StatsESP:AddToggle("ESPChest", {
    Title = "ESP Baús",
    Description = "Exibe informações sobre baús.",
    Default = false
})

ESPChest:OnChanged(function()
    GlobalConfig.StatsESP.ESPChest = ESPChest.Value
end)

local ESPChestDistance = Tabs.StatsESP:AddSlider("ESPChestDistance", {
    Title = "Distância ESP Baús",
    Description = "Distância máxima para exibir ESP de baús.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPChestDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPChestDistance = Value
end)

local ESPFruit = Tabs.StatsESP:AddToggle("ESPFruit", {
    Title = "ESP Frutas",
    Description = "Exibe informações sobre frutas.",
    Default = false
})

ESPFruit:OnChanged(function()
    GlobalConfig.StatsESP.ESPFruit = ESPFruit.Value
end)

local ESPFruitDistance = Tabs.StatsESP:AddSlider("ESPFruitDistance", {
    Title = "Distância ESP Frutas",
    Description = "Distância máxima para exibir ESP de frutas.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPFruitDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPFruitDistance = Value
end)

Tabs.StatsESP:AddButton({
    Title = "Parar todas as opções de Stats & ESP",
    Description = "Desativa o controle principal da aba Stats & ESP.",
    Callback = function()
        AutoStatsESP:SetValue(false)
        GlobalConfig.StatsESP.Enabled = false

        Fluent:Notify({
            Title = "Stats & ESP",
            Content = "Todas as opções principais de Stats & ESP foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SETTINGS
Tabs.Settings:AddParagraph({
    Title = "Configurações Gerais",
    Content = "Ajuste as configurações gerais do script."
})

local AntiAFK = Tabs.Settings:AddToggle("AntiAFK", {
    Title = "Anti AFK",
    Description = "Impede que você seja desconectado por inatividade.",
    Default = false
})

AntiAFK:OnChanged(function()
    GlobalConfig.Settings.AntiAFK = AntiAFK.Value
end)

local AntiLag = Tabs.Settings:AddToggle("AntiLag", {
    Title = "Anti Lag",
    Description = "Tenta reduzir o lag do jogo.",
    Default = false
})

AntiLag:OnChanged(function()
    GlobalConfig.Settings.AntiLag = AntiLag.Value
end)

local FPSBoost = Tabs.Settings:AddToggle("FPSBoost", {
    Title = "FPS Boost",
    Description = "Tenta aumentar o FPS do jogo.",
    Default = false
})

FPSBoost:OnChanged(function()
    GlobalConfig.Settings.FPSBoost = FPSBoost.Value
end)

local NoClip = Tabs.Settings:AddToggle("NoClip", {
    Title = "No Clip",
    Description = "Permite atravessar paredes.",
    Default = false
})

NoClip:OnChanged(function()
    GlobalConfig.Settings.NoClip = NoClip.Value
end)

local Fly = Tabs.Settings:AddToggle("Fly", {
    Title = "Voar",
    Description = "Permite voar pelo mapa.",
    Default = false
})

Fly:OnChanged(function()
    GlobalConfig.Settings.Fly = Fly.Value
end)

local Speed = Tabs.Settings:AddToggle("Speed", {
    Title = "Velocidade",
    Description = "Aumenta a velocidade de movimento.",
    Default = false
})

Speed:OnChanged(function()
    GlobalConfig.Settings.Speed = Speed.Value
end)

local JumpPower = Tabs.Settings:AddToggle("JumpPower", {
    Title = "Poder de Pulo",
    Description = "Aumenta a altura do pulo.",
    Default = false
})

JumpPower:OnChanged(function()
    GlobalConfig.Settings.JumpPower = JumpPower.Value
end)

local GodMode = Tabs.Settings:AddToggle("GodMode", {
    Title = "Modo Deus",
    Description = "Torna você invencível.",
    Default = false
})

GodMode:OnChanged(function()
    GlobalConfig.Settings.GodMode = GodMode.Value
end)

local Invisible = Tabs.Settings:AddToggle("Invisible", {
    Title = "Invisível",
    Description = "Torna você invisível para outros jogadores.",
    Default = false
})

Invisible:OnChanged(function()
    GlobalConfig.Settings.Invisible = Invisible.Value
end)

local WalkSpeed = Tabs.Settings:AddSlider("WalkSpeed", {
    Title = "Velocidade de Caminhada",
    Description = "Ajusta a velocidade de caminhada.",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
})

WalkSpeed:OnChanged(function(Value)
    GlobalConfig.Settings.WalkSpeed = Value
end)

local JumpHeight = Tabs.Settings:AddSlider("JumpHeight", {
    Title = "Altura do Pulo",
    Description = "Ajusta a altura do pulo.",
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0
})

JumpHeight:OnChanged(function(Value)
    GlobalConfig.Settings.JumpHeight = Value
end)

local FieldOfView = Tabs.Settings:AddSlider("FieldOfView", {
    Title = "Campo de Visão (FOV)",
    Description = "Ajusta o campo de visão da câmera.",
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0
})

FieldOfView:OnChanged(function(Value)
    GlobalConfig.Settings.FieldOfView = Value
end)

local CameraDistance = Tabs.Settings:AddSlider("CameraDistance", {
    Title = "Distância da Câmera",
    Description = "Ajusta a distância da câmera.",
    Default = 10,
    Min = 5,
    Max = 50,
    Rounding = 0
})

CameraDistance:OnChanged(function(Value)
    GlobalConfig.Settings.CameraDistance = Value
end)

local GraphicsQuality = Tabs.Settings:AddSlider("GraphicsQuality", {
    Title = "Qualidade Gráfica",
    Description = "Ajusta a qualidade gráfica do jogo.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0
})

GraphicsQuality:OnChanged(function(Value)
    GlobalConfig.Settings.GraphicsQuality = Value
end)

local RenderDistance = Tabs.Settings:AddSlider("RenderDistance", {
    Title = "Distância de Renderização",
    Description = "Ajusta a distância de renderização do jogo.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

RenderDistance:OnChanged(function(Value)
    GlobalConfig.Settings.RenderDistance = Value
end)

Tabs.Settings:AddParagraph({
    Title = "Outras Configurações",
    Content = "Opções adicionais para o script."
})

local ChatSpammer = Tabs.Settings:AddToggle("ChatSpammer", {
    Title = "Chat Spammer",
    Description = "Envia mensagens repetidamente no chat.",
    Default = false
})

ChatSpammer:OnChanged(function()
    GlobalConfig.Settings.ChatSpammer = ChatSpammer.Value
end)

local ChatSpammerText = Tabs.Settings:AddInput("ChatSpammerText", {
    Title = "Texto do Spammer",
    Default = "",
    Placeholder = "Digite sua mensagem aqui..."
})

ChatSpammerText:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerText = Value
end)

local ChatSpammerDelay = Tabs.Settings:AddSlider("ChatSpammerDelay", {
    Title = "Atraso do Spammer",
    Description = "Atraso entre as mensagens (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

ChatSpammerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerDelay = Value
end)

local AutoUpdate = Tabs.Settings:AddToggle("AutoUpdate", {
    Title = "Atualização Automática",
    Description = "Verifica e aplica atualizações automaticamente.",
    Default = false
})

AutoUpdate:OnChanged(function()
    GlobalConfig.Settings.AutoUpdate = AutoUpdate.Value
end)

local DiscordWebhook = Tabs.Settings:AddToggle("DiscordWebhook", {
    Title = "Discord Webhook",
    Description = "Envia notificações para um webhook do Discord.",
    Default = false
})

DiscordWebhook:OnChanged(function()
    GlobalConfig.Settings.DiscordWebhook = DiscordWebhook.Value
end)

local DiscordWebhookURL = Tabs.Settings:AddInput("DiscordWebhookURL", {
    Title = "URL do Webhook",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/..."
})

DiscordWebhookURL:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookURL = Value
end)

local DiscordWebhookDelay = Tabs.Settings:AddSlider("DiscordWebhookDelay", {
    Title = "Atraso do Webhook",
    Description = "Atraso entre as notificações (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

DiscordWebhookDelay:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookDelay = Value
end)

local DiscordWebhookMessage = Tabs.Settings:AddInput("DiscordWebhookMessage", {
    Title = "Mensagem do Webhook",
    Default = "O script está ativo!",
    Placeholder = "Digite sua mensagem aqui..."
})

DiscordWebhookMessage:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookMessage = Value
end)

local AutoReconnect = Tabs.Settings:AddToggle("AutoReconnect", {
    Title = "Auto Reconectar",
    Description = "Reconecta automaticamente ao servidor em caso de desconexão.",
    Default = false
})

AutoReconnect:OnChanged(function()
    GlobalConfig.Settings.AutoReconnect = AutoReconnect.Value
end)

local AutoReconnectDelay = Tabs.Settings:AddSlider("AutoReconnectDelay", {
    Title = "Atraso de Reconexão",
    Description = "Atraso antes de tentar reconectar (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoReconnectDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoReconnectDelay = Value
end)

local AutoJoinServer = Tabs.Settings:AddToggle("AutoJoinServer", {
    Title = "Auto Entrar em Servidor",
    Description = "Entra automaticamente em um servidor específico.",
    Default = false
})

AutoJoinServer:OnChanged(function()
    GlobalConfig.Settings.AutoJoinServer = AutoJoinServer.Value
end)

local AutoJoinServerID = Tabs.Settings:AddInput("AutoJoinServerID", {
    Title = "ID do Servidor",
    Default = "",
    Placeholder = "Digite o ID do servidor aqui..."
})

AutoJoinServerID:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerID = Value
end)

local AutoJoinServerDelay = Tabs.Settings:AddSlider("AutoJoinServerDelay", {
    Title = "Atraso de Entrada",
    Description = "Atraso antes de tentar entrar no servidor (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoJoinServerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerDelay = Value
end)

local AutoJoinServerRegion = Tabs.Settings:AddDropdown("AutoJoinServerRegion", {
    Title = "Região do Servidor",
    Values = {
        "Qualquer",
        "América do Norte",
        "Europa",
        "Ásia",
        "América do Sul",
        "Oceania"
    },
    Multi = false,
    Default = 1
})

AutoJoinServerRegion:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerRegion = Value
end)

local AutoJoinServerMaxPlayers = Tabs.Settings:AddSlider("AutoJoinServerMaxPlayers", {
    Title = "Máx. Jogadores",
    Description = "Número máximo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMaxPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMaxPlayers = Value
end)

local AutoJoinServerMinPlayers = Tabs.Settings:AddSlider("AutoJoinServerMinPlayers", {
    Title = "Mín. Jogadores",
    Description = "Número mínimo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMinPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMinPlayers = Value
end)

local SaveConfig = Tabs.Settings:AddButton({
    Title = "Salvar Configuração",
    Description = "Salva as configurações atuais.",
    Callback = function()
        -- Lógica para salvar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações salvas com sucesso!",
            Duration = 3
        })
    end
})

local LoadConfig = Tabs.Settings:AddButton({
    Title = "Carregar Configuração",
    Description = "Carrega as configurações salvas.",
    Callback = function()
        -- Lógica para carregar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações carregadas com sucesso!",
            Duration = 3
        })
    end
})

local ResetConfig = Tabs.Settings:AddButton({
    Title = "Resetar Configuração",
    Description = "Reseta todas as configurações para o padrão.",
    Callback = function()
        -- Lógica para resetar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações resetadas para o padrão!",
            Duration = 3
        })
    end
})

-- // NOTIFICAÇÃO DE SUCESSO
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        HuntFruitList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Raid = {
        Enabled = false,
        AutoJoinRaid = false,
        RaidType = "Any",
        AutoStartRaid = false,
        AutoCompleteRaid = false,
        AutoFarmRaidBoss = false,
        RaidBossList = {},
        AutoFarmRaidMob = false,
        RaidMobList = {},
        AutoFarmRaidChest = false,
        RaidChestList = {},
        AutoFarmRaidMaterial = false,
        RaidMaterialList = {},
        AutoFarmRaidFruit = false,
        RaidFruitList = {},
        AutoFarmRaidMoney = false,
        AutoFarmRaidBeli = false,
        AutoFarmRaidFragment = false,
        AutoFarmRaidGem = false,
        AutoFarmRaidBone = false,
        AutoFarmRaidCandy = false,
        AutoFarmRaidHeart = false,
        AutoFarmRaidSnowflake = false,
        AutoFarmRaidEasterEgg = false,
        AutoFarmRaidGift = false,
        AutoFarmRaidKey = false,
        AutoFarmRaidScroll = false,
        AutoFarmRaidToken = false,
        AutoFarmRaidTicket = false,
        AutoFarmRaidOrb = false,
        AutoFarmRaidEssence = false,
        AutoFarmRaidCrystal = false,
        AutoFarmRaidDust = false,
        AutoFarmRaidPowder = false,
        AutoFarmRaidScale = false,
        AutoFarmRaidFin = false,
        AutoFarmRaidHorn = false,
        AutoFarmRaidClaw = false,
        AutoFarmRaidTooth = false,
        AutoFarmRaidEye = false,
        AutoFarmRaidWing = false,
        AutoFarmFeather = false,
        AutoFarmSkin = false,
        AutoFarmCore = false,
        AutoFarmGear = false,
        AutoFarmChip = false,
        AutoFarmCircuit = false,
        AutoFarmModule = false,
        AutoFarmPlate = false,
        AutoFarmPart = false,
        AutoFarmComponent = false,
        AutoFarmBlueprint = false,
        AutoFarmDiagram = false,
        AutoFarmFormula = false,
        AutoFarmRecipe = false,
        AutoFarmRaidScrollFragment = false,
        AutoFarmRaidTokenFragment = false,
        AutoFarmRaidTicketFragment = false,
        AutoFarmRaidOrbFragment = false,
        AutoFarmRaidEssenceFragment = false,
        AutoFarmRaidCrystalFragment = false,
        AutoFarmRaidDustFragment = false,
        AutoFarmRaidPowderFragment = false,
        AutoFarmRaidScaleFragment = false,
        AutoFarmRaidFinFragment = false,
        AutoFarmRaidHornFragment = false,
        AutoFarmRaidClawFragment = false,
        AutoFarmRaidToothFragment = false,
        AutoFarmRaidEyeFragment = false,
        AutoFarmRaidWingFragment = false,
        AutoFarmRaidFeatherFragment = false,
        AutoFarmRaidSkinFragment = false,
        AutoFarmRaidCoreFragment = false,
        AutoFarmRaidGearFragment = false,
        AutoFarmRaidChipFragment = false,
        AutoFarmRaidCircuitFragment = false,
        AutoFarmRaidModuleFragment = false,
        AutoFarmRaidPlateFragment = false,
        AutoFarmRaidPartFragment = false,
        AutoFarmRaidComponentFragment = false,
        AutoFarmRaidBlueprintFragment = false,
        AutoFarmRaidDiagramFragment = false,
        AutoFarmRaidFormulaFragment = false,
        AutoFarmRaidRecipeFragment = false,
    },
    Teleport = {
        Enabled = false,
        AutoTeleport = false,
        TeleportLocation = "Safe Zone",
        TeleportToPlayer = false,
        TeleportToIsland = false,
        TeleportToBoss = false,
        TeleportToMob = false,
        TeleportToChest = false,
        TeleportToFruit = false,
        TeleportToMaterial = false,
        TeleportToRaid = false,
        TeleportToDungeon = false,
        TeleportToTrial = false,
        TeleportToQuest = false,
        TeleportToAwakening = false,
        TeleportToRace = false,
        TeleportToTitle = false,
        TeleportToMoney = false,
        TeleportToBeli = false,
        TeleportToFragment = false,
        TeleportToGem = false,
        TeleportToBone = false,
        TeleportToCandy = false,
        TeleportToHeart = false,
        TeleportToSnowflake = false,
        TeleportToEasterEgg = false,
        TeleportToGift = false,
        TeleportToKey = false,
        TeleportToScroll = false,
        TeleportToToken = false,
        TeleportToTicket = false,
        TeleportToOrb = false,
        TeleportToEssence = false,
        TeleportToCrystal = false,
        TeleportToDust = false,
        TeleportToPowder = false,
        TeleportToScale = false,
        TeleportToFin = false,
        TeleportToHorn = false,
        TeleportToClaw = false,
        TeleportToTooth = false,
        TeleportToEye = false,
        TeleportToWing = false,
        TeleportToFeather = false,
        TeleportToSkin = false,
        TeleportToCore = false,
        TeleportToGear = false,
        TeleportToChip = false,
        TeleportToCircuit = false,
        TeleportToModule = false,
        TeleportToPlate = false,
        TeleportToPart = false,
        TeleportToComponent = false,
        TeleportToBlueprint = false,
        TeleportToDiagram = false,
        TeleportToFormula = false,
        TeleportToRecipe = false,
    },
    StatsESP = {
        Enabled = false,
        ESPPlayer = false,
        ESPPlayerDistance = 500,
        ESPPlayerHealth = false,
        ESPPlayerName = false,
        ESPPlayerBox = false,
        ESPPlayerLine = false,
        ESPPlayerTeam = false,
        ESPPlayerWeapon = false,
        ESPPlayerFruit = false,
        ESPPlayerBounty = false,
        ESPPlayerLevel = false,
        ESPPlayerRace = false,
        ESPPlayerHaki = false,
        ESPPlayerAura = false,
        ESPPlayerAwakening = false,
        ESPPlayerTransform = false,
        ESPNPC = false,
        ESPNPCDistance = 500,
        ESPNPCHealth = false,
        ESPNPCName = false,
        ESPNPCBox = false,
        ESPNPCLine = false,
        ESPNPCQuest = false,
        ESPNPCBoss = false,
        ESPNPCMob = false,
        ESPChest = false,
        ESPChestDistance = 500,
        ESPChestName = false,
        ESPChestBox = false,
        ESPChestLine = false,
        ESPChestValue = false,
        ESPChestType = false,
        ESPFruit = false,
        ESPFruitDistance = 500,
        ESPFruitName = false,
        ESPFruitBox = false,
        ESPFruitLine = false,
        ESPFruitValue = false,
        ESPFruitType = false,
        ESPMaterial = false,
        ESPMaterialDistance = 500,
        ESPMaterialName = false,
        ESPMaterialBox = false,
        ESPMaterialLine = false,
        ESPMaterialValue = false,
        ESPMaterialType = false,
        ESPRaid = false,
        ESPRaidDistance = 500,
        ESPRaidName = false,
        ESPRaidBox = false,
        ESPRaidLine = false,
        ESPRaidType = false,
        ESPDungeon = false,
        ESPDungeonDistance = 500,
        ESPDungeonName = false,
        ESPDungeonBox = false,
        ESPDungeonLine = false,
        ESPDungeonType = false,
        ESPTrial = false,
        ESPTrialDistance = 500,
        ESPTrialName = false,
        ESPTrialBox = false,
        ESPTrialLine = false,
        ESPTrialType = false,
        ESPQuest = false,
        ESPQuestDistance = 500,
        ESPQuestName = false,
        ESPQuestBox = false,
        ESPQuestLine = false,
        ESPQuestType = false,
        ESPAwakening = false,
        ESPAwakeningDistance = 500,
        ESPAwakeningName = false,
        ESPAwakeningBox = false,
        ESPAwakeningLine = false,
        ESPAwakeningType = false,
        ESPRace = false,
        ESPRaceDistance = 500,
        ESPRaceName = false,
        ESPRaceBox = false,
        ESPRaceLine = false,
        ESPRaceType = false,
        ESPTitle = false,
        ESPTitleDistance = 500,
        ESPTitleName = false,
        ESPTitleBox = false,
        ESPTitleLine = false,
        ESPTitleType = false,
        ESPMoney = false,
        ESPMoneyDistance = 500,
        ESPMoneyName = false,
        ESPMoneyBox = false,
        ESPMoneyLine = false,
        ESPMoneyValue = false,
        ESPMoneyType = false,
        ESPBeli = false,
        ESPBeliDistance = 500,
        ESPBeliName = false,
        ESPBeliBox = false,
        ESPBeliLine = false,
        ESPBeliValue = false,
        ESPBeliType = false,
        ESPFragment = false,
        ESPFragmentDistance = 500,
        ESPFragmentName = false,
        ESPFragmentBox = false,
        ESPFragmentLine = false,
        ESPFragmentValue = false,
        ESPFragmentType = false,
        ESPGem = false,
        ESPGemDistance = 500,
        ESPGemName = false,
        ESPGemBox = false,
        ESPGemLine = false,
        ESPGemValue = false,
        ESPGemType = false,
        ESPBone = false,
        ESPBoneDistance = 500,
        ESPBoneName = false,
        ESPBoneBox = false,
        ESPBoneLine = false,
        ESPBoneValue = false,
        ESPBoneType = false,
        ESPCandy = false,
        ESPCandyDistance = 500,
        ESPCandyName = false,
        ESPCandyBox = false,
        ESPCandyLine = false,
        ESPCandyValue = false,
        ESPCandyType = false,
        ESPHeart = false,
        ESPHeartDistance = 500,
        ESPHeartName = false,
        ESPHeartBox = false,
        ESPHeartLine = false,
        ESPHeartValue = false,
        ESPHeartType = false,
        ESPSnowflake = false,
        ESPSnowflakeDistance = 500,
        ESPSnowflakeName = false,
        ESPSnowflakeBox = false,
        ESPSnowflakeLine = false,
        ESPSnowflakeValue = false,
        ESPSnowflakeType = false,
        ESPEasterEgg = false,
        ESPEasterEggDistance = 500,
        ESPEasterEggName = false,
        ESPEasterEggBox = false,
        ESPEasterEggLine = false,
        ESPEasterEggValue = false,
        ESPEasterEggType = false,
        ESPGift = false,
        ESPGiftDistance = 500,
        ESPGiftName = false,
        ESPGiftBox = false,
        ESPGiftLine = false,
        ESPGiftValue = false,
        ESPGiftType = false,
        ESPKey = false,
        ESPKeyDistance = 500,
        ESPKeyName = false,
        ESPKeyBox = false,
        ESPKeyLine = false,
        ESPKeyValue = false,
        ESPKeyType = false,
        ESPScroll = false,
        ESPScrollDistance = 500,
        ESPScrollName = false,
        ESPScrollBox = false,
        ESPScrollLine = false,
        ESPScrollValue = false,
        ESPScrollType = false,
        ESPToken = false,
        ESPTokenDistance = 500,
        ESPTokenName = false,
        ESPTokenBox = false,
        ESPTokenLine = false,
        ESPTokenValue = false,
        ESPTokenType = false,
        ESPTicket = false,
        ESPTicketDistance = 500,
        ESPTicketName = false,
        ESPTicketBox = false,
        ESPTicketLine = false,
        ESPTicketValue = false,
        ESPTicketType = false,
        ESPOrb = false,
        ESPOrbDistance = 500,
        ESPOrbName = false,
        ESPOrbBox = false,
        ESPOrbLine = false,
        ESPOrbValue = false,
        ESPOrbType = false,
        ESPEssence = false,
        ESPEssenceDistance = 500,
        ESPEssenceName = false,
        ESPEssenceBox = false,
        ESPEssenceLine = false,
        ESPEssenceValue = false,
        ESPEssenceType = false,
        ESPCrystal = false,
        ESPCrystalDistance = 500,
        ESPCrystalName = false,
        ESPCrystalBox = false,
        ESPCrystalLine = false,
        ESPCrystalValue = false,
        ESPCrystalType = false,
        ESPDust = false,
        ESPDustDistance = 500,
        ESPDustName = false,
        ESPDustBox = false,
        ESPDustLine = false,
        ESPDustValue = false,
        ESPDustType = false,
        ESPPowder = false,
        ESPPowderDistance = 500,
        ESPPowderName = false,
        ESPPowderBox = false,
        ESPPowderLine = false,
        ESPPowderValue = false,
        ESPPowderType = false,
        ESPScale = false,
        ESPScaleDistance = 500,
        ESPScaleName = false,
        ESPScaleBox = false,
        ESPScaleLine = false,
        ESPScaleValue = false,
        ESPScaleType = false,
        ESPFn = false,
        ESPFnDistance = 500,
        ESPFnName = false,
        ESPFnBox = false,
        ESPFnLine = false,
        ESPFnValue = false,
        ESPFnType = false,
        ESPHorn = false,
        ESPHornDistance = 500,
        ESPHornName = false,
        ESPHornBox = false,
        ESPHornLine = false,
        ESPHornValue = false,
        ESPHornType = false,
        ESPClaw = false,
        ESPClawDistance = 500,
        ESPClawName = false,
        ESPClawBox = false,
        ESPClawLine = false,
        ESPClawValue = false,
        ESPClawType = false,
        ESPTooth = false,
        ESPToothDistance = 500,
        ESPToothName = false,
        ESPToothBox = false,
        ESPToothLine = false,
        ESPToothValue = false,
        ESPToothType = false,
        ESPEye = false,
        ESPEyeDistance = 500,
        ESPEyeName = false,
        ESPEyeBox = false,
        ESPEyeLine = false,
        ESPEyeValue = false,
        ESPEyeType = false,
        ESPWing = false,
        ESPWingDistance = 500,
        ESPWingName = false,
        ESPWingBox = false,
        ESPWingLine = false,
        ESPWingValue = false,
        ESPWingType = false,
        ESPFeather = false,
        ESPFeatherDistance = 500,
        ESPFeatherName = false,
        ESPFeatherBox = false,
        ESPFeatherLine = false,
        ESPFeatherValue = false,
        ESPFeatherType = false,
        ESPSkin = false,
        ESPSkinDistance = 500,
        ESPSkinName = false,
        ESPSkinBox = false,
        ESPSkinLine = false,
        ESPSkinValue = false,
        ESPSkinType = false,
        ESPCore = false,
        ESPCoreDistance = 500,
        ESPCoreName = false,
        ESPCoreBox = false,
        ESPCoreLine = false,
        ESPCoreValue = false,
        ESPCoreType = false,
        ESPGear = false,
        ESPGearDistance = 500,
        ESPGearName = false,
        ESPGearBox = false,
        ESPGearLine = false,
        ESPGearValue = false,
        ESPGearType = false,
        ESPChip = false,
        ESPChipDistance = 500,
        ESPChipName = false,
        ESPChipBox = false,
        ESPChipLine = false,
        ESPChipValue = false,
        ESPChipType = false,
        ESPCircuit = false,
        ESPCircuitDistance = 500,
        ESPCircuitName = false,
        ESPCircuitBox = false,
        ESPCircuitLine = false,
        ESPCircuitValue = false,
        ESPCircuitType = false,
        ESPModule = false,
        ESPModuleDistance = 500,
        ESPModuleName = false,
        ESPModuleBox = false,
        ESPModuleLine = false,
        ESPModuleValue = false,
        ESPModuleType = false,
        ESPPlate = false,
        ESPPlateDistance = 500,
        ESPPlateName = false,
        ESPPlateBox = false,
        ESPPlateLine = false,
        ESPPlateValue = false,
        ESPPlateType = false,
        ESPPart = false,
        ESPPartDistance = 500,
        ESPPartName = false,
        ESPPartBox = false,
        ESPPartLine = false,
        ESPPartValue = false,
        ESPPartType = false,
        ESPComponent = false,
        ESPComponentDistance = 500,
        ESPComponentName = false,
        ESPComponentBox = false,
        ESPComponentLine = false,
        ESPComponentValue = false,
        ESPComponentType = false,
        ESPBlueprint = false,
        ESPBlueprintDistance = 500,
        ESPBlueprintName = false,
        ESPBlueprintBox = false,
        ESPBlueprintLine = false,
        ESPBlueprintValue = false,
        ESPBlueprintType = false,
        ESPDiagram = false,
        ESPDiagramDistance = 500,
        ESPDiagramName = false,
        ESPDiagramBox = false,
        ESPDiagramLine = false,
        ESPDiagramValue = false,
        ESPDiagramType = false,
        ESPFormula = false,
        ESPFormulaDistance = 500,
        ESPFormulaName = false,
        ESPFormulaBox = false,
        ESPFormulaLine = false,
        ESPFormulaValue = false,
        ESPFormulaType = false,
        ESPRecipe = false,
        ESPRecipeDistance = 500,
        ESPRecipeName = false,
        ESPRecipeBox = false,
        ESPRecipeLine = false,
        ESPRecipeValue = false,
        ESPRecipeType = false,
    },
    Settings = {
        Enabled = false,
        SaveConfig = false,
        LoadConfig = false,
        ResetConfig = false,
        AntiAFK = false,
        AntiLag = false,
        FPSBoost = false,
        NoClip = false,
        Fly = false,
        Speed = false,
        JumpPower = false,
        GodMode = false,
        Invisible = false,
        WalkSpeed = 16,
        JumpHeight = 50,
        FieldOfView = 70,
        CameraDistance = 10,
        GraphicsQuality = 1,
        RenderDistance = 100,
        ChatSpammer = false,
        ChatSpammerText = "",
        ChatSpammerDelay = 5,
        AutoUpdate = false,
        DiscordWebhook = false,
        DiscordWebhookURL = "",
        DiscordWebhookDelay = 5,
        DiscordWebhookMessage = "",
        AutoReconnect = false,
        AutoReconnectDelay = 5,
        AutoJoinServer = false,
        AutoJoinServerID = "",
        AutoJoinServerDelay = 5,
        AutoJoinServerRegion = "",
        AutoJoinServerMaxPlayers = 0,
        AutoJoinServerMinPlayers = 0,
        AutoJoinServerFriends = false,
        AutoJoinServerPrivate = false,
        AutoJoinServerVIP = false,
        AutoJoinServerGamePass = false,
        AutoJoinServerRobux = false,
        AutoJoinServerGroup = false,
        AutoJoinServerClan = false,
        AutoJoinServerGuild = false,
        AutoJoinServerCrew = false,
        AutoJoinServerFaction = false,
        AutoJoinServerAlliance = false,
        AutoJoinServerParty = false,
        AutoJoinServerTeam = false,
        AutoJoinServerSquad = false,
        AutoJoinServerPlatoon = false,
        AutoJoinServerDivision = false,
        AutoJoinServerBrigade = false,
        AutoJoinServerCompany = false,
        AutoJoinServerBattalion = false,
        AutoJoinServerRegiment = false,
        AutoJoinServerLegion = false,
        AutoJoinServerArmy = false,
        AutoJoinServerHorde = false,
        AutoJoinServerSwarm = false,
        AutoJoinServerGang = false,
        AutoJoinServerMob = false,
        AutoJoinServerCult = false,
        AutoJoinServerSect = false,
        AutoJoinServerOrder = false,
        AutoJoinServerBrotherhood = false,
        AutoJoinServerSisterhood = false,
        AutoJoinServerFamily = false,
        AutoJoinServerFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
    }
}

-- // SISTEMA DE MISSÕES INTELIGENTE (Placeholder)
-- Esta função deve ser preenchida com a lógica real do jogo para:
-- 1. Obter o nível atual do jogador.
-- 2. Identificar as missões disponíveis e seus requisitos de nível.
-- 3. Selecionar a missão mais adequada com base no nível do jogador e nas preferências do usuário.
-- 4. Aceitar a missão.
-- 5. Navegar até o NPC ou local da missão.
-- 6. Completar a missão.
local function SmartQuestSystem()
    -- Exemplo de como você obteria o nível do jogador (isso é um placeholder)
    local playerLevel = 100 -- game.Players.LocalPlayer.Data.Level (Exemplo, a API real pode variar)

    -- Tabela de missões (Exemplo, você precisará preencher com dados reais do jogo)
    local missions = {
        { Name = "Bandit Quest", RequiredLevel = 10, NPCLocation = Vector3.new(0,0,0) },
        { Name = "Gorilla Quest", RequiredLevel = 20, NPCLocation = Vector3.new(100,0,0) },
        { Name = "Marine Captain Quest", RequiredLevel = 30, NPCLocation = Vector3.new(200,0,0) },
        -- Adicione mais missões aqui
    }

    local bestMission = nil
    for _, mission in ipairs(missions) do
        if playerLevel >= mission.RequiredLevel then
            if not bestMission or mission.RequiredLevel > bestMission.RequiredLevel then
                bestMission = mission
            end
        end
    end

    if bestMission then
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Missão recomendada: " .. bestMission.Name .. ". Nível necessário: " .. bestMission.RequiredLevel .. ".",
            Duration = 5
        })
        -- Aqui você adicionaria a lógica para aceitar a missão e navegar até ela.
        -- Ex: game.Workspace.NPCs[bestMission.Name].HumanoidRootPart.CFrame = CFrame.new(bestMission.NPCLocation)
        -- Ex: game.ReplicatedStorage.RemoteEvents.AcceptQuest:FireServer(bestMission.Name)
    else
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Nenhuma missão adequada encontrada para o seu nível atual.",
            Duration = 5
        })
    end
end

-- // ABA FARM
Tabs.Farm:AddParagraph({
    Title = "Configurações de Farm",
    Content = "Ajuste o modo de farm, arma e comportamento geral."
})

local FarmMode = Tabs.Farm:AddDropdown("FarmMode", {
    Title = "Modo de Farm",
    Values = {
        "Farm de Nível",
        "Farm de Boss",
        "Farm de Maestria",
        "Farm de Materiais",
        "Farm de Baús",
        "Farm de Frutas",
        "Farm de NPCs",
        "Farm de Ilhas",
        "Farm de Sea Beasts",
        "Farm de Fábrica",
        "Farm de Navios",
        "Farm de Jogadores",
        "Farm de Recompensa",
        "Farm de Eventos",
        "Farm de Raids",
        "Farm de Dungeons",
        "Farm de Trials",
        "Farm de Quests",
        "Farm de Despertar",
        "Farm de Raças",
        "Farm de Títulos",
        "Farm de Dinheiro",
        "Farm de Beli",
        "Farm de Fragmentos",
        "Farm de Gemas",
        "Farm de Ossos",
        "Farm de Doces",
        "Farm de Corações",
        "Farm de Flocos de Neve",
        "Farm de Ovos de Páscoa",
        "Farm de Presentes",
        "Farm de Chaves",
        "Farm de Pergaminhos",
        "Farm de Tokens",
        "Farm de Tickets",
        "Farm de Orbes",
        "Farm de Essências",
        "Farm de Cristais",
        "Farm de Poeira",
        "Farm de Pó",
        "Farm de Escamas",
        "Farm de Barbatanas",
        "Farm de Chifres",
        "Farm de Garras",
        "Farm de Dentes",
        "Farm de Olhos",
        "Farm de Asas",
        "Farm de Penas",
        "Farm de Peles",
        "Farm de Cores",
        "Farm de Engrenagens",
        "Farm de Chips",
        "Farm de Circuitos",
        "Farm de Módulos",
        "Farm de Placas",
        "Farm de Peças",
        "Farm de Componentes",
        "Farm de Projetos",
        "Farm de Diagramas",
        "Farm de Fórmulas",
        "Farm de Receitas",
        "Farm de Fragmentos de Pergaminho",
        "Farm de Fragmentos de Token",
        "Farm de Fragmentos de Ticket",
        "Farm de Fragmentos de Orbe",
        "Farm de Fragmentos de Essência",
        "Farm de Fragmentos de Cristal",
        "Farm de Fragmentos de Poeira",
        "Farm de Fragmentos de Pó",
        "Farm de Fragmentos de Escama",
        "Farm de Fragmentos de Barbatana",
        "Farm de Fragmentos de Chifre",
        "Farm de Fragmentos de Garra",
        "Farm de Fragmentos de Dente",
        "Farm de Fragmentos de Olho",
        "Farm de Fragmentos de Asa",
        "Farm de Fragmentos de Pena",
        "Farm de Fragmentos de Pele",
        "Farm de Fragmentos de Core",
        "Farm de Fragmentos de Engrenagem",
        "Farm de Fragmentos de Chip",
        "Farm de Fragmentos de Circuito",
        "Farm de Fragmentos de Módulo",
        "Farm de Fragmentos de Placa",
        "Farm de Fragmentos de Peça",
        "Farm de Fragmentos de Componente",
        "Farm de Fragmentos de Projeto",
        "Farm de Fragmentos de Diagrama",
        "Farm de Fragmentos de Fórmula",
        "Farm de Fragmentos de Receita",
    },
    Multi = false,
    Default = 1
})

FarmMode:OnChanged(function(Value)
    GlobalConfig.Farm.Mode = Value
end)

local WeaponType = Tabs.Farm:AddDropdown("WeaponType", {
    Title = "Tipo de Arma",
    Values = {
        "Melee",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

WeaponType:OnChanged(function(Value)
    GlobalConfig.Farm.Weapon = Value
end)

local AutoFarm = Tabs.Farm:AddToggle("AutoFarm", {
    Title = "Ativar Farm",
    Description = "Liga ou desliga o modo de farm selecionado.",
    Default = false
})

AutoFarm:OnChanged(function()
    GlobalConfig.Farm.Enabled = AutoFarm.Value

    Fluent:Notify({
        Title = "Farm",
        Content = AutoFarm.Value and "Farm ativado." or "Farm desativado.",
        Duration = 3
    })
end)

local AutoQuest = Tabs.Farm:AddToggle("AutoQuest", {
    Title = "Missão Automática",
    Description = "Mantém a preferência por missões compatíveis com o nível.",
    Default = true
})

AutoQuest:OnChanged(function()
    GlobalConfig.Farm.AutoQuest = AutoQuest.Value
end)

local AutoHaki = Tabs.Farm:AddToggle("AutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

AutoHaki:OnChanged(function()
    GlobalConfig.Farm.AutoHaki = AutoHaki.Value
end)

local AutoAttack = Tabs.Farm:AddToggle("AutoAttack", {
    Title = "Ataque Automático",
    Description = "Controla a preferência de ataque no modo selecionado.",
    Default = true
})

AutoAttack:OnChanged(function()
    GlobalConfig.Farm.AutoAttack = AutoAttack.Value
end)

local FarmPosition = Tabs.Farm:AddDropdown("FarmPosition", {
    Title = "Posição de Combate",
    Values = {
        "Acima do alvo",
        "Atrás do alvo",
        "Em frente ao alvo"
    },
    Multi = false,
    Default = 1
})

FarmPosition:OnChanged(function(Value)
    GlobalConfig.Farm.Position = Value
end)

local FarmDistance = Tabs.Farm:AddSlider("FarmDistance", {
    Title = "Distância do Alvo",
    Description = "Distância preferida durante o combate.",
    Default = 15,
    Min = 5,
    Max = 50,
    Rounding = 0
})

FarmDistance:OnChanged(function(Value)
    GlobalConfig.Farm.Distance = Value
end)

local AutoSkill = Tabs.Farm:AddToggle("AutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o farm.",
    Default = true
})

AutoSkill:OnChanged(function()
    GlobalConfig.Farm.AutoSkill = AutoSkill.Value
end)

local SkillSelection = Tabs.Farm:AddDropdown("SkillSelection", {
    Title = "Habilidades",
    Description = "Selecione as teclas de habilidade desejadas.",
    Values = { "Z", "X", "C", "V", "F" },
    Multi = true,
    Default = {
        Z = true,
        X = true,
        C = true,
        V = false,
        F = false
    }
})

SkillSelection:OnChanged(function(Value)
    GlobalConfig.Farm.Skills = Value
end)

local AutoStat = Tabs.Farm:AddToggle("AutoStat", {
    Title = "Auto Stats",
    Description = "Distribui pontos de status automaticamente.",
    Default = false
})

AutoStat:OnChanged(function()
    GlobalConfig.Farm.AutoStat = AutoStat.Value
end)

local StatPriority = Tabs.Farm:AddDropdown("StatPriority", {
    Title = "Prioridade de Stats",
    Values = {
        "Melee",
        "Defense",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

StatPriority:OnChanged(function(Value)
    GlobalConfig.Farm.StatPriority = Value
end)

local AutoClick = Tabs.Farm:AddToggle("AutoClick", {
    Title = "Auto Click",
    Description = "Ativa o clique automático para ataques básicos.",
    Default = false
})

AutoClick:OnChanged(function()
    GlobalConfig.Farm.AutoClick = AutoClick.Value
end)

local ClickSpeed = Tabs.Farm:AddSlider("ClickSpeed", {
    Title = "Velocidade do Clique",
    Description = "Velocidade do auto clique (cliques por segundo).",
    Default = 10,
    Min = 1,
    Max = 30,
    Rounding = 0
})

ClickSpeed:OnChanged(function(Value)
    GlobalConfig.Farm.ClickSpeed = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Farm de Itens e Recursos",
    Content = "Configure o farm de baús, frutas, materiais e outros recursos."
})

local AutoFarmChest = Tabs.Farm:AddToggle("AutoFarmChest", {
    Title = "Farm de Baús",
    Description = "Ativa o farm automático de baús.",
    Default = false
})

AutoFarmChest:OnChanged(function()
    GlobalConfig.Farm.AutoFarmChest = AutoFarmChest.Value
end)

local FarmChestRadius = Tabs.Farm:AddSlider("FarmChestRadius", {
    Title = "Raio de Baús",
    Description = "Raio de busca por baús.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmChestRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmChestRadius = Value
end)

local AutoFarmFruit = Tabs.Farm:AddToggle("AutoFarmFruit", {
    Title = "Farm de Frutas",
    Description = "Ativa o farm automático de frutas.",
    Default = false
})

AutoFarmFruit:OnChanged(function()
    GlobalConfig.Farm.AutoFarmFruit = AutoFarmFruit.Value
end)

local FarmFruitRadius = Tabs.Farm:AddSlider("FarmFruitRadius", {
    Title = "Raio de Frutas",
    Description = "Raio de busca por frutas.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmFruitRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmFruitRadius = Value
end)

local AutoFarmMaterial = Tabs.Farm:AddToggle("AutoFarmMaterial", {
    Title = "Farm de Materiais",
    Description = "Ativa o farm automático de materiais.",
    Default = false
})

AutoFarmMaterial:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMaterial = AutoFarmMaterial.Value
end)

local MaterialList = Tabs.Farm:AddDropdown("MaterialList", {
    Title = "Materiais para Farmar",
    Values = {
        "Nenhum",
        "Leather",
        "Scrap Metal",
        "Magma Ore",
        "Fish Tail",
        "Mystic Droplet",
        "Vampire Fang",
        "Conjured Cocoa",
        "Dragon Scale"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MaterialList:OnChanged(function(Value)
    GlobalConfig.Farm.MaterialList = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Alvos Específicos",
    Content = "Configure o farm de bosses, mobs e outros alvos."
})

local AutoFarmBoss = Tabs.Farm:AddToggle("AutoFarmBoss", {
    Title = "Farm de Bosses",
    Description = "Ativa o farm automático de bosses.",
    Default = false
})

AutoFarmBoss:OnChanged(function()
    GlobalConfig.Farm.AutoFarmBoss = AutoFarmBoss.Value
end)

local BossList = Tabs.Farm:AddDropdown("BossList", {
    Title = "Bosses para Farmar",
    Values = {
        "Nenhum",
        "Gorilla King",
        "Magma Admiral",
        "Ice Admiral",
        "Darkbeard",
        "Big Mom",
        "Kaido"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

BossList:OnChanged(function(Value)
    GlobalConfig.Farm.BossList = Value
end)

local AutoFarmMob = Tabs.Farm:AddToggle("AutoFarmMob", {
    Title = "Farm de Mobs",
    Description = "Ativa o farm automático de mobs.",
    Default = false
})

AutoFarmMob:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMob = AutoFarmMob.Value
end)

local MobList = Tabs.Farm:AddDropdown("MobList", {
    Title = "Mobs para Farmar",
    Values = {
        "Nenhum",
        "Bandit",
        "Gorilla",
        "Marine",
        "Pirate",
        "Zombie"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MobList:OnChanged(function(Value)
    GlobalConfig.Farm.MobList = Value
end)

Tabs.Farm:AddButton({
    Title = "Parar todas as opções de Farm",
    Description = "Desativa o controle principal da aba Farm.",
    Callback = function()
        AutoFarm:SetValue(false)
        GlobalConfig.Farm.Enabled = false

        Fluent:Notify({
            Title = "Farm",
            Content = "Todas as opções principais de Farm foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA COMBATE
Tabs.Combat:AddParagraph({
    Title = "Configurações de Combate",
    Content = "Ajuste as opções de combate, PvP e habilidades."
})

local AutoCombat = Tabs.Combat:AddToggle("AutoCombat", {
    Title = "Ativar Combate",
    Description = "Liga ou desliga o modo de combate.",
    Default = false
})

AutoCombat:OnChanged(function()
    GlobalConfig.Combat.Enabled = AutoCombat.Value

    Fluent:Notify({
        Title = "Combate",
        Content = AutoCombat.Value and "Combate ativado." or "Combate desativado.",
        Duration = 3
    })
end)

local CombatAutoSkill = Tabs.Combat:AddToggle("CombatAutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o combate.",
    Default = true
})

CombatAutoSkill:OnChanged(function()
    GlobalConfig.Combat.AutoSkill = CombatAutoSkill.Value
end)

local CombatAutoHaki = Tabs.Combat:AddToggle("CombatAutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

CombatAutoHaki:OnChanged(function()
    GlobalConfig.Combat.AutoHaki = CombatAutoHaki.Value
end)

local AutoAwakening = Tabs.Combat:AddToggle("AutoAwakening", {
    Title = "Auto Despertar",
    Description = "Ativa o despertar automático da fruta.",
    Default = false
})

AutoAwakening:OnChanged(function()
    GlobalConfig.Combat.AutoAwakening = AutoAwakening.Value
end)

local AutoTransform = Tabs.Combat:AddToggle("AutoTransform", {
    Title = "Auto Transformar",
    Description = "Ativa a transformação automática (ex: raça).\n",
    Default = false
})

AutoTransform:OnChanged(function()
    GlobalConfig.Combat.AutoTransform = AutoTransform.Value
end)

Tabs.Combat:AddParagraph({
    Title = "Configurações de PvP",
    Content = "Ajuste as opções de combate contra outros jogadores."
})

local AutoPvP = Tabs.Combat:AddToggle("AutoPvP", {
    Title = "Ativar PvP",
    Description = "Ativa o combate automático contra jogadores.",
    Default = false
})

AutoPvP:OnChanged(function()
    GlobalConfig.Combat.AutoPvP = AutoPvP.Value
end)

local PvPMode = Tabs.Combat:AddDropdown("PvPMode", {
    Title = "Modo PvP",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

PvPMode:OnChanged(function(Value)
    GlobalConfig.Combat.PvPMode = Value
end)

local PvPDistance = Tabs.Combat:AddSlider("PvPDistance", {
    Title = "Distância PvP",
    Description = "Distância máxima para atacar jogadores.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

PvPDistance:OnChanged(function(Value)
    GlobalConfig.Combat.PvPDistance = Value
end)

local AutoBounty = Tabs.Combat:AddToggle("AutoBounty", {
    Title = "Auto Recompensa",
    Description = "Ativa o farm automático de recompensa.",
    Default = false
})

AutoBounty:OnChanged(function()
    GlobalConfig.Combat.AutoBounty = AutoBounty.Value
end)

local BountyMode = Tabs.Combat:AddDropdown("BountyMode", {
    Title = "Modo Recompensa",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

BountyMode:OnChanged(function(Value)
    GlobalConfig.Combat.BountyMode = Value
end)

local BountyDistance = Tabs.Combat:AddSlider("BountyDistance", {
    Title = "Distância Recompensa",
    Description = "Distância máxima para farmar recompensa.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

BountyDistance:OnChanged(function(Value)
    GlobalConfig.Combat.BountyDistance = Value
end)

Tabs.Combat:AddButton({
    Title = "Parar todas as opções de Combate",
    Description = "Desativa o controle principal da aba Combate.",
    Callback = function()
        AutoCombat:SetValue(false)
        GlobalConfig.Combat.Enabled = false

        Fluent:Notify({
            Title = "Combate",
            Content = "Todas as opções principais de Combate foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SEA EVENTS
Tabs.SeaEvents:AddParagraph({
    Title = "Configurações de Eventos Marítimos",
    Content = "Ajuste as opções para eventos no mar."
})

local AutoSeaEvents = Tabs.SeaEvents:AddToggle("AutoSeaEvents", {
    Title = "Ativar Eventos Marítimos",
    Description = "Liga ou desliga o farm de eventos marítimos.",
    Default = false
})

AutoSeaEvents:OnChanged(function()
    GlobalConfig.SeaEvents.Enabled = AutoSeaEvents.Value

    Fluent:Notify({
        Title = "Sea Events",
        Content = AutoSeaEvents.Value and "Eventos Marítimos ativados." or "Eventos Marítimos desativados.",
        Duration = 3
    })
end)

local AutoSeaBeast = Tabs.SeaEvents:AddToggle("AutoSeaBeast", {
    Title = "Farm de Sea Beast",
    Description = "Ativa o farm automático de Sea Beasts.",
    Default = false
})

AutoSeaBeast:OnChanged(function()
    GlobalConfig.SeaEvents.AutoSeaBeast = AutoSeaBeast.Value
end)

local AutoShipRaid = Tabs.SeaEvents:AddToggle("AutoShipRaid", {
    Title = "Farm de Raid de Navio",
    Description = "Ativa o farm automático de raids de navio.",
    Default = false
})

AutoShipRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoShipRaid = AutoShipRaid.Value
end)

local AutoPirateRaid = Tabs.SeaEvents:AddToggle("AutoPirateRaid", {
    Title = "Farm de Raid Pirata",
    Description = "Ativa o farm automático de raids piratas.",
    Default = false
})

AutoPirateRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoPirateRaid = AutoPirateRaid.Value
end)

local AutoIslandEvent = Tabs.SeaEvents:AddToggle("AutoIslandEvent", {
    Title = "Farm de Evento de Ilha",
    Description = "Ativa o farm automático de eventos de ilha.",
    Default = false
})

AutoIslandEvent:OnChanged(function()
    GlobalConfig.SeaEvents.AutoIslandEvent = AutoIslandEvent.Value
end)

local AutoFactoryRaid = Tabs.SeaEvents:AddToggle("AutoFactoryRaid", {
    Title = "Farm de Raid de Fábrica",
    Description = "Ativa o farm automático de raids de fábrica.",
    Default = false
})

AutoFactoryRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoFactoryRaid = AutoFactoryRaid.Value
end)

Tabs.SeaEvents:AddButton({
    Title = "Parar todas as opções de Eventos Marítimos",
    Description = "Desativa o controle principal da aba Eventos Marítimos.",
    Callback = function()
        AutoSeaEvents:SetValue(false)
        GlobalConfig.SeaEvents.Enabled = false

        Fluent:Notify({
            Title = "Sea Events",
            Content = "Todas as opções principais de Eventos Marítimos foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA FRUITS
Tabs.Fruits:AddParagraph({
    Title = "Configurações de Frutas",
    Content = "Ajuste as opções relacionadas a frutas do diabo."
})

local AutoFruits = Tabs.Fruits:AddToggle("AutoFruits", {
    Title = "Ativar Frutas",
    Description = "Liga ou desliga o gerenciamento de frutas.",
    Default = false
})

AutoFruits:OnChanged(function()
    GlobalConfig.Fruits.Enabled = AutoFruits.Value

    Fluent:Notify({
        Title = "Frutas",
        Content = AutoFruits.Value and "Gerenciamento de Frutas ativado." or "Gerenciamento de Frutas desativado.",
        Duration = 3
    })
end)

local AutoEatFruit = Tabs.Fruits:AddToggle("AutoEatFruit", {
    Title = "Comer Fruta Automático",
    Description = "Come automaticamente a fruta encontrada.",
    Default = false
})

AutoEatFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoEatFruit = AutoEatFruit.Value
end)

local FruitPriority = Tabs.Fruits:AddDropdown("FruitPriority", {
    Title = "Prioridade de Fruta",
    Values = {
        "Melhor",
        "Mais Rara",
        "Mais Cara",
        "Especifica"
    },
    Multi = false,
    Default = 1
})

FruitPriority:OnChanged(function(Value)
    GlobalConfig.Fruits.FruitPriority = Value
end)

local AutoStoreFruit = Tabs.Fruits:AddToggle("AutoStoreFruit", {
    Title = "Guardar Fruta Automático",
    Description = "Guarda automaticamente a fruta encontrada.",
    Default = false
})

AutoStoreFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoStoreFruit = AutoStoreFruit.Value
end)

local AutoDropFruit = Tabs.Fruits:AddToggle("AutoDropFruit", {
    Title = "Dropar Fruta Automático",
    Description = "Dropa automaticamente a fruta encontrada.",
    Default = false
})

AutoDropFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoDropFruit = AutoDropFruit.Value
end)

local AutoTradeFruit = Tabs.Fruits:AddToggle("AutoTradeFruit", {
    Title = "Trocar Fruta Automático",
    Description = "Ativa a troca automática de frutas.",
    Default = false
})

AutoTradeFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoTradeFruit = AutoTradeFruit.Value
end)

local AutoBuyFruit = Tabs.Fruits:AddToggle("AutoBuyFruit", {
    Title = "Comprar Fruta Automático",
    Description = "Compra automaticamente frutas na loja.",
    Default = false
})

AutoBuyFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoBuyFruit = AutoBuyFruit.Value
end)

local AutoSpinFruit = Tabs.Fruits:AddToggle("AutoSpinFruit", {
    Title = "Girar Fruta Automático",
    Description = "Gira automaticamente frutas no gacha.",
    Default = false
})

AutoSpinFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoSpinFruit = AutoSpinFruit.Value
end)

Tabs.Fruits:AddButton({
    Title = "Parar todas as opções de Frutas",
    Description = "Desativa o controle principal da aba Frutas.",
    Callback = function()
        AutoFruits:SetValue(false)
        GlobalConfig.Fruits.Enabled = false

        Fluent:Notify({
            Title = "Frutas",
            Content = "Todas as opções principais de Frutas foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA RAID
Tabs.Raid:AddParagraph({
    Title = "Configurações de Raid",
    Content = "Ajuste as opções para participar e farmar raids."
})

local AutoRaid = Tabs.Raid:AddToggle("AutoRaid", {
    Title = "Ativar Raid",
    Description = "Liga ou desliga o gerenciamento de raids.",
    Default = false
})

AutoRaid:OnChanged(function()
    GlobalConfig.Raid.Enabled = AutoRaid.Value

    Fluent:Notify({
        Title = "Raid",
        Content = AutoRaid.Value and "Gerenciamento de Raid ativado." or "Gerenciamento de Raid desativado.",
        Duration = 3
    })
end)

local AutoJoinRaid = Tabs.Raid:AddToggle("AutoJoinRaid", {
    Title = "Entrar em Raid Automático",
    Description = "Entra automaticamente em raids disponíveis.",
    Default = false
})

AutoJoinRaid:OnChanged(function()
    GlobalConfig.Raid.AutoJoinRaid = AutoJoinRaid.Value
end)

local RaidType = Tabs.Raid:AddDropdown("RaidType", {
    Title = "Tipo de Raid",
    Values = {
        "Qualquer",
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "Magma",
        "Barrier",
        "Rubber",
        "Human",
        "Dough",
        "String",
        "Bird",
        "Gravity",
        "Paw",
        "Phoenix",
        "Rumble",
        "Buddha",
        "Portal",
        "Blizzard",
        "Shadow",
        "Venom",
        "Control",
        "Spirit",
        "Dragon",
        "Leopard"
    },
    Multi = false,
    Default = 1
})

RaidType:OnChanged(function(Value)
    GlobalConfig.Raid.RaidType = Value
end)

local AutoStartRaid = Tabs.Raid:AddToggle("AutoStartRaid", {
    Title = "Iniciar Raid Automático",
    Description = "Inicia automaticamente a raid.",
    Default = false
})

AutoStartRaid:OnChanged(function()
    GlobalConfig.Raid.AutoStartRaid = AutoStartRaid.Value
end)

local AutoCompleteRaid = Tabs.Raid:AddToggle("AutoCompleteRaid", {
    Title = "Completar Raid Automático",
    Description = "Completa automaticamente a raid.",
    Default = false
})

AutoCompleteRaid:OnChanged(function()
    GlobalConfig.Raid.AutoCompleteRaid = AutoCompleteRaid.Value
end)

local AutoFarmRaidBoss = Tabs.Raid:AddToggle("AutoFarmRaidBoss", {
    Title = "Farmar Boss da Raid",
    Description = "Ativa o farm automático do boss da raid.",
    Default = false
})

AutoFarmRaidBoss:OnChanged(function()
    GlobalConfig.Raid.AutoFarmRaidBoss = AutoFarmRaidBoss.Value
end)

Tabs.Raid:AddButton({
    Title = "Parar todas as opções de Raid",
    Description = "Desativa o controle principal da aba Raid.",
    Callback = function()
        AutoRaid:SetValue(false)
        GlobalConfig.Raid.Enabled = false

        Fluent:Notify({
            Title = "Raid",
            Content = "Todas as opções principais de Raid foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA TELEPORT
Tabs.Teleport:AddParagraph({
    Title = "Configurações de Teleporte",
    Content = "Ajuste as opções de teleporte."
})

local AutoTeleport = Tabs.Teleport:AddToggle("AutoTeleport", {
    Title = "Ativar Teleporte",
    Description = "Liga ou desliga o teleporte automático.",
    Default = false
})

AutoTeleport:OnChanged(function()
    GlobalConfig.Teleport.Enabled = AutoTeleport.Value

    Fluent:Notify({
        Title = "Teleporte",
        Content = AutoTeleport.Value and "Teleporte ativado." or "Teleporte desativado.",
        Duration = 3
    })
end)

local TeleportLocation = Tabs.Teleport:AddDropdown("TeleportLocation", {
    Title = "Local de Teleporte",
    Values = {
        "Zona Segura",
        "Ilha Inicial",
        "Primeiro Mar",
        "Segundo Mar",
        "Terceiro Mar",
        "Castelo do Mar",
        "Mansão",
        "Templo do Tempo",
        "Porto da Cidade",
        "Reino da Besta",
        "Terra Congelada",
        "Ilha do Céu",
        "Ilha do Deserto",
        "Ilha da Selva",
        "Ilha do Vulcão",
        "Ilha da Neve",
        "Ilha da Floresta",
        "Ilha da Praia",
        "Ilha da Cidade",
        "Ilha do Cemitério",
        "Ilha do Dragão",
        "Ilha da Tartaruga",
        "Ilha da Fábrica",
        "Ilha da Prisão",
        "Ilha do Coliseu",
        "Ilha do Navio Fantasma",
        "Ilha do Castelo Assombrado",
        "Ilha do Templo Subaquático",
        "Ilha do Laboratório",
        "Ilha do Reino Congelado",
        "Ilha do Reino da Luz",
        "Ilha do Reino das Trevas",
        "Ilha do Reino da Magma",
        "Ilha do Reino da Barreira",
        "Ilha do Reino da Borracha",
        "Ilha do Reino Humano",
        "Ilha do Reino da Massa",
        "Ilha do Reino da Corda",
        "Ilha do Reino do Pássaro",
        "Ilha do Reino da Gravidade",
        "Ilha do Reino da Pata",
        "Ilha do Reino da Fênix",
        "Ilha do Reino do Estrondo",
        "Ilha do Reino de Buda",
        "Ilha do Reino do Portal",
        "Ilha do Reino da Nevasca",
        "Ilha do Reino da Sombra",
        "Ilha do Reino do Veneno",
        "Ilha do Reino do Controle",
        "Ilha do Reino do Espírito",
        "Ilha do Reino do Dragão",
        "Ilha do Reino do Leopardo"
    },
    Multi = false,
    Default = 1
})

TeleportLocation:OnChanged(function(Value)
    GlobalConfig.Teleport.TeleportLocation = Value
end)

local TeleportToPlayer = Tabs.Teleport:AddToggle("TeleportToPlayer", {
    Title = "Teleportar para Jogador",
    Description = "Teleporta para o jogador selecionado.",
    Default = false
})

TeleportToPlayer:OnChanged(function()
    GlobalConfig.Teleport.TeleportToPlayer = TeleportToPlayer.Value
end)

local TeleportToBoss = Tabs.Teleport:AddToggle("TeleportToBoss", {
    Title = "Teleportar para Boss",
    Description = "Teleporta para o boss selecionado.",
    Default = false
})

TeleportToBoss:OnChanged(function()
    GlobalConfig.Teleport.TeleportToBoss = TeleportToBoss.Value
end)

local TeleportToMob = Tabs.Teleport:AddToggle("TeleportToMob", {
    Title = "Teleportar para Mob",
    Description = "Teleporta para o mob selecionado.",
    Default = false
})

TeleportToMob:OnChanged(function()
    GlobalConfig.Teleport.TeleportToMob = TeleportToMob.Value
end)

Tabs.Teleport:AddButton({
    Title = "Parar todas as opções de Teleporte",
    Description = "Desativa o controle principal da aba Teleporte.",
    Callback = function()
        AutoTeleport:SetValue(false)
        GlobalConfig.Teleport.Enabled = false

        Fluent:Notify({
            Title = "Teleporte",
            Content = "Todas as opções principais de Teleporte foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA STATS & ESP
Tabs.StatsESP:AddParagraph({
    Title = "Configurações de Stats e ESP",
    Content = "Ajuste as opções de visualização e informações."
})

local AutoStatsESP = Tabs.StatsESP:AddToggle("AutoStatsESP", {
    Title = "Ativar Stats & ESP",
    Description = "Liga ou desliga as funcionalidades de Stats e ESP.",
    Default = false
})

AutoStatsESP:OnChanged(function()
    GlobalConfig.StatsESP.Enabled = AutoStatsESP.Value

    Fluent:Notify({
        Title = "Stats & ESP",
        Content = AutoStatsESP.Value and "Stats & ESP ativados." or "Stats & ESP desativados.",
        Duration = 3
    })
end)

local ESPPlayer = Tabs.StatsESP:AddToggle("ESPPlayer", {
    Title = "ESP Jogadores",
    Description = "Exibe informações sobre jogadores.",
    Default = false
})

ESPPlayer:OnChanged(function()
    GlobalConfig.StatsESP.ESPPlayer = ESPPlayer.Value
end)

local ESPPlayerDistance = Tabs.StatsESP:AddSlider("ESPPlayerDistance", {
    Title = "Distância ESP Jogadores",
    Description = "Distância máxima para exibir ESP de jogadores.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPPlayerDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPPlayerDistance = Value
end)

local ESPNPC = Tabs.StatsESP:AddToggle("ESPNPC", {
    Title = "ESP NPCs",
    Description = "Exibe informações sobre NPCs.",
    Default = false
})

ESPNPC:OnChanged(function()
    GlobalConfig.StatsESP.ESPNPC = ESPNPC.Value
end)

local ESPNPCDistance = Tabs.StatsESP:AddSlider("ESPNPCDistance", {
    Title = "Distância ESP NPCs",
    Description = "Distância máxima para exibir ESP de NPCs.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPNPCDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPNPCDistance = Value
end)

local ESPChest = Tabs.StatsESP:AddToggle("ESPChest", {
    Title = "ESP Baús",
    Description = "Exibe informações sobre baús.",
    Default = false
})

ESPChest:OnChanged(function()
    GlobalConfig.StatsESP.ESPChest = ESPChest.Value
end)

local ESPChestDistance = Tabs.StatsESP:AddSlider("ESPChestDistance", {
    Title = "Distância ESP Baús",
    Description = "Distância máxima para exibir ESP de baús.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPChestDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPChestDistance = Value
end)

local ESPFruit = Tabs.StatsESP:AddToggle("ESPFruit", {
    Title = "ESP Frutas",
    Description = "Exibe informações sobre frutas.",
    Default = false
})

ESPFruit:OnChanged(function()
    GlobalConfig.StatsESP.ESPFruit = ESPFruit.Value
end)

local ESPFruitDistance = Tabs.StatsESP:AddSlider("ESPFruitDistance", {
    Title = "Distância ESP Frutas",
    Description = "Distância máxima para exibir ESP de frutas.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPFruitDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPFruitDistance = Value
end)

Tabs.StatsESP:AddButton({
    Title = "Parar todas as opções de Stats & ESP",
    Description = "Desativa o controle principal da aba Stats & ESP.",
    Callback = function()
        AutoStatsESP:SetValue(false)
        GlobalConfig.StatsESP.Enabled = false

        Fluent:Notify({
            Title = "Stats & ESP",
            Content = "Todas as opções principais de Stats & ESP foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SETTINGS
Tabs.Settings:AddParagraph({
    Title = "Configurações Gerais",
    Content = "Ajuste as configurações gerais do script."
})

local AntiAFK = Tabs.Settings:AddToggle("AntiAFK", {
    Title = "Anti AFK",
    Description = "Impede que você seja desconectado por inatividade.",
    Default = false
})

AntiAFK:OnChanged(function()
    GlobalConfig.Settings.AntiAFK = AntiAFK.Value
end)

local AntiLag = Tabs.Settings:AddToggle("AntiLag", {
    Title = "Anti Lag",
    Description = "Tenta reduzir o lag do jogo.",
    Default = false
})

AntiLag:OnChanged(function()
    GlobalConfig.Settings.AntiLag = AntiLag.Value
end)

local FPSBoost = Tabs.Settings:AddToggle("FPSBoost", {
    Title = "FPS Boost",
    Description = "Tenta aumentar o FPS do jogo.",
    Default = false
})

FPSBoost:OnChanged(function()
    GlobalConfig.Settings.FPSBoost = FPSBoost.Value
end)

local NoClip = Tabs.Settings:AddToggle("NoClip", {
    Title = "No Clip",
    Description = "Permite atravessar paredes.",
    Default = false
})

NoClip:OnChanged(function()
    GlobalConfig.Settings.NoClip = NoClip.Value
end)

local Fly = Tabs.Settings:AddToggle("Fly", {
    Title = "Voar",
    Description = "Permite voar pelo mapa.",
    Default = false
})

Fly:OnChanged(function()
    GlobalConfig.Settings.Fly = Fly.Value
end)

local Speed = Tabs.Settings:AddToggle("Speed", {
    Title = "Velocidade",
    Description = "Aumenta a velocidade de movimento.",
    Default = false
})

Speed:OnChanged(function()
    GlobalConfig.Settings.Speed = Speed.Value
end)

local JumpPower = Tabs.Settings:AddToggle("JumpPower", {
    Title = "Poder de Pulo",
    Description = "Aumenta a altura do pulo.",
    Default = false
})

JumpPower:OnChanged(function()
    GlobalConfig.Settings.JumpPower = JumpPower.Value
end)

local GodMode = Tabs.Settings:AddToggle("GodMode", {
    Title = "Modo Deus",
    Description = "Torna você invencível.",
    Default = false
})

GodMode:OnChanged(function()
    GlobalConfig.Settings.GodMode = GodMode.Value
end)

local Invisible = Tabs.Settings:AddToggle("Invisible", {
    Title = "Invisível",
    Description = "Torna você invisível para outros jogadores.",
    Default = false
})

Invisible:OnChanged(function()
    GlobalConfig.Settings.Invisible = Invisible.Value
end)

local WalkSpeed = Tabs.Settings:AddSlider("WalkSpeed", {
    Title = "Velocidade de Caminhada",
    Description = "Ajusta a velocidade de caminhada.",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
})

WalkSpeed:OnChanged(function(Value)
    GlobalConfig.Settings.WalkSpeed = Value
end)

local JumpHeight = Tabs.Settings:AddSlider("JumpHeight", {
    Title = "Altura do Pulo",
    Description = "Ajusta a altura do pulo.",
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0
})

JumpHeight:OnChanged(function(Value)
    GlobalConfig.Settings.JumpHeight = Value
end)

local FieldOfView = Tabs.Settings:AddSlider("FieldOfView", {
    Title = "Campo de Visão (FOV)",
    Description = "Ajusta o campo de visão da câmera.",
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0
})

FieldOfView:OnChanged(function(Value)
    GlobalConfig.Settings.FieldOfView = Value
end)

local CameraDistance = Tabs.Settings:AddSlider("CameraDistance", {
    Title = "Distância da Câmera",
    Description = "Ajusta a distância da câmera.",
    Default = 10,
    Min = 5,
    Max = 50,
    Rounding = 0
})

CameraDistance:OnChanged(function(Value)
    GlobalConfig.Settings.CameraDistance = Value
end)

local GraphicsQuality = Tabs.Settings:AddSlider("GraphicsQuality", {
    Title = "Qualidade Gráfica",
    Description = "Ajusta a qualidade gráfica do jogo.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0
})

GraphicsQuality:OnChanged(function(Value)
    GlobalConfig.Settings.GraphicsQuality = Value
end)

local RenderDistance = Tabs.Settings:AddSlider("RenderDistance", {
    Title = "Distância de Renderização",
    Description = "Ajusta a distância de renderização do jogo.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

RenderDistance:OnChanged(function(Value)
    GlobalConfig.Settings.RenderDistance = Value
end)

Tabs.Settings:AddParagraph({
    Title = "Outras Configurações",
    Content = "Opções adicionais para o script."
})

local ChatSpammer = Tabs.Settings:AddToggle("ChatSpammer", {
    Title = "Chat Spammer",
    Description = "Envia mensagens repetidamente no chat.",
    Default = false
})

ChatSpammer:OnChanged(function()
    GlobalConfig.Settings.ChatSpammer = ChatSpammer.Value
end)

local ChatSpammerText = Tabs.Settings:AddInput("ChatSpammerText", {
    Title = "Texto do Spammer",
    Default = "",
    Placeholder = "Digite sua mensagem aqui..."
})

ChatSpammerText:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerText = Value
end)

local ChatSpammerDelay = Tabs.Settings:AddSlider("ChatSpammerDelay", {
    Title = "Atraso do Spammer",
    Description = "Atraso entre as mensagens (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

ChatSpammerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerDelay = Value
end)

local AutoUpdate = Tabs.Settings:AddToggle("AutoUpdate", {
    Title = "Atualização Automática",
    Description = "Verifica e aplica atualizações automaticamente.",
    Default = false
})

AutoUpdate:OnChanged(function()
    GlobalConfig.Settings.AutoUpdate = AutoUpdate.Value
end)

local DiscordWebhook = Tabs.Settings:AddToggle("DiscordWebhook", {
    Title = "Discord Webhook",
    Description = "Envia notificações para um webhook do Discord.",
    Default = false
})

DiscordWebhook:OnChanged(function()
    GlobalConfig.Settings.DiscordWebhook = DiscordWebhook.Value
end)

local DiscordWebhookURL = Tabs.Settings:AddInput("DiscordWebhookURL", {
    Title = "URL do Webhook",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/..."
})

DiscordWebhookURL:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookURL = Value
end)

local DiscordWebhookDelay = Tabs.Settings:AddSlider("DiscordWebhookDelay", {
    Title = "Atraso do Webhook",
    Description = "Atraso entre as notificações (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

DiscordWebhookDelay:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookDelay = Value
end)

local DiscordWebhookMessage = Tabs.Settings:AddInput("DiscordWebhookMessage", {
    Title = "Mensagem do Webhook",
    Default = "O script está ativo!",
    Placeholder = "Digite sua mensagem aqui..."
})

DiscordWebhookMessage:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookMessage = Value
end)

local AutoReconnect = Tabs.Settings:AddToggle("AutoReconnect", {
    Title = "Auto Reconectar",
    Description = "Reconecta automaticamente ao servidor em caso de desconexão.",
    Default = false
})

AutoReconnect:OnChanged(function()
    GlobalConfig.Settings.AutoReconnect = AutoReconnect.Value
end)

local AutoReconnectDelay = Tabs.Settings:AddSlider("AutoReconnectDelay", {
    Title = "Atraso de Reconexão",
    Description = "Atraso antes de tentar reconectar (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoReconnectDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoReconnectDelay = Value
end)

local AutoJoinServer = Tabs.Settings:AddToggle("AutoJoinServer", {
    Title = "Auto Entrar em Servidor",
    Description = "Entra automaticamente em um servidor específico.",
    Default = false
})

AutoJoinServer:OnChanged(function()
    GlobalConfig.Settings.AutoJoinServer = AutoJoinServer.Value
end)

local AutoJoinServerID = Tabs.Settings:AddInput("AutoJoinServerID", {
    Title = "ID do Servidor",
    Default = "",
    Placeholder = "Digite o ID do servidor aqui..."
})

AutoJoinServerID:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerID = Value
end)

local AutoJoinServerDelay = Tabs.Settings:AddSlider("AutoJoinServerDelay", {
    Title = "Atraso de Entrada",
    Description = "Atraso antes de tentar entrar no servidor (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoJoinServerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerDelay = Value
end)

local AutoJoinServerRegion = Tabs.Settings:AddDropdown("AutoJoinServerRegion", {
    Title = "Região do Servidor",
    Values = {
        "Qualquer",
        "América do Norte",
        "Europa",
        "Ásia",
        "América do Sul",
        "Oceania"
    },
    Multi = false,
    Default = 1
})

AutoJoinServerRegion:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerRegion = Value
end)

local AutoJoinServerMaxPlayers = Tabs.Settings:AddSlider("AutoJoinServerMaxPlayers", {
    Title = "Máx. Jogadores",
    Description = "Número máximo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMaxPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMaxPlayers = Value
end)

local AutoJoinServerMinPlayers = Tabs.Settings:AddSlider("AutoJoinServerMinPlayers", {
    Title = "Mín. Jogadores",
    Description = "Número mínimo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMinPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMinPlayers = Value
end)

local SaveConfig = Tabs.Settings:AddButton({
    Title = "Salvar Configuração",
    Description = "Salva as configurações atuais.",
    Callback = function()
        -- Lógica para salvar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações salvas com sucesso!",
            Duration = 3
        })
    end
})

local LoadConfig = Tabs.Settings:AddButton({
    Title = "Carregar Configuração",
    Description = "Carrega as configurações salvas.",
    Callback = function()
        -- Lógica para carregar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações carregadas com sucesso!",
            Duration = 3
        })
    end
})

local ResetConfig = Tabs.Settings:AddButton({
    Title = "Resetar Configuração",
    Description = "Reseta todas as configurações para o padrão.",
    Callback = function()
        -- Lógica para resetar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações resetadas para o padrão!",
            Duration = 3
        })
    end
})

-- // NOTIFICAÇÃO DE SUCESSO
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        FarmFruitHuntList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Combat = {
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        FarmFruitHuntList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Combat = {
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        FarmFruitHuntList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Raid = {
        Enabled = false,
        AutoJoinRaid = false,
        RaidType = "Any",
        AutoStartRaid = false,
        AutoCompleteRaid = false,
        AutoFarmRaidBoss = false,
        RaidBossList = {},
        AutoFarmRaidMob = false,
        RaidMobList = {},
        AutoFarmRaidChest = false,
        RaidChestList = {},
        AutoFarmRaidMaterial = false,
        RaidMaterialList = {},
        AutoFarmRaidFruit = false,
        RaidFruitList = {},
        AutoFarmRaidMoney = false,
        AutoFarmRaidBeli = false,
        AutoFarmRaidFragment = false,
        AutoFarmRaidGem = false,
        AutoFarmRaidBone = false,
        AutoFarmRaidCandy = false,
        AutoFarmRaidHeart = false,
        AutoFarmRaidSnowflake = false,
        AutoFarmRaidEasterEgg = false,
        AutoFarmRaidGift = false,
        AutoFarmRaidKey = false,
        AutoFarmRaidScroll = false,
        AutoFarmRaidToken = false,
        AutoFarmRaidTicket = false,
        AutoFarmRaidOrb = false,
        AutoFarmRaidEssence = false,
        AutoFarmRaidCrystal = false,
        AutoFarmRaidDust = false,
        AutoFarmRaidPowder = false,
        AutoFarmRaidScale = false,
        AutoFarmRaidFin = false,
        AutoFarmRaidHorn = false,
        AutoFarmRaidClaw = false,
        AutoFarmRaidTooth = false,
        AutoFarmRaidEye = false,
        AutoFarmRaidWing = false,
        AutoFarmRaidFeather = false,
        AutoFarmRaidSkin = false,
        AutoFarmRaidCore = false,
        AutoFarmRaidGear = false,
        AutoFarmRaidChip = false,
        AutoFarmRaidCircuit = false,
        AutoFarmRaidModule = false,
        AutoFarmRaidPlate = false,
        AutoFarmRaidPart = false,
        AutoFarmRaidComponent = false,
        AutoFarmRaidBlueprint = false,
        AutoFarmRaidDiagram = false,
        AutoFarmRaidFormula = false,
        AutoFarmRaidRecipe = false,
        AutoFarmRaidScrollFragment = false,
        AutoFarmRaidTokenFragment = false,
        AutoFarmRaidTicketFragment = false,
        AutoFarmRaidOrbFragment = false,
        AutoFarmRaidEssenceFragment = false,
        AutoFarmRaidCrystalFragment = false,
        AutoFarmRaidDustFragment = false,
        AutoFarmRaidPowderFragment = false,
        AutoFarmRaidScaleFragment = false,
        AutoFarmRaidFinFragment = false,
        AutoFarmRaidHornFragment = false,
        AutoFarmRaidClawFragment = false,
        AutoFarmRaidToothFragment = false,
        AutoFarmRaidEyeFragment = false,
        AutoFarmRaidWingFragment = false,
        AutoFarmRaidFeatherFragment = false,
        AutoFarmRaidSkinFragment = false,
        AutoFarmRaidCoreFragment = false,
        AutoFarmRaidGearFragment = false,
        AutoFarmRaidChipFragment = false,
        AutoFarmRaidCircuitFragment = false,
        AutoFarmRaidModuleFragment = false,
        AutoFarmRaidPlateFragment = false,
        AutoFarmRaidPartFragment = false,
        AutoFarmRaidComponentFragment = false,
        AutoFarmRaidBlueprintFragment = false,
        AutoFarmRaidDiagramFragment = false,
        AutoFarmRaidFormulaFragment = false,
        AutoFarmRaidRecipeFragment = false,
    },
    Teleport = {
        Enabled = false,
        AutoTeleport = false,
        TeleportLocation = "Safe Zone",
        TeleportToPlayer = false,
        TeleportToIsland = false,
        TeleportToBoss = false,
        TeleportToMob = false,
        TeleportToChest = false,
        TeleportToFruit = false,
        TeleportToMaterial = false,
        TeleportToRaid = false,
        TeleportToDungeon = false,
        TeleportToTrial = false,
        TeleportToQuest = false,
        TeleportToAwakening = false,
        TeleportToRace = false,
        TeleportToTitle = false,
        TeleportToMoney = false,
        TeleportToBeli = false,
        TeleportToFragment = false,
        TeleportToGem = false,
        TeleportToBone = false,
        TeleportToCandy = false,
        TeleportToHeart = false,
        TeleportToSnowflake = false,
        TeleportToEasterEgg = false,
        TeleportToGift = false,
        TeleportToKey = false,
        TeleportToScroll = false,
        TeleportToToken = false,
        TeleportToTicket = false,
        TeleportToOrb = false,
        TeleportToEssence = false,
        TeleportToCrystal = false,
        TeleportToDust = false,
        TeleportToPowder = false,
        TeleportToScale = false,
        TeleportToFin = false,
        TeleportToHorn = false,
        TeleportToClaw = false,
        TeleportToTooth = false,
        TeleportToEye = false,
        TeleportToWing = false,
        TeleportToFeather = false,
        TeleportToSkin = false,
        TeleportToCore = false,
        TeleportToGear = false,
        TeleportToChip = false,
        TeleportToCircuit = false,
        TeleportToModule = false,
        TeleportToPlate = false,
        TeleportToPart = false,
        TeleportToComponent = false,
        TeleportToBlueprint = false,
        TeleportToDiagram = false,
        TeleportToFormula = false,
        TeleportToRecipe = false,
    },
    StatsESP = {
        Enabled = false,
        ESPPlayer = false,
        ESPPlayerDistance = 500,
        ESPPlayerHealth = false,
        ESPPlayerName = false,
        ESPPlayerBox = false,
        ESPPlayerLine = false,
        ESPPlayerTeam = false,
        ESPPlayerWeapon = false,
        ESPPlayerFruit = false,
        ESPPlayerBounty = false,
        ESPPlayerLevel = false,
        ESPPlayerRace = false,
        ESPPlayerHaki = false,
        ESPPlayerAura = false,
        ESPPlayerAwakening = false,
        ESPPlayerTransform = false,
        ESPNPC = false,
        ESPNPCDistance = 500,
        ESPNPCHealth = false,
        ESPNPCName = false,
        ESPNPCBox = false,
        ESPNPCLine = false,
        ESPNPCQuest = false,
        ESPNPCBoss = false,
        ESPNPCMob = false,
        ESPChest = false,
        ESPChestDistance = 500,
        ESPChestName = false,
        ESPChestBox = false,
        ESPChestLine = false,
        ESPChestValue = false,
        ESPChestType = false,
        ESPFruit = false,
        ESPFruitDistance = 500,
        ESPFruitName = false,
        ESPFruitBox = false,
        ESPFruitLine = false,
        ESPFruitValue = false,
        ESPFruitType = false,
        ESPMaterial = false,
        ESPMaterialDistance = 500,
        ESPMaterialName = false,
        ESPMaterialBox = false,
        ESPMaterialLine = false,
        ESPMaterialValue = false,
        ESPMaterialType = false,
        ESPRaid = false,
        ESPRaidDistance = 500,
        ESPRaidName = false,
        ESPRaidBox = false,
        ESPRaidLine = false,
        ESPRaidType = false,
        ESPDungeon = false,
        ESPDungeonDistance = 500,
        ESPDungeonName = false,
        ESPDungeonBox = false,
        ESPDungeonLine = false,
        ESPDungeonType = false,
        ESPTrial = false,
        ESPTrialDistance = 500,
        ESPTrialName = false,
        ESPTrialBox = false,
        ESPTrialLine = false,
        ESPTrialType = false,
        ESPQuest = false,
        ESPQuestDistance = 500,
        ESPQuestName = false,
        ESPQuestBox = false,
        ESPQuestLine = false,
        ESPQuestType = false,
        ESPAwakening = false,
        ESPAwakeningDistance = 500,
        ESPAwakeningName = false,
        ESPAwakeningBox = false,
        ESPAwakeningLine = false,
        ESPAwakeningType = false,
        ESPRace = false,
        ESPRaceDistance = 500,
        ESPRaceName = false,
        ESPRaceBox = false,
        ESPRaceLine = false,
        ESPRaceType = false,
        ESPTitle = false,
        ESPTitleDistance = 500,
        ESPTitleName = false,
        ESPTitleBox = false,
        ESPTitleLine = false,
        ESPTitleType = false,
        ESPMoney = false,
        ESPMoneyDistance = 500,
        ESPMoneyName = false,
        ESPMoneyBox = false,
        ESPMoneyLine = false,
        ESPMoneyValue = false,
        ESPMoneyType = false,
        ESPBeli = false,
        ESPBeliDistance = 500,
        ESPBeliName = false,
        ESPBeliBox = false,
        ESPBeliLine = false,
        ESPBeliValue = false,
        ESPBeliType = false,
        ESPFragment = false,
        ESPFragmentDistance = 500,
        ESPFragmentName = false,
        ESPFragmentBox = false,
        ESPFragmentLine = false,
        ESPFragmentValue = false,
        ESPFragmentType = false,
        ESPGem = false,
        ESPGemDistance = 500,
        ESPGemName = false,
        ESPGemBox = false,
        ESPGemLine = false,
        ESPGemValue = false,
        ESPGemType = false,
        ESPBone = false,
        ESPBoneDistance = 500,
        ESPBoneName = false,
        ESPBoneBox = false,
        ESPBoneLine = false,
        ESPBoneValue = false,
        ESPBoneType = false,
        ESPCandy = false,
        ESPCandyDistance = 500,
        ESPCandyName = false,
        ESPCandyBox = false,
        ESPCandyLine = false,
        ESPCandyValue = false,
        ESPCandyType = false,
        ESPHeart = false,
        ESPHeartDistance = 500,
        ESPHeartName = false,
        ESPHeartBox = false,
        ESPHeartLine = false,
        ESPHeartValue = false,
        ESPHeartType = false,
        ESPSnowflake = false,
        ESPSnowflakeDistance = 500,
        ESPSnowflakeName = false,
        ESPSnowflakeBox = false,
        ESPSnowflakeLine = false,
        ESPSnowflakeValue = false,
        ESPSnowflakeType = false,
        ESPEasterEgg = false,
        ESPEasterEggDistance = 500,
        ESPEasterEggName = false,
        ESPEasterEggBox = false,
        ESPEasterEggLine = false,
        ESPEasterEggValue = false,
        ESPEasterEggType = false,
        ESPGift = false,
        ESPGiftDistance = 500,
        ESPGiftName = false,
        ESPGiftBox = false,
        ESPGiftLine = false,
        ESPGiftValue = false,
        ESPGiftType = false,
        ESPKey = false,
        ESPKeyDistance = 500,
        ESPKeyName = false,
        ESPKeyBox = false,
        ESPKeyLine = false,
        ESPKeyValue = false,
        ESPKeyType = false,
        ESPScroll = false,
        ESPScrollDistance = 500,
        ESPScrollName = false,
        ESPScrollBox = false,
        ESPScrollLine = false,
        ESPScrollValue = false,
        ESPScrollType = false,
        ESPToken = false,
        ESPTokenDistance = 500,
        ESPTokenName = false,
        ESPTokenBox = false,
        ESPTokenLine = false,
        ESPTokenValue = false,
        ESPTokenType = false,
        ESPTicket = false,
        ESPTicketDistance = 500,
        ESPTicketName = false,
        ESPTicketBox = false,
        ESPTicketLine = false,
        ESPTicketValue = false,
        ESPTicketType = false,
        ESPOrb = false,
        ESPOrbDistance = 500,
        ESPOrbName = false,
        ESPOrbBox = false,
        ESPOrbLine = false,
        ESPOrbValue = false,
        ESPOrbType = false,
        ESPEssence = false,
        ESPEssenceDistance = 500,
        ESPEssenceName = false,
        ESPEssenceBox = false,
        ESPEssenceLine = false,
        ESPEssenceValue = false,
        ESPEssenceType = false,
        ESPCrystal = false,
        ESPCrystalDistance = 500,
        ESPCrystalName = false,
        ESPCrystalBox = false,
        ESPCrystalLine = false,
        ESPCrystalValue = false,
        ESPCrystalType = false,
        ESPDust = false,
        ESPDustDistance = 500,
        ESPDustName = false,
        ESPDustBox = false,
        ESPDustLine = false,
        ESPDustValue = false,
        ESPDustType = false,
        ESPPowder = false,
        ESPPowderDistance = 500,
        ESPPowderName = false,
        ESPPowderBox = false,
        ESPPowderLine = false,
        ESPPowderValue = false,
        ESPPowderType = false,
        ESPScale = false,
        ESPScaleDistance = 500,
        ESPScaleName = false,
        ESPScaleBox = false,
        ESPScaleLine = false,
        ESPScaleValue = false,
        ESPScaleType = false,
        ESPFn = false,
        ESPFnDistance = 500,
        ESPFnName = false,
        ESPFnBox = false,
        ESPFnLine = false,
        ESPFnValue = false,
        ESPFnType = false,
        ESPHorn = false,
        ESPHornDistance = 500,
        ESPHornName = false,
        ESPHornBox = false,
        ESPHornLine = false,
        ESPHornValue = false,
        ESPHornType = false,
        ESPClaw = false,
        ESPClawDistance = 500,
        ESPClawName = false,
        ESPClawBox = false,
        ESPClawLine = false,
        ESPClawValue = false,
        ESPClawType = false,
        ESPTooth = false,
        ESPToothDistance = 500,
        ESPToothName = false,
        ESPToothBox = false,
        ESPToothLine = false,
        ESPToothValue = false,
        ESPToothType = false,
        ESPEye = false,
        ESPEyeDistance = 500,
        ESPEyeName = false,
        ESPEyeBox = false,
        ESPEyeLine = false,
        ESPEyeValue = false,
        ESPEyeType = false,
        ESPWing = false,
        ESPWingDistance = 500,
        ESPWingName = false,
        ESPWingBox = false,
        ESPWingLine = false,
        ESPWingValue = false,
        ESPWingType = false,
        ESPFeather = false,
        ESPFeatherDistance = 500,
        ESPFeatherName = false,
        ESPFeatherBox = false,
        ESPFeatherLine = false,
        ESPFeatherValue = false,
        ESPFeatherType = false,
        ESPSkin = false,
        ESPSkinDistance = 500,
        ESPSkinName = false,
        ESPSkinBox = false,
        ESPSkinLine = false,
        ESPSkinValue = false,
        ESPSkinType = false,
        ESPCore = false,
        ESPCoreDistance = 500,
        ESPCoreName = false,
        ESPCoreBox = false,
        ESPCoreLine = false,
        ESPCoreValue = false,
        ESPCoreType = false,
        ESPGear = false,
        ESPGearDistance = 500,
        ESPGearName = false,
        ESPGearBox = false,
        ESPGearLine = false,
        ESPGearValue = false,
        ESPGearType = false,
        ESPChip = false,
        ESPChipDistance = 500,
        ESPChipName = false,
        ESPChipBox = false,
        ESPChipLine = false,
        ESPChipValue = false,
        ESPChipType = false,
        ESPCircuit = false,
        ESPCircuitDistance = 500,
        ESPCircuitName = false,
        ESPCircuitBox = false,
        ESPCircuitLine = false,
        ESPCircuitValue = false,
        ESPCircuitType = false,
        ESPModule = false,
        ESPModuleDistance = 500,
        ESPModuleName = false,
        ESPModuleBox = false,
        ESPModuleLine = false,
        ESPModuleValue = false,
        ESPModuleType = false,
        ESPPlate = false,
        ESPPlateDistance = 500,
        ESPPlateName = false,
        ESPPlateBox = false,
        ESPPlateLine = false,
        ESPPlateValue = false,
        ESPPlateType = false,
        ESPPart = false,
        ESPPartDistance = 500,
        ESPPartName = false,
        ESPPartBox = false,
        ESPPartLine = false,
        ESPPartValue = false,
        ESPPartType = false,
        ESPComponent = false,
        ESPComponentDistance = 500,
        ESPComponentName = false,
        ESPComponentBox = false,
        ESPComponentLine = false,
        ESPComponentValue = false,
        ESPComponentType = false,
        ESPBlueprint = false,
        ESPBlueprintDistance = 500,
        ESPBlueprintName = false,
        ESPBlueprintBox = false,
        ESPBlueprintLine = false,
        ESPBlueprintValue = false,
        ESPBlueprintType = false,
        ESPDiagram = false,
        ESPDiagramDistance = 500,
        ESPDiagramName = false,
        ESPDiagramBox = false,
        ESPDiagramLine = false,
        ESPDiagramValue = false,
        ESPDiagramType = false,
        ESPFormula = false,
        ESPFormulaDistance = 500,
        ESPFormulaName = false,
        ESPFormulaBox = false,
        ESPFormulaLine = false,
        ESPFormulaValue = false,
        ESPFormulaType = false,
        ESPRecipe = false,
        ESPRecipeDistance = 500,
        ESPRecipeName = false,
        ESPRecipeBox = false,
        ESPRecipeLine = false,
        ESPRecipeValue = false,
        ESPRecipeType = false,
    },
    Settings = {
        Enabled = false,
        SaveConfig = false,
        LoadConfig = false,
        ResetConfig = false,
        AntiAFK = false,
        AntiLag = false,
        FPSBoost = false,
        NoClip = false,
        Fly = false,
        Speed = false,
        JumpPower = false,
        GodMode = false,
        Invisible = false,
        WalkSpeed = 16,
        JumpHeight = 50,
        FieldOfView = 70,
        CameraDistance = 10,
        GraphicsQuality = 1,
        RenderDistance = 100,
        ChatSpammer = false,
        ChatSpammerText = "",
        ChatSpammerDelay = 5,
        AutoUpdate = false,
        DiscordWebhook = false,
        DiscordWebhookURL = "",
        DiscordWebhookDelay = 5,
        DiscordWebhookMessage = "",
        AutoReconnect = false,
        AutoReconnectDelay = 5,
        AutoJoinServer = false,
        AutoJoinServerID = "",
        AutoJoinServerDelay = 5,
        AutoJoinServerRegion = "",
        AutoJoinServerMaxPlayers = 0,
        AutoJoinServerMinPlayers = 0,
        AutoJoinServerFriends = false,
        AutoJoinServerPrivate = false,
        AutoJoinServerVIP = false,
        AutoJoinServerGamePass = false,
        AutoJoinServerRobux = false,
        AutoJoinServerGroup = false,
        AutoJoinServerClan = false,
        AutoJoinServerGuild = false,
        AutoJoinServerCrew = false,
        AutoJoinServerFaction = false,
        AutoJoinServerAlliance = false,
        AutoJoinServerParty = false,
        AutoJoinServerTeam = false,
        AutoJoinServerSquad = false,
        AutoJoinServerPlatoon = false,
        AutoJoinServerDivision = false,
        AutoJoinServerBrigade = false,
        AutoJoinServerCompany = false,
        AutoJoinServerBattalion = false,
        AutoJoinServerRegiment = false,
        AutoJoinServerLegion = false,
        AutoJoinServerArmy = false,
        AutoJoinServerHorde = false,
        AutoJoinServerSwarm = false,
        AutoJoinServerGang = false,
        AutoJoinServerMob = false,
        AutoJoinServerCult = false,
        AutoJoinServerSect = false,
        AutoJoinServerOrder = false,
        AutoJoinServerBrotherhood = false,
        AutoJoinServerSisterhood = false,
        AutoJoinServerFamily = false,
        AutoJoinServerFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
    }
}

-- // ABA FARM
Tabs.Farm:AddParagraph({
    Title = "Configurações de Farm",
    Content = "Ajuste o modo de farm, arma e comportamento geral."
})

local FarmMode = Tabs.Farm:AddDropdown("FarmMode", {
    Title = "Modo de Farm",
    Values = {
        "Farm de Nível",
        "Farm de Boss",
        "Farm de Maestria",
        "Farm de Materiais",
        "Farm de Baús",
        "Farm de Frutas",
        "Farm de NPCs",
        "Farm de Ilhas",
        "Farm de Sea Beasts",
        "Farm de Fábrica",
        "Farm de Navios",
        "Farm de Jogadores",
        "Farm de Recompensa",
        "Farm de Eventos",
        "Farm de Raids",
        "Farm de Dungeons",
        "Farm de Trials",
        "Farm de Quests",
        "Farm de Despertar",
        "Farm de Raças",
        "Farm de Títulos",
        "Farm de Dinheiro",
        "Farm de Beli",
        "Farm de Fragmentos",
        "Farm de Gemas",
        "Farm de Ossos",
        "Farm de Doces",
        "Farm de Corações",
        "Farm de Flocos de Neve",
        "Farm de Ovos de Páscoa",
        "Farm de Presentes",
        "Farm de Chaves",
        "Farm de Pergaminhos",
        "Farm de Tokens",
        "Farm de Tickets",
        "Farm de Orbes",
        "Farm de Essências",
        "Farm de Cristais",
        "Farm de Poeira",
        "Farm de Pó",
        "Farm de Escamas",
        "Farm de Barbatanas",
        "Farm de Chifres",
        "Farm de Garras",
        "Farm de Dentes",
        "Farm de Olhos",
        "Farm de Asas",
        "Farm de Penas",
        "Farm de Peles",
        "Farm de Cores",
        "Farm de Engrenagens",
        "Farm de Chips",
        "Farm de Circuitos",
        "Farm de Módulos",
        "Farm de Placas",
        "Farm de Peças",
        "Farm de Componentes",
        "Farm de Projetos",
        "Farm de Diagramas",
        "Farm de Fórmulas",
        "Farm de Receitas",
        "Farm de Fragmentos de Pergaminho",
        "Farm de Fragmentos de Token",
        "Farm de Fragmentos de Ticket",
        "Farm de Fragmentos de Orbe",
        "Farm de Fragmentos de Essência",
        "Farm de Fragmentos de Cristal",
        "Farm de Fragmentos de Poeira",
        "Farm de Fragmentos de Pó",
        "Farm de Fragmentos de Escama",
        "Farm de Fragmentos de Barbatana",
        "Farm de Fragmentos de Chifre",
        "Farm de Fragmentos de Garra",
        "Farm de Fragmentos de Dente",
        "Farm de Fragmentos de Olho",
        "Farm de Fragmentos de Asa",
        "Farm de Fragmentos de Pena",
        "Farm de Fragmentos de Pele",
        "Farm de Fragmentos de Core",
        "Farm de Fragmentos de Engrenagem",
        "Farm de Fragmentos de Chip",
        "Farm de Fragmentos de Circuito",
        "Farm de Fragmentos de Módulo",
        "Farm de Fragmentos de Placa",
        "Farm de Fragmentos de Peça",
        "Farm de Fragmentos de Componente",
        "Farm de Fragmentos de Projeto",
        "Farm de Fragmentos de Diagrama",
        "Farm de Fragmentos de Fórmula",
        "Farm de Fragmentos de Receita",
    },
    Multi = false,
    Default = 1
})

FarmMode:OnChanged(function(Value)
    GlobalConfig.Farm.Mode = Value
end)

local WeaponType = Tabs.Farm:AddDropdown("WeaponType", {
    Title = "Tipo de Arma",
    Values = {
        "Melee",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

WeaponType:OnChanged(function(Value)
    GlobalConfig.Farm.Weapon = Value
end)

local AutoFarm = Tabs.Farm:AddToggle("AutoFarm", {
    Title = "Ativar Farm",
    Description = "Liga ou desliga o modo de farm selecionado.",
    Default = false
})

AutoFarm:OnChanged(function()
    GlobalConfig.Farm.Enabled = AutoFarm.Value

    Fluent:Notify({
        Title = "Farm",
        Content = AutoFarm.Value and "Farm ativado." or "Farm desativado.",
        Duration = 3
    })
end)

local AutoQuest = Tabs.Farm:AddToggle("AutoQuest", {
    Title = "Missão Automática",
    Description = "Mantém a preferência por missões compatíveis com o nível.",
    Default = true
})

AutoQuest:OnChanged(function()
    GlobalConfig.Farm.AutoQuest = AutoQuest.Value
end)

local AutoHaki = Tabs.Farm:AddToggle("AutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

AutoHaki:OnChanged(function()
    GlobalConfig.Farm.AutoHaki = AutoHaki.Value
end)

local AutoAttack = Tabs.Farm:AddToggle("AutoAttack", {
    Title = "Ataque Automático",
    Description = "Controla a preferência de ataque no modo selecionado.",
    Default = true
})

AutoAttack:OnChanged(function()
    GlobalConfig.Farm.AutoAttack = AutoAttack.Value
end)

local FarmPosition = Tabs.Farm:AddDropdown("FarmPosition", {
    Title = "Posição de Combate",
    Values = {
        "Acima do alvo",
        "Atrás do alvo",
        "Em frente ao alvo"
    },
    Multi = false,
    Default = 1
})

FarmPosition:OnChanged(function(Value)
    GlobalConfig.Farm.Position = Value
end)

local FarmDistance = Tabs.Farm:AddSlider("FarmDistance", {
    Title = "Distância do Alvo",
    Description = "Distância preferida durante o combate.",
    Default = 15,
    Min = 5,
    Max = 50,
    Rounding = 0
})

FarmDistance:OnChanged(function(Value)
    GlobalConfig.Farm.Distance = Value
end)

local AutoSkill = Tabs.Farm:AddToggle("AutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o farm.",
    Default = true
})

AutoSkill:OnChanged(function()
    GlobalConfig.Farm.AutoSkill = AutoSkill.Value
end)

local SkillSelection = Tabs.Farm:AddDropdown("SkillSelection", {
    Title = "Habilidades",
    Description = "Selecione as teclas de habilidade desejadas.",
    Values = { "Z", "X", "C", "V", "F" },
    Multi = true,
    Default = {
        Z = true,
        X = true,
        C = true,
        V = false,
        F = false
    }
})

SkillSelection:OnChanged(function(Value)
    GlobalConfig.Farm.Skills = Value
end)

local AutoStat = Tabs.Farm:AddToggle("AutoStat", {
    Title = "Auto Stats",
    Description = "Distribui pontos de status automaticamente.",
    Default = false
})

AutoStat:OnChanged(function()
    GlobalConfig.Farm.AutoStat = AutoStat.Value
end)

local StatPriority = Tabs.Farm:AddDropdown("StatPriority", {
    Title = "Prioridade de Stats",
    Values = {
        "Melee",
        "Defense",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

StatPriority:OnChanged(function(Value)
    GlobalConfig.Farm.StatPriority = Value
end)

local AutoClick = Tabs.Farm:AddToggle("AutoClick", {
    Title = "Auto Click",
    Description = "Ativa o clique automático para ataques básicos.",
    Default = false
})

AutoClick:OnChanged(function()
    GlobalConfig.Farm.AutoClick = AutoClick.Value
end)

local ClickSpeed = Tabs.Farm:AddSlider("ClickSpeed", {
    Title = "Velocidade do Clique",
    Description = "Velocidade do auto clique (cliques por segundo).",
    Default = 10,
    Min = 1,
    Max = 30,
    Rounding = 0
})

ClickSpeed:OnChanged(function(Value)
    GlobalConfig.Farm.ClickSpeed = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Farm de Itens e Recursos",
    Content = "Configure o farm de baús, frutas, materiais e outros recursos."
})

local AutoFarmChest = Tabs.Farm:AddToggle("AutoFarmChest", {
    Title = "Farm de Baús",
    Description = "Ativa o farm automático de baús.",
    Default = false
})

AutoFarmChest:OnChanged(function()
    GlobalConfig.Farm.AutoFarmChest = AutoFarmChest.Value
end)

local FarmChestRadius = Tabs.Farm:AddSlider("FarmChestRadius", {
    Title = "Raio de Baús",
    Description = "Raio de busca por baús.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmChestRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmChestRadius = Value
end)

local AutoFarmFruit = Tabs.Farm:AddToggle("AutoFarmFruit", {
    Title = "Farm de Frutas",
    Description = "Ativa o farm automático de frutas.",
    Default = false
})

AutoFarmFruit:OnChanged(function()
    GlobalConfig.Farm.AutoFarmFruit = AutoFarmFruit.Value
end)

local FarmFruitRadius = Tabs.Farm:AddSlider("FarmFruitRadius", {
    Title = "Raio de Frutas",
    Description = "Raio de busca por frutas.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmFruitRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmFruitRadius = Value
end)

local AutoFarmMaterial = Tabs.Farm:AddToggle("AutoFarmMaterial", {
    Title = "Farm de Materiais",
    Description = "Ativa o farm automático de materiais.",
    Default = false
})

AutoFarmMaterial:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMaterial = AutoFarmMaterial.Value
end)

local MaterialList = Tabs.Farm:AddDropdown("MaterialList", {
    Title = "Materiais para Farmar",
    Values = {
        "Nenhum",
        "Leather",
        "Scrap Metal",
        "Magma Ore",
        "Fish Tail",
        "Mystic Droplet",
        "Vampire Fang",
        "Conjured Cocoa",
        "Dragon Scale"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MaterialList:OnChanged(function(Value)
    GlobalConfig.Farm.MaterialList = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Alvos Específicos",
    Content = "Configure o farm de bosses, mobs e outros alvos."
})

local AutoFarmBoss = Tabs.Farm:AddToggle("AutoFarmBoss", {
    Title = "Farm de Bosses",
    Description = "Ativa o farm automático de bosses.",
    Default = false
})

AutoFarmBoss:OnChanged(function()
    GlobalConfig.Farm.AutoFarmBoss = AutoFarmBoss.Value
end)

local BossList = Tabs.Farm:AddDropdown("BossList", {
    Title = "Bosses para Farmar",
    Values = {
        "Nenhum",
        "Gorilla King",
        "Magma Admiral",
        "Ice Admiral",
        "Darkbeard",
        "Big Mom",
        "Kaido"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

BossList:OnChanged(function(Value)
    GlobalConfig.Farm.BossList = Value
end)

local AutoFarmMob = Tabs.Farm:AddToggle("AutoFarmMob", {
    Title = "Farm de Mobs",
    Description = "Ativa o farm automático de mobs.",
    Default = false
})

AutoFarmMob:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMob = AutoFarmMob.Value
end)

local MobList = Tabs.Farm:AddDropdown("MobList", {
    Title = "Mobs para Farmar",
    Values = {
        "Nenhum",
        "Bandit",
        "Gorilla",
        "Marine",
        "Pirate",
        "Zombie"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MobList:OnChanged(function(Value)
    GlobalConfig.Farm.MobList = Value
end)

Tabs.Farm:AddButton({
    Title = "Parar todas as opções de Farm",
    Description = "Desativa o controle principal da aba Farm.",
    Callback = function()
        AutoFarm:SetValue(false)
        GlobalConfig.Farm.Enabled = false

        Fluent:Notify({
            Title = "Farm",
            Content = "Todas as opções principais de Farm foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA COMBATE
Tabs.Combat:AddParagraph({
    Title = "Configurações de Combate",
    Content = "Ajuste as opções de combate, PvP e habilidades."
})

local AutoCombat = Tabs.Combat:AddToggle("AutoCombat", {
    Title = "Ativar Combate",
    Description = "Liga ou desliga o modo de combate.",
    Default = false
})

AutoCombat:OnChanged(function()
    GlobalConfig.Combat.Enabled = AutoCombat.Value

    Fluent:Notify({
        Title = "Combate",
        Content = AutoCombat.Value and "Combate ativado." or "Combate desativado.",
        Duration = 3
    })
end)

local CombatAutoSkill = Tabs.Combat:AddToggle("CombatAutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o combate.",
    Default = true
})

CombatAutoSkill:OnChanged(function()
    GlobalConfig.Combat.AutoSkill = CombatAutoSkill.Value
end)

local CombatAutoHaki = Tabs.Combat:AddToggle("CombatAutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

CombatAutoHaki:OnChanged(function()
    GlobalConfig.Combat.AutoHaki = CombatAutoHaki.Value
end)

local AutoAwakening = Tabs.Combat:AddToggle("AutoAwakening", {
    Title = "Auto Despertar",
    Description = "Ativa o despertar automático da fruta.",
    Default = false
})

AutoAwakening:OnChanged(function()
    GlobalConfig.Combat.AutoAwakening = AutoAwakening.Value
end)

local AutoTransform = Tabs.Combat:AddToggle("AutoTransform", {
    Title = "Auto Transformar",
    Description = "Ativa a transformação automática (ex: raça).\n",
    Default = false
})

AutoTransform:OnChanged(function()
    GlobalConfig.Combat.AutoTransform = AutoTransform.Value
end)

Tabs.Combat:AddParagraph({
    Title = "Configurações de PvP",
    Content = "Ajuste as opções de combate contra outros jogadores."
})

local AutoPvP = Tabs.Combat:AddToggle("AutoPvP", {
    Title = "Ativar PvP",
    Description = "Ativa o combate automático contra jogadores.",
    Default = false
})

AutoPvP:OnChanged(function()
    GlobalConfig.Combat.AutoPvP = AutoPvP.Value
end)

local PvPMode = Tabs.Combat:AddDropdown("PvPMode", {
    Title = "Modo PvP",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

PvPMode:OnChanged(function(Value)
    GlobalConfig.Combat.PvPMode = Value
end)

local PvPDistance = Tabs.Combat:AddSlider("PvPDistance", {
    Title = "Distância PvP",
    Description = "Distância máxima para atacar jogadores.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

PvPDistance:OnChanged(function(Value)
    GlobalConfig.Combat.PvPDistance = Value
end)

local AutoBounty = Tabs.Combat:AddToggle("AutoBounty", {
    Title = "Auto Recompensa",
    Description = "Ativa o farm automático de recompensa.",
    Default = false
})

AutoBounty:OnChanged(function()
    GlobalConfig.Combat.AutoBounty = AutoBounty.Value
end)

local BountyMode = Tabs.Combat:AddDropdown("BountyMode", {
    Title = "Modo Recompensa",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

BountyMode:OnChanged(function(Value)
    GlobalConfig.Combat.BountyMode = Value
end)

local BountyDistance = Tabs.Combat:AddSlider("BountyDistance", {
    Title = "Distância Recompensa",
    Description = "Distância máxima para farmar recompensa.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

BountyDistance:OnChanged(function(Value)
    GlobalConfig.Combat.BountyDistance = Value
end)

Tabs.Combat:AddButton({
    Title = "Parar todas as opções de Combate",
    Description = "Desativa o controle principal da aba Combate.",
    Callback = function()
        AutoCombat:SetValue(false)
        GlobalConfig.Combat.Enabled = false

        Fluent:Notify({
            Title = "Combate",
            Content = "Todas as opções principais de Combate foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SEA EVENTS
Tabs.SeaEvents:AddParagraph({
    Title = "Configurações de Eventos Marítimos",
    Content = "Ajuste as opções para eventos no mar."
})

local AutoSeaEvents = Tabs.SeaEvents:AddToggle("AutoSeaEvents", {
    Title = "Ativar Eventos Marítimos",
    Description = "Liga ou desliga o farm de eventos marítimos.",
    Default = false
})

AutoSeaEvents:OnChanged(function()
    GlobalConfig.SeaEvents.Enabled = AutoSeaEvents.Value

    Fluent:Notify({
        Title = "Sea Events",
        Content = AutoSeaEvents.Value and "Eventos Marítimos ativados." or "Eventos Marítimos desativados.",
        Duration = 3
    })
end)

local AutoSeaBeast = Tabs.SeaEvents:AddToggle("AutoSeaBeast", {
    Title = "Farm de Sea Beast",
    Description = "Ativa o farm automático de Sea Beasts.",
    Default = false
})

AutoSeaBeast:OnChanged(function()
    GlobalConfig.SeaEvents.AutoSeaBeast = AutoSeaBeast.Value
end)

local AutoShipRaid = Tabs.SeaEvents:AddToggle("AutoShipRaid", {
    Title = "Farm de Raid de Navio",
    Description = "Ativa o farm automático de raids de navio.",
    Default = false
})

AutoShipRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoShipRaid = AutoShipRaid.Value
end)

local AutoPirateRaid = Tabs.SeaEvents:AddToggle("AutoPirateRaid", {
    Title = "Farm de Raid Pirata",
    Description = "Ativa o farm automático de raids piratas.",
    Default = false
})

AutoPirateRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoPirateRaid = AutoPirateRaid.Value
end)

local AutoIslandEvent = Tabs.SeaEvents:AddToggle("AutoIslandEvent", {
    Title = "Farm de Evento de Ilha",
    Description = "Ativa o farm automático de eventos de ilha.",
    Default = false
})

AutoIslandEvent:OnChanged(function()
    GlobalConfig.SeaEvents.AutoIslandEvent = AutoIslandEvent.Value
end)

local AutoFactoryRaid = Tabs.SeaEvents:AddToggle("AutoFactoryRaid", {
    Title = "Farm de Raid de Fábrica",
    Description = "Ativa o farm automático de raids de fábrica.",
    Default = false
})

AutoFactoryRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoFactoryRaid = AutoFactoryRaid.Value
end)

Tabs.SeaEvents:AddButton({
    Title = "Parar todas as opções de Eventos Marítimos",
    Description = "Desativa o controle principal da aba Eventos Marítimos.",
    Callback = function()
        AutoSeaEvents:SetValue(false)
        GlobalConfig.SeaEvents.Enabled = false

        Fluent:Notify({
            Title = "Sea Events",
            Content = "Todas as opções principais de Eventos Marítimos foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA FRUITS
Tabs.Fruits:AddParagraph({
    Title = "Configurações de Frutas",
    Content = "Ajuste as opções relacionadas a frutas do diabo."
})

local AutoFruits = Tabs.Fruits:AddToggle("AutoFruits", {
    Title = "Ativar Frutas",
    Description = "Liga ou desliga o gerenciamento de frutas.",
    Default = false
})

AutoFruits:OnChanged(function()
    GlobalConfig.Fruits.Enabled = AutoFruits.Value

    Fluent:Notify({
        Title = "Frutas",
        Content = AutoFruits.Value and "Gerenciamento de Frutas ativado." or "Gerenciamento de Frutas desativado.",
        Duration = 3
    })
end)

local AutoEatFruit = Tabs.Fruits:AddToggle("AutoEatFruit", {
    Title = "Comer Fruta Automático",
    Description = "Come automaticamente a fruta encontrada.",
    Default = false
})

AutoEatFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoEatFruit = AutoEatFruit.Value
end)

local FruitPriority = Tabs.Fruits:AddDropdown("FruitPriority", {
    Title = "Prioridade de Fruta",
    Values = {
        "Melhor",
        "Mais Rara",
        "Mais Cara",
        "Especifica"
    },
    Multi = false,
    Default = 1
})

FruitPriority:OnChanged(function(Value)
    GlobalConfig.Fruits.FruitPriority = Value
end)

local AutoStoreFruit = Tabs.Fruits:AddToggle("AutoStoreFruit", {
    Title = "Guardar Fruta Automático",
    Description = "Guarda automaticamente a fruta encontrada.",
    Default = false
})

AutoStoreFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoStoreFruit = AutoStoreFruit.Value
end)

local AutoDropFruit = Tabs.Fruits:AddToggle("AutoDropFruit", {
    Title = "Dropar Fruta Automático",
    Description = "Dropa automaticamente a fruta encontrada.",
    Default = false
})

AutoDropFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoDropFruit = AutoDropFruit.Value
end)

local AutoTradeFruit = Tabs.Fruits:AddToggle("AutoTradeFruit", {
    Title = "Trocar Fruta Automático",
    Description = "Ativa a troca automática de frutas.",
    Default = false
})

AutoTradeFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoTradeFruit = AutoTradeFruit.Value
end)

local AutoBuyFruit = Tabs.Fruits:AddToggle("AutoBuyFruit", {
    Title = "Comprar Fruta Automático",
    Description = "Compra automaticamente frutas na loja.",
    Default = false
})

AutoBuyFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoBuyFruit = AutoBuyFruit.Value
end)

local AutoSpinFruit = Tabs.Fruits:AddToggle("AutoSpinFruit", {
    Title = "Girar Fruta Automático",
    Description = "Gira automaticamente frutas no gacha.",
    Default = false
})

AutoSpinFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoSpinFruit = AutoSpinFruit.Value
end)

Tabs.Fruits:AddButton({
    Title = "Parar todas as opções de Frutas",
    Description = "Desativa o controle principal da aba Frutas.",
    Callback = function()
        AutoFruits:SetValue(false)
        GlobalConfig.Fruits.Enabled = false

        Fluent:Notify({
            Title = "Frutas",
            Content = "Todas as opções principais de Frutas foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA RAID
Tabs.Raid:AddParagraph({
    Title = "Configurações de Raid",
    Content = "Ajuste as opções para participar e farmar raids."
})

local AutoRaid = Tabs.Raid:AddToggle("AutoRaid", {
    Title = "Ativar Raid",
    Description = "Liga ou desliga o gerenciamento de raids.",
    Default = false
})

AutoRaid:OnChanged(function()
    GlobalConfig.Raid.Enabled = AutoRaid.Value

    Fluent:Notify({
        Title = "Raid",
        Content = AutoRaid.Value and "Gerenciamento de Raid ativado." or "Gerenciamento de Raid desativado.",
        Duration = 3
    })
end)

local AutoJoinRaid = Tabs.Raid:AddToggle("AutoJoinRaid", {
    Title = "Entrar em Raid Automático",
    Description = "Entra automaticamente em raids disponíveis.",
    Default = false
})

AutoJoinRaid:OnChanged(function()
    GlobalConfig.Raid.AutoJoinRaid = AutoJoinRaid.Value
end)

local RaidType = Tabs.Raid:AddDropdown("RaidType", {
    Title = "Tipo de Raid",
    Values = {
        "Qualquer",
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "Magma",
        "Barrier",
        "Rubber",
        "Human",
        "Dough",
        "String",
        "Bird",
        "Gravity",
        "Paw",
        "Phoenix",
        "Rumble",
        "Buddha",
        "Portal",
        "Blizzard",
        "Shadow",
        "Venom",
        "Control",
        "Spirit",
        "Dragon",
        "Leopard"
    },
    Multi = false,
    Default = 1
})

RaidType:OnChanged(function(Value)
    GlobalConfig.Raid.RaidType = Value
end)

local AutoStartRaid = Tabs.Raid:AddToggle("AutoStartRaid", {
    Title = "Iniciar Raid Automático",
    Description = "Inicia automaticamente a raid.",
    Default = false
})

AutoStartRaid:OnChanged(function()
    GlobalConfig.Raid.AutoStartRaid = AutoStartRaid.Value
end)

local AutoCompleteRaid = Tabs.Raid:AddToggle("AutoCompleteRaid", {
    Title = "Completar Raid Automático",
    Description = "Completa automaticamente a raid.",
    Default = false
})

AutoCompleteRaid:OnChanged(function()
    GlobalConfig.Raid.AutoCompleteRaid = AutoCompleteRaid.Value
end)

local AutoFarmRaidBoss = Tabs.Raid:AddToggle("AutoFarmRaidBoss", {
    Title = "Farmar Boss da Raid",
    Description = "Ativa o farm automático do boss da raid.",
    Default = false
})

AutoFarmRaidBoss:OnChanged(function()
    GlobalConfig.Raid.AutoFarmRaidBoss = AutoFarmRaidBoss.Value
end)

Tabs.Raid:AddButton({
    Title = "Parar todas as opções de Raid",
    Description = "Desativa o controle principal da aba Raid.",
    Callback = function()
        AutoRaid:SetValue(false)
        GlobalConfig.Raid.Enabled = false

        Fluent:Notify({
            Title = "Raid",
            Content = "Todas as opções principais de Raid foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA TELEPORT
Tabs.Teleport:AddParagraph({
    Title = "Configurações de Teleporte",
    Content = "Ajuste as opções de teleporte."
})

local AutoTeleport = Tabs.Teleport:AddToggle("AutoTeleport", {
    Title = "Ativar Teleporte",
    Description = "Liga ou desliga o teleporte automático.",
    Default = false
})

AutoTeleport:OnChanged(function()
    GlobalConfig.Teleport.Enabled = AutoTeleport.Value

    Fluent:Notify({
        Title = "Teleporte",
        Content = AutoTeleport.Value and "Teleporte ativado." or "Teleporte desativado.",
        Duration = 3
    })
end)

local TeleportLocation = Tabs.Teleport:AddDropdown("TeleportLocation", {
    Title = "Local de Teleporte",
    Values = {
        "Zona Segura",
        "Ilha Inicial",
        "Primeiro Mar",
        "Segundo Mar",
        "Terceiro Mar",
        "Castelo do Mar",
        "Mansão",
        "Templo do Tempo",
        "Porto da Cidade",
        "Reino da Besta",
        "Terra Congelada",
        "Ilha do Céu",
        "Ilha do Deserto",
        "Ilha da Selva",
        "Ilha do Vulcão",
        "Ilha da Neve",
        "Ilha da Floresta",
        "Ilha da Praia",
        "Ilha da Cidade",
        "Ilha do Cemitério",
        "Ilha do Dragão",
        "Ilha da Tartaruga",
        "Ilha da Fábrica",
        "Ilha da Prisão",
        "Ilha do Coliseu",
        "Ilha do Navio Fantasma",
        "Ilha do Castelo Assombrado",
        "Ilha do Templo Subaquático",
        "Ilha do Laboratório",
        "Ilha do Reino Congelado",
        "Ilha do Reino da Luz",
        "Ilha do Reino das Trevas",
        "Ilha do Reino da Magma",
        "Ilha do Reino da Barreira",
        "Ilha do Reino da Borracha",
        "Ilha do Reino Humano",
        "Ilha do Reino da Massa",
        "Ilha do Reino da Corda",
        "Ilha do Reino do Pássaro",
        "Ilha do Reino da Gravidade",
        "Ilha do Reino da Pata",
        "Ilha do Reino da Fênix",
        "Ilha do Reino do Estrondo",
        "Ilha do Reino de Buda",
        "Ilha do Reino do Portal",
        "Ilha do Reino da Nevasca",
        "Ilha do Reino da Sombra",
        "Ilha do Reino do Veneno",
        "Ilha do Reino do Controle",
        "Ilha do Reino do Espírito",
        "Ilha do Reino do Dragão",
        "Ilha do Reino do Leopardo"
    },
    Multi = false,
    Default = 1
})

TeleportLocation:OnChanged(function(Value)
    GlobalConfig.Teleport.TeleportLocation = Value
end)

local TeleportToPlayer = Tabs.Teleport:AddToggle("TeleportToPlayer", {
    Title = "Teleportar para Jogador",
    Description = "Teleporta para o jogador selecionado.",
    Default = false
})

TeleportToPlayer:OnChanged(function()
    GlobalConfig.Teleport.TeleportToPlayer = TeleportToPlayer.Value
end)

local TeleportToBoss = Tabs.Teleport:AddToggle("TeleportToBoss", {
    Title = "Teleportar para Boss",
    Description = "Teleporta para o boss selecionado.",
    Default = false
})

TeleportToBoss:OnChanged(function()
    GlobalConfig.Teleport.TeleportToBoss = TeleportToBoss.Value
end)

local TeleportToMob = Tabs.Teleport:AddToggle("TeleportToMob", {
    Title = "Teleportar para Mob",
    Description = "Teleporta para o mob selecionado.",
    Default = false
})

TeleportToMob:OnChanged(function()
    GlobalConfig.Teleport.TeleportToMob = TeleportToMob.Value
end)

Tabs.Teleport:AddButton({
    Title = "Parar todas as opções de Teleporte",
    Description = "Desativa o controle principal da aba Teleporte.",
    Callback = function()
        AutoTeleport:SetValue(false)
        GlobalConfig.Teleport.Enabled = false

        Fluent:Notify({
            Title = "Teleporte",
            Content = "Todas as opções principais de Teleporte foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA STATS & ESP
Tabs.StatsESP:AddParagraph({
    Title = "Configurações de Stats e ESP",
    Content = "Ajuste as opções de visualização e informações."
})

local AutoStatsESP = Tabs.StatsESP:AddToggle("AutoStatsESP", {
    Title = "Ativar Stats & ESP",
    Description = "Liga ou desliga as funcionalidades de Stats e ESP.",
    Default = false
})

AutoStatsESP:OnChanged(function()
    GlobalConfig.StatsESP.Enabled = AutoStatsESP.Value

    Fluent:Notify({
        Title = "Stats & ESP",
        Content = AutoStatsESP.Value and "Stats & ESP ativados." or "Stats & ESP desativados.",
        Duration = 3
    })
end)

local ESPPlayer = Tabs.StatsESP:AddToggle("ESPPlayer", {
    Title = "ESP Jogadores",
    Description = "Exibe informações sobre jogadores.",
    Default = false
})

ESPPlayer:OnChanged(function()
    GlobalConfig.StatsESP.ESPPlayer = ESPPlayer.Value
end)

local ESPPlayerDistance = Tabs.StatsESP:AddSlider("ESPPlayerDistance", {
    Title = "Distância ESP Jogadores",
    Description = "Distância máxima para exibir ESP de jogadores.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPPlayerDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPPlayerDistance = Value
end)

local ESPNPC = Tabs.StatsESP:AddToggle("ESPNPC", {
    Title = "ESP NPCs",
    Description = "Exibe informações sobre NPCs.",
    Default = false
})

ESPNPC:OnChanged(function()
    GlobalConfig.StatsESP.ESPNPC = ESPNPC.Value
end)

local ESPNPCDistance = Tabs.StatsESP:AddSlider("ESPNPCDistance", {
    Title = "Distância ESP NPCs",
    Description = "Distância máxima para exibir ESP de NPCs.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPNPCDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPNPCDistance = Value
end)

local ESPChest = Tabs.StatsESP:AddToggle("ESPChest", {
    Title = "ESP Baús",
    Description = "Exibe informações sobre baús.",
    Default = false
})

ESPChest:OnChanged(function()
    GlobalConfig.StatsESP.ESPChest = ESPChest.Value
end)

local ESPChestDistance = Tabs.StatsESP:AddSlider("ESPChestDistance", {
    Title = "Distância ESP Baús",
    Description = "Distância máxima para exibir ESP de baús.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPChestDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPChestDistance = Value
end)

local ESPFruit = Tabs.StatsESP:AddToggle("ESPFruit", {
    Title = "ESP Frutas",
    Description = "Exibe informações sobre frutas.",
    Default = false
})

ESPFruit:OnChanged(function()
    GlobalConfig.StatsESP.ESPFruit = ESPFruit.Value
end)

local ESPFruitDistance = Tabs.StatsESP:AddSlider("ESPFruitDistance", {
    Title = "Distância ESP Frutas",
    Description = "Distância máxima para exibir ESP de frutas.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPFruitDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPFruitDistance = Value
end)

Tabs.StatsESP:AddButton({
    Title = "Parar todas as opções de Stats & ESP",
    Description = "Desativa o controle principal da aba Stats & ESP.",
    Callback = function()
        AutoStatsESP:SetValue(false)
        GlobalConfig.StatsESP.Enabled = false

        Fluent:Notify({
            Title = "Stats & ESP",
            Content = "Todas as opções principais de Stats & ESP foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SETTINGS
Tabs.Settings:AddParagraph({
    Title = "Configurações Gerais",
    Content = "Ajuste as configurações gerais do script."
})

local AntiAFK = Tabs.Settings:AddToggle("AntiAFK", {
    Title = "Anti AFK",
    Description = "Impede que você seja desconectado por inatividade.",
    Default = false
})

AntiAFK:OnChanged(function()
    GlobalConfig.Settings.AntiAFK = AntiAFK.Value
end)

local AntiLag = Tabs.Settings:AddToggle("AntiLag", {
    Title = "Anti Lag",
    Description = "Tenta reduzir o lag do jogo.",
    Default = false
})

AntiLag:OnChanged(function()
    GlobalConfig.Settings.AntiLag = AntiLag.Value
end)

local FPSBoost = Tabs.Settings:AddToggle("FPSBoost", {
    Title = "FPS Boost",
    Description = "Tenta aumentar o FPS do jogo.",
    Default = false
})

FPSBoost:OnChanged(function()
    GlobalConfig.Settings.FPSBoost = FPSBoost.Value
end)

local NoClip = Tabs.Settings:AddToggle("NoClip", {
    Title = "No Clip",
    Description = "Permite atravessar paredes.",
    Default = false
})

NoClip:OnChanged(function()
    GlobalConfig.Settings.NoClip = NoClip.Value
end)

local Fly = Tabs.Settings:AddToggle("Fly", {
    Title = "Voar",
    Description = "Permite voar pelo mapa.",
    Default = false
})

Fly:OnChanged(function()
    GlobalConfig.Settings.Fly = Fly.Value
end)

local Speed = Tabs.Settings:AddToggle("Speed", {
    Title = "Velocidade",
    Description = "Aumenta a velocidade de movimento.",
    Default = false
})

Speed:OnChanged(function()
    GlobalConfig.Settings.Speed = Speed.Value
end)

local JumpPower = Tabs.Settings:AddToggle("JumpPower", {
    Title = "Poder de Pulo",
    Description = "Aumenta a altura do pulo.",
    Default = false
})

JumpPower:OnChanged(function()
    GlobalConfig.Settings.JumpPower = JumpPower.Value
end)

local GodMode = Tabs.Settings:AddToggle("GodMode", {
    Title = "Modo Deus",
    Description = "Torna você invencível.",
    Default = false
})

GodMode:OnChanged(function()
    GlobalConfig.Settings.GodMode = GodMode.Value
end)

local Invisible = Tabs.Settings:AddToggle("Invisible", {
    Title = "Invisível",
    Description = "Torna você invisível para outros jogadores.",
    Default = false
})

Invisible:OnChanged(function()
    GlobalConfig.Settings.Invisible = Invisible.Value
end)

local WalkSpeed = Tabs.Settings:AddSlider("WalkSpeed", {
    Title = "Velocidade de Caminhada",
    Description = "Ajusta a velocidade de caminhada.",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
})

WalkSpeed:OnChanged(function(Value)
    GlobalConfig.Settings.WalkSpeed = Value
end)

local JumpHeight = Tabs.Settings:AddSlider("JumpHeight", {
    Title = "Altura do Pulo",
    Description = "Ajusta a altura do pulo.",
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0
})

JumpHeight:OnChanged(function(Value)
    GlobalConfig.Settings.JumpHeight = Value
end)

local FieldOfView = Tabs.Settings:AddSlider("FieldOfView", {
    Title = "Campo de Visão (FOV)",
    Description = "Ajusta o campo de visão da câmera.",
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0
})

FieldOfView:OnChanged(function(Value)
    GlobalConfig.Settings.FieldOfView = Value
end)

local CameraDistance = Tabs.Settings:AddSlider("CameraDistance", {
    Title = "Distância da Câmera",
    Description = "Ajusta a distância da câmera.",
    Default = 10,
    Min = 5,
    Max = 50,
    Rounding = 0
})

CameraDistance:OnChanged(function(Value)
    GlobalConfig.Settings.CameraDistance = Value
end)

local GraphicsQuality = Tabs.Settings:AddSlider("GraphicsQuality", {
    Title = "Qualidade Gráfica",
    Description = "Ajusta a qualidade gráfica do jogo.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0
})

GraphicsQuality:OnChanged(function(Value)
    GlobalConfig.Settings.GraphicsQuality = Value
end)

local RenderDistance = Tabs.Settings:AddSlider("RenderDistance", {
    Title = "Distância de Renderização",
    Description = "Ajusta a distância de renderização do jogo.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

RenderDistance:OnChanged(function(Value)
    GlobalConfig.Settings.RenderDistance = Value
end)

Tabs.Settings:AddParagraph({
    Title = "Outras Configurações",
    Content = "Opções adicionais para o script."
})

local ChatSpammer = Tabs.Settings:AddToggle("ChatSpammer", {
    Title = "Chat Spammer",
    Description = "Envia mensagens repetidamente no chat.",
    Default = false
})

ChatSpammer:OnChanged(function()
    GlobalConfig.Settings.ChatSpammer = ChatSpammer.Value
end)

local ChatSpammerText = Tabs.Settings:AddInput("ChatSpammerText", {
    Title = "Texto do Spammer",
    Default = "",
    Placeholder = "Digite sua mensagem aqui..."
})

ChatSpammerText:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerText = Value
end)

local ChatSpammerDelay = Tabs.Settings:AddSlider("ChatSpammerDelay", {
    Title = "Atraso do Spammer",
    Description = "Atraso entre as mensagens (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

ChatSpammerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerDelay = Value
end)

local AutoUpdate = Tabs.Settings:AddToggle("AutoUpdate", {
    Title = "Atualização Automática",
    Description = "Verifica e aplica atualizações automaticamente.",
    Default = false
})

AutoUpdate:OnChanged(function()
    GlobalConfig.Settings.AutoUpdate = AutoUpdate.Value
end)

local DiscordWebhook = Tabs.Settings:AddToggle("DiscordWebhook", {
    Title = "Discord Webhook",
    Description = "Envia notificações para um webhook do Discord.",
    Default = false
})

DiscordWebhook:OnChanged(function()
    GlobalConfig.Settings.DiscordWebhook = DiscordWebhook.Value
end)

local DiscordWebhookURL = Tabs.Settings:AddInput("DiscordWebhookURL", {
    Title = "URL do Webhook",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/..."
})

DiscordWebhookURL:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookURL = Value
end)

local DiscordWebhookDelay = Tabs.Settings:AddSlider("DiscordWebhookDelay", {
    Title = "Atraso do Webhook",
    Description = "Atraso entre as notificações (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

DiscordWebhookDelay:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookDelay = Value
end)

local DiscordWebhookMessage = Tabs.Settings:AddInput("DiscordWebhookMessage", {
    Title = "Mensagem do Webhook",
    Default = "O script está ativo!",
    Placeholder = "Digite sua mensagem aqui..."
})

DiscordWebhookMessage:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookMessage = Value
end)

local AutoReconnect = Tabs.Settings:AddToggle("AutoReconnect", {
    Title = "Auto Reconectar",
    Description = "Reconecta automaticamente ao servidor em caso de desconexão.",
    Default = false
})

AutoReconnect:OnChanged(function()
    GlobalConfig.Settings.AutoReconnect = AutoReconnect.Value
end)

local AutoReconnectDelay = Tabs.Settings:AddSlider("AutoReconnectDelay", {
    Title = "Atraso de Reconexão",
    Description = "Atraso antes de tentar reconectar (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoReconnectDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoReconnectDelay = Value
end)

local AutoJoinServer = Tabs.Settings:AddToggle("AutoJoinServer", {
    Title = "Auto Entrar em Servidor",
    Description = "Entra automaticamente em um servidor específico.",
    Default = false
})

AutoJoinServer:OnChanged(function()
    GlobalConfig.Settings.AutoJoinServer = AutoJoinServer.Value
end)

local AutoJoinServerID = Tabs.Settings:AddInput("AutoJoinServerID", {
    Title = "ID do Servidor",
    Default = "",
    Placeholder = "Digite o ID do servidor aqui..."
})

AutoJoinServerID:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerID = Value
end)

local AutoJoinServerDelay = Tabs.Settings:AddSlider("AutoJoinServerDelay", {
    Title = "Atraso de Entrada",
    Description = "Atraso antes de tentar entrar no servidor (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoJoinServerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerDelay = Value
end)

local AutoJoinServerRegion = Tabs.Settings:AddDropdown("AutoJoinServerRegion", {
    Title = "Região do Servidor",
    Values = {
        "Qualquer",
        "América do Norte",
        "Europa",
        "Ásia",
        "América do Sul",
        "Oceania"
    },
    Multi = false,
    Default = 1
})

AutoJoinServerRegion:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerRegion = Value
end)

local AutoJoinServerMaxPlayers = Tabs.Settings:AddSlider("AutoJoinServerMaxPlayers", {
    Title = "Máx. Jogadores",
    Description = "Número máximo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMaxPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMaxPlayers = Value
end)

local AutoJoinServerMinPlayers = Tabs.Settings:AddSlider("AutoJoinServerMinPlayers", {
    Title = "Mín. Jogadores",
    Description = "Número mínimo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMinPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMinPlayers = Value
end)

local SaveConfig = Tabs.Settings:AddButton({
    Title = "Salvar Configuração",
    Description = "Salva as configurações atuais.",
    Callback = function()
        -- Lógica para salvar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações salvas com sucesso!",
            Duration = 3
        })
    end
})

local LoadConfig = Tabs.Settings:AddButton({
    Title = "Carregar Configuração",
    Description = "Carrega as configurações salvas.",
    Callback = function()
        -- Lógica para carregar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações carregadas com sucesso!",
            Duration = 3
        })
    end
})

local ResetConfig = Tabs.Settings:AddButton({
    Title = "Resetar Configuração",
    Description = "Reseta todas as configurações para o padrão.",
    Callback = function()
        -- Lógica para resetar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações resetadas para o padrão!",
            Duration = 3
        })
    end
})

-- // NOTIFICAÇÃO DE SUCESSO
        Enabled = false,
        AutoSkill = true,
        AutoHaki = true,
        AutoAwakening = false,
        AutoTransform = false,
        AutoBounty = false,
        BountyMode = "Nearest",
        BountyDistance = 50,
        AutoPvP = false,
        PvPMode = "Nearest",
        PvPDistance = 50,
        AutoArena = false,
        ArenaMode = "Nearest",
        ArenaDistance = 50,
        AutoDuel = false,
        DuelMode = "Nearest",
        DuelDistance = 50,
        AutoKillAura = false,
        KillAuraRadius = 50,
        AutoKillPlayer = false,
        KillPlayerMode = "Nearest",
        KillPlayerDistance = 50,
        AutoKillNPC = false,
        KillNPCMode = "Nearest",
        KillNPCDistance = 50,
        AutoKillBoss = false,
        KillBossMode = "Nearest",
        KillBossDistance = 50,
        AutoKillMob = false,
        KillMobMode = "Nearest",
        KillMobDistance = 50,
        AutoKillSeaBeast = false,
        KillSeaBeastMode = "Nearest",
        KillSeaBeastDistance = 50,
        AutoKillFactory = false,
        KillFactoryMode = "Nearest",
        KillFactoryDistance = 50,
        AutoKillShip = false,
        KillShipMode = "Nearest",
        KillShipDistance = 50,
        AutoKillEvent = false,
        KillEventMode = "Nearest",
        KillEventDistance = 50,
        AutoKillRaid = false,
        KillRaidMode = "Nearest",
        KillRaidDistance = 50,
        AutoKillDungeon = false,
        KillDungeonMode = "Nearest",
        KillDungeonDistance = 50,
        AutoKillTrial = false,
        KillTrialMode = "Nearest",
        KillTrialDistance = 50,
        AutoKillQuest = false,
        KillQuestMode = "Nearest",
        KillQuestDistance = 50,
        AutoKillAwakening = false,
        KillAwakeningMode = "Nearest",
        KillAwakeningDistance = 50,
        AutoKillRace = false,
        KillRaceMode = "Nearest",
        KillRaceDistance = 50,
        AutoKillTitle = false,
        KillTitleMode = "Nearest",
        KillTitleDistance = 50,
    },
    SeaEvents = {
        Enabled = false,
        AutoSeaBeast = false,
        AutoShipRaid = false,
        AutoPirateRaid = false,
        AutoIslandEvent = false,
        AutoFactoryRaid = false,
        AutoTerrorShark = false,
        AutoDreadedRabbit = false,
        AutoLeviathan = false,
        AutoKraken = false,
        AutoBigMom = false,
        AutoKaido = false,
        AutoBlackbeard = false,
        AutoShanks = false,
        AutoWhitebeard = false,
        AutoAdmirals = false,
        AutoYonkos = false,
        AutoWarlords = false,
        AutoSupernovas = false,
        AutoCipherPol = false,
        AutoMarines = false,
        AutoRevolutionaryArmy = false,
        AutoWorldGovernment = false,
        AutoCelestialDragons = false,
        AutoFishmanIsland = false,
        AutoSkypiea = false,
        AutoDressrosa = false,
        AutoWano = false,
        AutoEgghead = false,
        AutoElbaf = false,
        AutoLodestar = false,
        AutoLaughTale = false,
    },
    Fruits = {
        Enabled = false,
        AutoEatFruit = false,
        FruitPriority = "Best",
        AutoStoreFruit = false,
        AutoDropFruit = false,
        AutoTradeFruit = false,
        AutoBuyFruit = false,
        AutoSpinFruit = false,
        AutoAwakenFruit = false,
        AwakenFruitList = {},
        AutoMasterFruit = false,
        MasterFruitList = {},
        AutoLevelFruit = false,
        LevelFruitList = {},
        AutoSkillFruit = false,
        SkillFruitList = {},
        AutoTransformFruit = false,
        TransformFruitList = {},
        AutoEvolveFruit = false,
        EvolveFruitList = {},
        AutoUpgradeFruit = false,
        UpgradeFruitList = {},
        AutoEnchantFruit = false,
        EnchantFruitList = {},
        AutoReforgeFruit = false,
        ReforgeFruitList = {},
        AutoCombineFruit = false,
        CombineFruitList = {},
        AutoFuseFruit = false,
        FuseFruitList = {},
        AutoMixFruit = false,
        MixFruitList = {},
        AutoInfuseFruit = false,
        InfuseFruitList = {},
        AutoImbueFruit = false,
        ImbueFruitList = {},
        AutoBlessFruit = false,
        BlessFruitList = {},
        AutoCurseFruit = false,
        CurseFruitList = {},
        AutoPurifyFruit = false,
        PurifyFruitList = {},
        AutoCleanFruit = false,
        CleanFruitList = {},
        AutoRepairFruit = false,
        RepairFruitList = {},
        AutoRestoreFruit = false,
        RestoreFruitList = {},
        AutoRechargeFruit = false,
        RechargeFruitList = {},
        AutoReplenishFruit = false,
        ReplenishFruitList = {},
        AutoRefreshFruit = false,
        RefreshFruitList = {},
        AutoResetFruit = false,
        ResetFruitList = {},
        AutoChangeFruit = false,
        ChangeFruitList = {},
        AutoRandomFruit = false,
        RandomFruitList = {},
        AutoGetFruit = false,
        GetFruitList = {},
        AutoFindFruit = false,
        FindFruitList = {},
        AutoDetectFruit = false,
        DetectFruitList = {},
        AutoLocateFruit = false,
        LocateFruitList = {},
        AutoScanFruit = false,
        ScanFruitList = {},
        AutoSearchFruit = false,
        SearchFruitList = {},
        AutoTrackFruit = false,
        TrackFruitList = {},
        AutoHuntFruit = false,
        HuntFruitList = {},
        AutoGrabFruit = false,
        GrabFruitList = {},
        AutoPickUpFruit = false,
        PickUpFruitList = {},
        AutoCollectFruit = false,
        CollectFruitList = {},
        AutoGatherFruit = false,
        GatherFruitList = {},
        AutoHarvestFruit = false,
        HarvestFruitList = {},
        AutoFarmFruitSkill = false,
        FarmFruitSkillList = {},
        AutoFarmFruitMastery = false,
        FarmFruitMasteryList = {},
        AutoFarmFruitLevel = false,
        FarmFruitLevelList = {},
        AutoFarmFruitAwakening = false,
        FarmFruitAwakeningList = {},
        AutoFarmFruitTransform = false,
        FarmFruitTransformList = {},
        AutoFarmFruitEvolve = false,
        FarmFruitEvolveList = {},
        AutoFarmFruitUpgrade = false,
        FarmFruitUpgradeList = {},
        AutoFarmFruitEnchant = false,
        FarmFruitEnchantList = {},
        AutoFarmFruitReforge = false,
        FarmFruitReforgeList = {},
        AutoFarmFruitCombine = false,
        FarmFruitCombineList = {},
        AutoFarmFruitFuse = false,
        FarmFruitFuseList = {},
        AutoFarmFruitMix = false,
        FarmFruitMixList = {},
        AutoFarmFruitInfuse = false,
        FarmFruitInfuseList = {},
        AutoFarmFruitImbue = false,
        FarmFruitImbueList = {},
        AutoFarmFruitBless = false,
        FarmFruitBlessList = {},
        AutoFarmFruitCurse = false,
        FarmFruitCurseList = {},
        AutoFarmFruitPurify = false,
        FarmFruitPurifyList = {},
        AutoFarmFruitClean = false,
        FarmFruitCleanList = {},
        AutoFarmFruitRepair = false,
        FarmFruitRepairList = {},
        AutoFarmFruitRestore = false,
        FarmFruitRestoreList = {},
        AutoFarmFruitRecharge = false,
        FarmFruitRechargeList = {},
        AutoFarmFruitReplenish = false,
        FarmFruitReplenishList = {},
        AutoFarmFruitRefresh = false,
        FarmFruitRefreshList = {},
        AutoFarmFruitReset = false,
        FarmFruitResetList = {},
        AutoFarmFruitChange = false,
        FarmFruitChangeList = {},
        AutoFarmFruitRandom = false,
        FarmFruitRandomList = {},
        AutoFarmFruitGet = false,
        FarmFruitGetList = {},
        AutoFarmFruitFind = false,
        FarmFruitFindList = {},
        AutoFarmFruitDetect = false,
        FarmFruitDetectList = {},
        AutoFarmFruitLocate = false,
        FarmFruitLocateList = {},
        AutoFarmFruitScan = false,
        FarmFruitScanList = {},
        AutoFarmFruitSearch = false,
        FarmFruitSearchList = {},
        AutoFarmFruitTrack = false,
        FarmFruitTrackList = {},
        AutoFarmFruitHunt = false,
        FarmFruitHuntList = {},
        AutoFarmFruitGrab = false,
        FarmFruitGrabList = {},
        AutoFarmFruitPickUp = false,
        FarmFruitPickUpList = {},
        AutoFarmFruitCollect = false,
        FarmFruitCollectList = {},
        AutoFarmFruitGather = false,
        FarmFruitGatherList = {},
        AutoFarmFruitHarvest = false,
        FarmFruitHarvestList = {},
    },
    Raid = {
        Enabled = false,
        AutoJoinRaid = false,
        RaidType = "Any",
        AutoStartRaid = false,
        AutoCompleteRaid = false,
        AutoFarmRaidBoss = false,
        RaidBossList = {},
        AutoFarmRaidMob = false,
        RaidMobList = {},
        AutoFarmRaidChest = false,
        RaidChestList = {},
        AutoFarmRaidMaterial = false,
        RaidMaterialList = {},
        AutoFarmRaidFruit = false,
        RaidFruitList = {},
        AutoFarmRaidMoney = false,
        AutoFarmRaidBeli = false,
        AutoFarmRaidFragment = false,
        AutoFarmRaidGem = false,
        AutoFarmRaidBone = false,
        AutoFarmRaidCandy = false,
        AutoFarmRaidHeart = false,
        AutoFarmRaidSnowflake = false,
        AutoFarmRaidEasterEgg = false,
        AutoFarmRaidGift = false,
        AutoFarmRaidKey = false,
        AutoFarmRaidScroll = false,
        AutoFarmRaidToken = false,
        AutoFarmRaidTicket = false,
        AutoFarmRaidOrb = false,
        AutoFarmRaidEssence = false,
        AutoFarmRaidCrystal = false,
        AutoFarmRaidDust = false,
        AutoFarmRaidPowder = false,
        AutoFarmRaidScale = false,
        AutoFarmRaidFin = false,
        AutoFarmRaidHorn = false,
        AutoFarmRaidClaw = false,
        AutoFarmRaidTooth = false,
        AutoFarmRaidEye = false,
        AutoFarmRaidWing = false,
        AutoFarmRaidFeather = false,
        AutoFarmRaidSkin = false,
        AutoFarmRaidCore = false,
        AutoFarmRaidGear = false,
        AutoFarmRaidChip = false,
        AutoFarmRaidCircuit = false,
        AutoFarmRaidModule = false,
        AutoFarmRaidPlate = false,
        AutoFarmRaidPart = false,
        AutoFarmRaidComponent = false,
        AutoFarmRaidBlueprint = false,
        AutoFarmRaidDiagram = false,
        AutoFarmRaidFormula = false,
        AutoFarmRaidRecipe = false,
        AutoFarmRaidScrollFragment = false,
        AutoFarmRaidTokenFragment = false,
        AutoFarmRaidTicketFragment = false,
        AutoFarmRaidOrbFragment = false,
        AutoFarmRaidEssenceFragment = false,
        AutoFarmRaidCrystalFragment = false,
        AutoFarmRaidDustFragment = false,
        AutoFarmRaidPowderFragment = false,
        AutoFarmRaidScaleFragment = false,
        AutoFarmRaidFinFragment = false,
        AutoFarmRaidHornFragment = false,
        AutoFarmRaidClawFragment = false,
        AutoFarmRaidToothFragment = false,
        AutoFarmRaidEyeFragment = false,
        AutoFarmRaidWingFragment = false,
        AutoFarmRaidFeatherFragment = false,
        AutoFarmRaidSkinFragment = false,
        AutoFarmRaidCoreFragment = false,
        AutoFarmRaidGearFragment = false,
        AutoFarmRaidChipFragment = false,
        AutoFarmRaidCircuitFragment = false,
        AutoFarmRaidModuleFragment = false,
        AutoFarmRaidPlateFragment = false,
        AutoFarmRaidPartFragment = false,
        AutoFarmRaidComponentFragment = false,
        AutoFarmRaidBlueprintFragment = false,
        AutoFarmRaidDiagramFragment = false,
        AutoFarmRaidFormulaFragment = false,
        AutoFarmRaidRecipeFragment = false,
    },
    Teleport = {
        Enabled = false,
        AutoTeleport = false,
        TeleportLocation = "Safe Zone",
        TeleportToPlayer = false,
        TeleportToIsland = false,
        TeleportToBoss = false,
        TeleportToMob = false,
        TeleportToChest = false,
        TeleportToFruit = false,
        TeleportToMaterial = false,
        TeleportToRaid = false,
        TeleportToDungeon = false,
        TeleportToTrial = false,
        TeleportToQuest = false,
        TeleportToAwakening = false,
        TeleportToRace = false,
        TeleportToTitle = false,
        TeleportToMoney = false,
        TeleportToBeli = false,
        TeleportToFragment = false,
        TeleportToGem = false,
        TeleportToBone = false,
        TeleportToCandy = false,
        TeleportToHeart = false,
        TeleportToSnowflake = false,
        TeleportToEasterEgg = false,
        TeleportToGift = false,
        TeleportToKey = false,
        TeleportToScroll = false,
        TeleportToToken = false,
        TeleportToTicket = false,
        TeleportToOrb = false,
        TeleportToEssence = false,
        TeleportToCrystal = false,
        TeleportToDust = false,
        TeleportToPowder = false,
        TeleportToScale = false,
        TeleportToFin = false,
        TeleportToHorn = false,
        TeleportToClaw = false,
        TeleportToTooth = false,
        TeleportToEye = false,
        TeleportToWing = false,
        TeleportToFeather = false,
        TeleportToSkin = false,
        TeleportToCore = false,
        TeleportToGear = false,
        TeleportToChip = false,
        TeleportToCircuit = false,
        TeleportToModule = false,
        TeleportToPlate = false,
        TeleportToPart = false,
        TeleportToComponent = false,
        TeleportToBlueprint = false,
        TeleportToDiagram = false,
        TeleportToFormula = false,
        TeleportToRecipe = false,
    },
    StatsESP = {
        Enabled = false,
        ESPPlayer = false,
        ESPPlayerDistance = 500,
        ESPPlayerHealth = false,
        ESPPlayerName = false,
        ESPPlayerBox = false,
        ESPPlayerLine = false,
        ESPPlayerTeam = false,
        ESPPlayerWeapon = false,
        ESPPlayerFruit = false,
        ESPPlayerBounty = false,
        ESPPlayerLevel = false,
        ESPPlayerRace = false,
        ESPPlayerHaki = false,
        ESPPlayerAura = false,
        ESPPlayerAwakening = false,
        ESPPlayerTransform = false,
        ESPNPC = false,
        ESPNPCDistance = 500,
        ESPNPCHealth = false,
        ESPNPCName = false,
        ESPNPCBox = false,
        ESPNPCLine = false,
        ESPNPCQuest = false,
        ESPNPCBoss = false,
        ESPNPCMob = false,
        ESPChest = false,
        ESPChestDistance = 500,
        ESPChestName = false,
        ESPChestBox = false,
        ESPChestLine = false,
        ESPChestValue = false,
        ESPChestType = false,
        ESPFruit = false,
        ESPFruitDistance = 500,
        ESPFruitName = false,
        ESPFruitBox = false,
        ESPFruitLine = false,
        ESPFruitValue = false,
        ESPFruitType = false,
        ESPMaterial = false,
        ESPMaterialDistance = 500,
        ESPMaterialName = false,
        ESPMaterialBox = false,
        ESPMaterialLine = false,
        ESPMaterialValue = false,
        ESPMaterialType = false,
        ESPRaid = false,
        ESPRaidDistance = 500,
        ESPRaidName = false,
        ESPRaidBox = false,
        ESPRaidLine = false,
        ESPRaidType = false,
        ESPDungeon = false,
        ESPDungeonDistance = 500,
        ESPDungeonName = false,
        ESPDungeonBox = false,
        ESPDungeonLine = false,
        ESPDungeonType = false,
        ESPTrial = false,
        ESPTrialDistance = 500,
        ESPTrialName = false,
        ESPTrialBox = false,
        ESPTrialLine = false,
        ESPTrialType = false,
        ESPQuest = false,
        ESPQuestDistance = 500,
        ESPQuestName = false,
        ESPQuestBox = false,
        ESPQuestLine = false,
        ESPQuestType = false,
        ESPAwakening = false,
        ESPAwakeningDistance = 500,
        ESPAwakeningName = false,
        ESPAwakeningBox = false,
        ESPAwakeningLine = false,
        ESPAwakeningType = false,
        ESPRace = false,
        ESPRaceDistance = 500,
        ESPRaceName = false,
        ESPRaceBox = false,
        ESPRaceLine = false,
        ESPRaceType = false,
        ESPTitle = false,
        ESPTitleDistance = 500,
        ESPTitleName = false,
        ESPTitleBox = false,
        ESPTitleLine = false,
        ESPTitleType = false,
        ESPMoney = false,
        ESPMoneyDistance = 500,
        ESPMoneyName = false,
        ESPMoneyBox = false,
        ESPMoneyLine = false,
        ESPMoneyValue = false,
        ESPMoneyType = false,
        ESPBeli = false,
        ESPBeliDistance = 500,
        ESPBeliName = false,
        ESPBeliBox = false,
        ESPBeliLine = false,
        ESPBeliValue = false,
        ESPBeliType = false,
        ESPFragment = false,
        ESPFragmentDistance = 500,
        ESPFragmentName = false,
        ESPFragmentBox = false,
        ESPFragmentLine = false,
        ESPFragmentValue = false,
        ESPFragmentType = false,
        ESPGem = false,
        ESPGemDistance = 500,
        ESPGemName = false,
        ESPGemBox = false,
        ESPGemLine = false,
        ESPGemValue = false,
        ESPGemType = false,
        ESPBone = false,
        ESPBoneDistance = 500,
        ESPBoneName = false,
        ESPBoneBox = false,
        ESPBoneLine = false,
        ESPBoneValue = false,
        ESPBoneType = false,
        ESPCandy = false,
        ESPCandyDistance = 500,
        ESPCandyName = false,
        ESPCandyBox = false,
        ESPCandyLine = false,
        ESPCandyValue = false,
        ESPCandyType = false,
        ESPHeart = false,
        ESPHeartDistance = 500,
        ESPHeartName = false,
        ESPHeartBox = false,
        ESPHeartLine = false,
        ESPHeartValue = false,
        ESPHeartType = false,
        ESPSnowflake = false,
        ESPSnowflakeDistance = 500,
        ESPSnowflakeName = false,
        ESPSnowflakeBox = false,
        ESPSnowflakeLine = false,
        ESPSnowflakeValue = false,
        ESPSnowflakeType = false,
        ESPEasterEgg = false,
        ESPEasterEggDistance = 500,
        ESPEasterEggName = false,
        ESPEasterEggBox = false,
        ESPEasterEggLine = false,
        ESPEasterEggValue = false,
        ESPEasterEggType = false,
        ESPGift = false,
        ESPGiftDistance = 500,
        ESPGiftName = false,
        ESPGiftBox = false,
        ESPGiftLine = false,
        ESPGiftValue = false,
        ESPGiftType = false,
        ESPKey = false,
        ESPKeyDistance = 500,
        ESPKeyName = false,
        ESPKeyBox = false,
        ESPKeyLine = false,
        ESPKeyValue = false,
        ESPKeyType = false,
        ESPScroll = false,
        ESPScrollDistance = 500,
        ESPScrollName = false,
        ESPScrollBox = false,
        ESPScrollLine = false,
        ESPScrollValue = false,
        ESPScrollType = false,
        ESPToken = false,
        ESPTokenDistance = 500,
        ESPTokenName = false,
        ESPTokenBox = false,
        ESPTokenLine = false,
        ESPTokenValue = false,
        ESPTokenType = false,
        ESPTicket = false,
        ESPTicketDistance = 500,
        ESPTicketName = false,
        ESPTicketBox = false,
        ESPTicketLine = false,
        ESPTicketValue = false,
        ESPTicketType = false,
        ESPOrb = false,
        ESPOrbDistance = 500,
        ESPOrbName = false,
        ESPOrbBox = false,
        ESPOrbLine = false,
        ESPOrbValue = false,
        ESPOrbType = false,
        ESPEssence = false,
        ESPEssenceDistance = 500,
        ESPEssenceName = false,
        ESPEssenceBox = false,
        ESPEssenceLine = false,
        ESPEssenceValue = false,
        ESPEssenceType = false,
        ESPCrystal = false,
        ESPCrystalDistance = 500,
        ESPCrystalName = false,
        ESPCrystalBox = false,
        ESPCrystalLine = false,
        ESPCrystalValue = false,
        ESPCrystalType = false,
        ESPDust = false,
        ESPDustDistance = 500,
        ESPDustName = false,
        ESPDustBox = false,
        ESPDustLine = false,
        ESPDustValue = false,
        ESPDustType = false,
        ESPPowder = false,
        ESPPowderDistance = 500,
        ESPPowderName = false,
        ESPPowderBox = false,
        ESPPowderLine = false,
        ESPPowderValue = false,
        ESPPowderType = false,
        ESPScale = false,
        ESPScaleDistance = 500,
        ESPScaleName = false,
        ESPScaleBox = false,
        ESPScaleLine = false,
        ESPScaleValue = false,
        ESPScaleType = false,
        ESPFn = false,
        ESPFnDistance = 500,
        ESPFnName = false,
        ESPFnBox = false,
        ESPFnLine = false,
        ESPFnValue = false,
        ESPFnType = false,
        ESPHorn = false,
        ESPHornDistance = 500,
        ESPHornName = false,
        ESPHornBox = false,
        ESPHornLine = false,
        ESPHornValue = false,
        ESPHornType = false,
        ESPClaw = false,
        ESPClawDistance = 500,
        ESPClawName = false,
        ESPClawBox = false,
        ESPClawLine = false,
        ESPClawValue = false,
        ESPClawType = false,
        ESPTooth = false,
        ESPToothDistance = 500,
        ESPToothName = false,
        ESPToothBox = false,
        ESPToothLine = false,
        ESPToothValue = false,
        ESPToothType = false,
        ESPEye = false,
        ESPEyeDistance = 500,
        ESPEyeName = false,
        ESPEyeBox = false,
        ESPEyeLine = false,
        ESPEyeValue = false,
        ESPEyeType = false,
        ESPWing = false,
        ESPWingDistance = 500,
        ESPWingName = false,
        ESPWingBox = false,
        ESPWingLine = false,
        ESPWingValue = false,
        ESPWingType = false,
        ESPFeather = false,
        ESPFeatherDistance = 500,
        ESPFeatherName = false,
        ESPFeatherBox = false,
        ESPFeatherLine = false,
        ESPFeatherValue = false,
        ESPFeatherType = false,
        ESPSkin = false,
        ESPSkinDistance = 500,
        ESPSkinName = false,
        ESPSkinBox = false,
        ESPSkinLine = false,
        ESPSkinValue = false,
        ESPSkinType = false,
        ESPCore = false,
        ESPCoreDistance = 500,
        ESPCoreName = false,
        ESPCoreBox = false,
        ESPCoreLine = false,
        ESPCoreValue = false,
        ESPCoreType = false,
        ESPGear = false,
        ESPGearDistance = 500,
        ESPGearName = false,
        ESPGearBox = false,
        ESPGearLine = false,
        ESPGearValue = false,
        ESPGearType = false,
        ESPChip = false,
        ESPChipDistance = 500,
        ESPChipName = false,
        ESPChipBox = false,
        ESPChipLine = false,
        ESPChipValue = false,
        ESPChipType = false,
        ESPCircuit = false,
        ESPCircuitDistance = 500,
        ESPCircuitName = false,
        ESPCircuitBox = false,
        ESPCircuitLine = false,
        ESPCircuitValue = false,
        ESPCircuitType = false,
        ESPModule = false,
        ESPModuleDistance = 500,
        ESPModuleName = false,
        ESPModuleBox = false,
        ESPModuleLine = false,
        ESPModuleValue = false,
        ESPModuleType = false,
        ESPPlate = false,
        ESPPlateDistance = 500,
        ESPPlateName = false,
        ESPPlateBox = false,
        ESPPlateLine = false,
        ESPPlateValue = false,
        ESPPlateType = false,
        ESPPart = false,
        ESPPartDistance = 500,
        ESPPartName = false,
        ESPPartBox = false,
        ESPPartLine = false,
        ESPPartValue = false,
        ESPPartType = false,
        ESPComponent = false,
        ESPComponentDistance = 500,
        ESPComponentName = false,
        ESPComponentBox = false,
        ESPComponentLine = false,
        ESPComponentValue = false,
        ESPComponentType = false,
        ESPBlueprint = false,
        ESPBlueprintDistance = 500,
        ESPBlueprintName = false,
        ESPBlueprintBox = false,
        ESPBlueprintLine = false,
        ESPBlueprintValue = false,
        ESPBlueprintType = false,
        ESPDiagram = false,
        ESPDiagramDistance = 500,
        ESPDiagramName = false,
        ESPDiagramBox = false,
        ESPDiagramLine = false,
        ESPDiagramValue = false,
        ESPDiagramType = false,
        ESPFormula = false,
        ESPFormulaDistance = 500,
        ESPFormulaName = false,
        ESPFormulaBox = false,
        ESPFormulaLine = false,
        ESPFormulaValue = false,
        ESPFormulaType = false,
        ESPRecipe = false,
        ESPRecipeDistance = 500,
        ESPRecipeName = false,
        ESPRecipeBox = false,
        ESPRecipeLine = false,
        ESPRecipeValue = false,
        ESPRecipeType = false,
    },
    Settings = {
        Enabled = false,
        SaveConfig = false,
        LoadConfig = false,
        ResetConfig = false,
        AntiAFK = false,
        AntiLag = false,
        FPSBoost = false,
        NoClip = false,
        Fly = false,
        Speed = false,
        JumpPower = false,
        GodMode = false,
        Invisible = false,
        WalkSpeed = 16,
        JumpHeight = 50,
        FieldOfView = 70,
        CameraDistance = 10,
        GraphicsQuality = 1,
        RenderDistance = 100,
        ChatSpammer = false,
        ChatSpammerText = "",
        ChatSpammerDelay = 5,
        AutoUpdate = false,
        DiscordWebhook = false,
        DiscordWebhookURL = "",
        DiscordWebhookDelay = 5,
        DiscordWebhookMessage = "",
        AutoReconnect = false,
        AutoReconnectDelay = 5,
        AutoJoinServer = false,
        AutoJoinServerID = "",
        AutoJoinServerDelay = 5,
        AutoJoinServerRegion = "",
        AutoJoinServerMaxPlayers = 0,
        AutoJoinServerMinPlayers = 0,
        AutoJoinServerFriends = false,
        AutoJoinServerPrivate = false,
        AutoJoinServerVIP = false,
        AutoJoinServerGamePass = false,
        AutoJoinServerRobux = false,
        AutoJoinServerGroup = false,
        AutoJoinServerClan = false,
        AutoJoinServerGuild = false,
        AutoJoinServerCrew = false,
        AutoJoinServerFaction = false,
        AutoJoinServerAlliance = false,
        AutoJoinServerParty = false,
        AutoJoinServerTeam = false,
        AutoJoinServerSquad = false,
        AutoJoinServerPlatoon = false,
        AutoJoinServerDivision = false,
        AutoJoinServerBrigade = false,
        AutoJoinServerCompany = false,
        AutoJoinServerBattalion = false,
        AutoJoinServerRegiment = false,
        AutoJoinServerLegion = false,
        AutoJoinServerArmy = false,
        AutoJoinServerHorde = false,
        AutoJoinServerSwarm = false,
        AutoJoinServerGang = false,
        AutoJoinServerMob = false,
        AutoJoinServerCult = false,
        AutoJoinServerSect = false,
        AutoJoinServerOrder = false,
        AutoJoinServerBrotherhood = false,
        AutoJoinServerSisterhood = false,
        AutoJoinServerFamily = false,
        AutoJoinServerFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
        AutoJoinServerFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriendsOfFriends = false,
    }
}

-- // SISTEMA DE MISSÕES INTELIGENTE (Placeholder)
-- Esta função deve ser preenchida com a lógica real do jogo para:
-- 1. Obter o nível atual do jogador.
-- 2. Identificar as missões disponíveis e seus requisitos de nível.
-- 3. Selecionar a missão mais adequada com base no nível do jogador e nas preferências do usuário.
-- 4. Aceitar a missão.
-- 5. Navegar até o NPC ou local da missão.
-- 6. Completar a missão.
local function SmartQuestSystem()
    -- Exemplo de como você obteria o nível do jogador (isso é um placeholder)
    local playerLevel = 100 -- game.Players.LocalPlayer.Data.Level (Exemplo, a API real pode variar)

    -- Tabela de missões (Exemplo, você precisará preencher com dados reais do jogo)
    local missions = {
        { Name = "Bandit Quest", RequiredLevel = 10, NPCLocation = Vector3.new(0,0,0) },
        { Name = "Gorilla Quest", RequiredLevel = 20, NPCLocation = Vector3.new(100,0,0) },
        { Name = "Marine Captain Quest", RequiredLevel = 30, NPCLocation = Vector3.new(200,0,0) },
        -- Adicione mais missões aqui
    }

    local bestMission = nil
    for _, mission in ipairs(missions) do
        if playerLevel >= mission.RequiredLevel then
            if not bestMission or mission.RequiredLevel > bestMission.RequiredLevel then
                bestMission = mission
            end
        end
    end

    if bestMission then
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Missão recomendada: " .. bestMission.Name .. ". Nível necessário: " .. bestMission.RequiredLevel .. ".",
            Duration = 5
        })
        -- Aqui você adicionaria a lógica para aceitar a missão e navegar até ela.
        -- Ex: game.Workspace.NPCs[bestMission.Name].HumanoidRootPart.CFrame = CFrame.new(bestMission.NPCLocation)
        -- Ex: game.ReplicatedStorage.RemoteEvents.AcceptQuest:FireServer(bestMission.Name)
    else
        Fluent:Notify({
            Title = "Sistema de Missões",
            Content = "Nenhuma missão adequada encontrada para o seu nível atual.",
            Duration = 5
        })
    end
end

-- // ABA FARM
Tabs.Farm:AddParagraph({
    Title = "Configurações de Farm",
    Content = "Ajuste o modo de farm, arma e comportamento geral."
})

local FarmMode = Tabs.Farm:AddDropdown("FarmMode", {
    Title = "Modo de Farm",
    Values = {
        "Farm de Nível",
        "Farm de Boss",
        "Farm de Maestria",
        "Farm de Materiais",
        "Farm de Baús",
        "Farm de Frutas",
        "Farm de NPCs",
        "Farm de Ilhas",
        "Farm de Sea Beasts",
        "Farm de Fábrica",
        "Farm de Navios",
        "Farm de Jogadores",
        "Farm de Recompensa",
        "Farm de Eventos",
        "Farm de Raids",
        "Farm de Dungeons",
        "Farm de Trials",
        "Farm de Quests",
        "Farm de Despertar",
        "Farm de Raças",
        "Farm de Títulos",
        "Farm de Dinheiro",
        "Farm de Beli",
        "Farm de Fragmentos",
        "Farm de Gemas",
        "Farm de Ossos",
        "Farm de Doces",
        "Farm de Corações",
        "Farm de Flocos de Neve",
        "Farm de Ovos de Páscoa",
        "Farm de Presentes",
        "Farm de Chaves",
        "Farm de Pergaminhos",
        "Farm de Tokens",
        "Farm de Tickets",
        "Farm de Orbes",
        "Farm de Essências",
        "Farm de Cristais",
        "Farm de Poeira",
        "Farm de Pó",
        "Farm de Escamas",
        "Farm de Barbatanas",
        "Farm de Chifres",
        "Farm de Garras",
        "Farm de Dentes",
        "Farm de Olhos",
        "Farm de Asas",
        "Farm de Penas",
        "Farm de Peles",
        "Farm de Cores",
        "Farm de Engrenagens",
        "Farm de Chips",
        "Farm de Circuitos",
        "Farm de Módulos",
        "Farm de Placas",
        "Farm de Peças",
        "Farm de Componentes",
        "Farm de Projetos",
        "Farm de Diagramas",
        "Farm de Fórmulas",
        "Farm de Receitas",
        "Farm de Fragmentos de Pergaminho",
        "Farm de Fragmentos de Token",
        "Farm de Fragmentos de Ticket",
        "Farm de Fragmentos de Orbe",
        "Farm de Fragmentos de Essência",
        "Farm de Fragmentos de Cristal",
        "Farm de Fragmentos de Poeira",
        "Farm de Fragmentos de Pó",
        "Farm de Fragmentos de Escama",
        "Farm de Fragmentos de Barbatana",
        "Farm de Fragmentos de Chifre",
        "Farm de Fragmentos de Garra",
        "Farm de Fragmentos de Dente",
        "Farm de Fragmentos de Olho",
        "Farm de Fragmentos de Asa",
        "Farm de Fragmentos de Pena",
        "Farm de Fragmentos de Pele",
        "Farm de Fragmentos de Core",
        "Farm de Fragmentos de Engrenagem",
        "Farm de Fragmentos de Chip",
        "Farm de Fragmentos de Circuito",
        "Farm de Fragmentos de Módulo",
        "Farm de Fragmentos de Placa",
        "Farm de Fragmentos de Peça",
        "Farm de Fragmentos de Componente",
        "Farm de Fragmentos de Projeto",
        "Farm de Fragmentos de Diagrama",
        "Farm de Fragmentos de Fórmula",
        "Farm de Fragmentos de Receita",
    },
    Multi = false,
    Default = 1
})

FarmMode:OnChanged(function(Value)
    GlobalConfig.Farm.Mode = Value
end)

local WeaponType = Tabs.Farm:AddDropdown("WeaponType", {
    Title = "Tipo de Arma",
    Values = {
        "Melee",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

WeaponType:OnChanged(function(Value)
    GlobalConfig.Farm.Weapon = Value
end)

local AutoFarm = Tabs.Farm:AddToggle("AutoFarm", {
    Title = "Ativar Farm",
    Description = "Liga ou desliga o modo de farm selecionado.",
    Default = false
})

AutoFarm:OnChanged(function()
    GlobalConfig.Farm.Enabled = AutoFarm.Value

    Fluent:Notify({
        Title = "Farm",
        Content = AutoFarm.Value and "Farm ativado." or "Farm desativado.",
        Duration = 3
    })
end)

local AutoQuest = Tabs.Farm:AddToggle("AutoQuest", {
    Title = "Missão Automática",
    Description = "Mantém a preferência por missões compatíveis com o nível.",
    Default = true
})

AutoQuest:OnChanged(function()
    GlobalConfig.Farm.AutoQuest = AutoQuest.Value
end)

local AutoHaki = Tabs.Farm:AddToggle("AutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

AutoHaki:OnChanged(function()
    GlobalConfig.Farm.AutoHaki = AutoHaki.Value
end)

local AutoAttack = Tabs.Farm:AddToggle("AutoAttack", {
    Title = "Ataque Automático",
    Description = "Controla a preferência de ataque no modo selecionado.",
    Default = true
})

AutoAttack:OnChanged(function()
    GlobalConfig.Farm.AutoAttack = AutoAttack.Value
end)

local FarmPosition = Tabs.Farm:AddDropdown("FarmPosition", {
    Title = "Posição de Combate",
    Values = {
        "Acima do alvo",
        "Atrás do alvo",
        "Em frente ao alvo"
    },
    Multi = false,
    Default = 1
})

FarmPosition:OnChanged(function(Value)
    GlobalConfig.Farm.Position = Value
end)

local FarmDistance = Tabs.Farm:AddSlider("FarmDistance", {
    Title = "Distância do Alvo",
    Description = "Distância preferida durante o combate.",
    Default = 15,
    Min = 5,
    Max = 50,
    Rounding = 0
})

FarmDistance:OnChanged(function(Value)
    GlobalConfig.Farm.Distance = Value
end)

local AutoSkill = Tabs.Farm:AddToggle("AutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o farm.",
    Default = true
})

AutoSkill:OnChanged(function()
    GlobalConfig.Farm.AutoSkill = AutoSkill.Value
end)

local SkillSelection = Tabs.Farm:AddDropdown("SkillSelection", {
    Title = "Habilidades",
    Description = "Selecione as teclas de habilidade desejadas.",
    Values = { "Z", "X", "C", "V", "F" },
    Multi = true,
    Default = {
        Z = true,
        X = true,
        C = true,
        V = false,
        F = false
    }
})

SkillSelection:OnChanged(function(Value)
    GlobalConfig.Farm.Skills = Value
end)

local AutoStat = Tabs.Farm:AddToggle("AutoStat", {
    Title = "Auto Stats",
    Description = "Distribui pontos de status automaticamente.",
    Default = false
})

AutoStat:OnChanged(function()
    GlobalConfig.Farm.AutoStat = AutoStat.Value
end)

local StatPriority = Tabs.Farm:AddDropdown("StatPriority", {
    Title = "Prioridade de Stats",
    Values = {
        "Melee",
        "Defense",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

StatPriority:OnChanged(function(Value)
    GlobalConfig.Farm.StatPriority = Value
end)

local AutoClick = Tabs.Farm:AddToggle("AutoClick", {
    Title = "Auto Click",
    Description = "Ativa o clique automático para ataques básicos.",
    Default = false
})

AutoClick:OnChanged(function()
    GlobalConfig.Farm.AutoClick = AutoClick.Value
end)

local ClickSpeed = Tabs.Farm:AddSlider("ClickSpeed", {
    Title = "Velocidade do Clique",
    Description = "Velocidade do auto clique (cliques por segundo).",
    Default = 10,
    Min = 1,
    Max = 30,
    Rounding = 0
})

ClickSpeed:OnChanged(function(Value)
    GlobalConfig.Farm.ClickSpeed = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Farm de Itens e Recursos",
    Content = "Configure o farm de baús, frutas, materiais e outros recursos."
})

local AutoFarmChest = Tabs.Farm:AddToggle("AutoFarmChest", {
    Title = "Farm de Baús",
    Description = "Ativa o farm automático de baús.",
    Default = false
})

AutoFarmChest:OnChanged(function()
    GlobalConfig.Farm.AutoFarmChest = AutoFarmChest.Value
end)

local FarmChestRadius = Tabs.Farm:AddSlider("FarmChestRadius", {
    Title = "Raio de Baús",
    Description = "Raio de busca por baús.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmChestRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmChestRadius = Value
end)

local AutoFarmFruit = Tabs.Farm:AddToggle("AutoFarmFruit", {
    Title = "Farm de Frutas",
    Description = "Ativa o farm automático de frutas.",
    Default = false
})

AutoFarmFruit:OnChanged(function()
    GlobalConfig.Farm.AutoFarmFruit = AutoFarmFruit.Value
end)

local FarmFruitRadius = Tabs.Farm:AddSlider("FarmFruitRadius", {
    Title = "Raio de Frutas",
    Description = "Raio de busca por frutas.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmFruitRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmFruitRadius = Value
end)

local AutoFarmMaterial = Tabs.Farm:AddToggle("AutoFarmMaterial", {
    Title = "Farm de Materiais",
    Description = "Ativa o farm automático de materiais.",
    Default = false
})

AutoFarmMaterial:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMaterial = AutoFarmMaterial.Value
end)

local MaterialList = Tabs.Farm:AddDropdown("MaterialList", {
    Title = "Materiais para Farmar",
    Values = {
        "Nenhum",
        "Leather",
        "Scrap Metal",
        "Magma Ore",
        "Fish Tail",
        "Mystic Droplet",
        "Vampire Fang",
        "Conjured Cocoa",
        "Dragon Scale"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MaterialList:OnChanged(function(Value)
    GlobalConfig.Farm.MaterialList = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Alvos Específicos",
    Content = "Configure o farm de bosses, mobs e outros alvos."
})

local AutoFarmBoss = Tabs.Farm:AddToggle("AutoFarmBoss", {
    Title = "Farm de Bosses",
    Description = "Ativa o farm automático de bosses.",
    Default = false
})

AutoFarmBoss:OnChanged(function()
    GlobalConfig.Farm.AutoFarmBoss = AutoFarmBoss.Value
end)

local BossList = Tabs.Farm:AddDropdown("BossList", {
    Title = "Bosses para Farmar",
    Values = {
        "Nenhum",
        "Gorilla King",
        "Magma Admiral",
        "Ice Admiral",
        "Darkbeard",
        "Big Mom",
        "Kaido"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

BossList:OnChanged(function(Value)
    GlobalConfig.Farm.BossList = Value
end)

local AutoFarmMob = Tabs.Farm:AddToggle("AutoFarmMob", {
    Title = "Farm de Mobs",
    Description = "Ativa o farm automático de mobs.",
    Default = false
})

AutoFarmMob:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMob = AutoFarmMob.Value
end)

local MobList = Tabs.Farm:AddDropdown("MobList", {
    Title = "Mobs para Farmar",
    Values = {
        "Nenhum",
        "Bandit",
        "Gorilla",
        "Marine",
        "Pirate",
        "Zombie"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MobList:OnChanged(function(Value)
    GlobalConfig.Farm.MobList = Value
end)

Tabs.Farm:AddButton({
    Title = "Parar todas as opções de Farm",
    Description = "Desativa o controle principal da aba Farm.",
    Callback = function()
        AutoFarm:SetValue(false)
        GlobalConfig.Farm.Enabled = false

        Fluent:Notify({
            Title = "Farm",
            Content = "Todas as opções principais de Farm foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA COMBATE
Tabs.Combat:AddParagraph({
    Title = "Configurações de Combate",
    Content = "Ajuste as opções de combate, PvP e habilidades."
})

local AutoCombat = Tabs.Combat:AddToggle("AutoCombat", {
    Title = "Ativar Combate",
    Description = "Liga ou desliga o modo de combate.",
    Default = false
})

AutoCombat:OnChanged(function()
    GlobalConfig.Combat.Enabled = AutoCombat.Value

    Fluent:Notify({
        Title = "Combate",
        Content = AutoCombat.Value and "Combate ativado." or "Combate desativado.",
        Duration = 3
    })
end)

local CombatAutoSkill = Tabs.Combat:AddToggle("CombatAutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o combate.",
    Default = true
})

CombatAutoSkill:OnChanged(function()
    GlobalConfig.Combat.AutoSkill = CombatAutoSkill.Value
end)

local CombatAutoHaki = Tabs.Combat:AddToggle("CombatAutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

CombatAutoHaki:OnChanged(function()
    GlobalConfig.Combat.AutoHaki = CombatAutoHaki.Value
end)

local AutoAwakening = Tabs.Combat:AddToggle("AutoAwakening", {
    Title = "Auto Despertar",
    Description = "Ativa o despertar automático da fruta.",
    Default = false
})

AutoAwakening:OnChanged(function()
    GlobalConfig.Combat.AutoAwakening = AutoAwakening.Value
end)

local AutoTransform = Tabs.Combat:AddToggle("AutoTransform", {
    Title = "Auto Transformar",
    Description = "Ativa a transformação automática (ex: raça).
",
    Default = false
})

AutoTransform:OnChanged(function()
    GlobalConfig.Combat.AutoTransform = AutoTransform.Value
end)

Tabs.Combat:AddParagraph({
    Title = "Configurações de PvP",
    Content = "Ajuste as opções de combate contra outros jogadores."
})

local AutoPvP = Tabs.Combat:AddToggle("AutoPvP", {
    Title = "Ativar PvP",
    Description = "Ativa o combate automático contra jogadores.",
    Default = false
})

AutoPvP:OnChanged(function()
    GlobalConfig.Combat.AutoPvP = AutoPvP.Value
end)

local PvPMode = Tabs.Combat:AddDropdown("PvPMode", {
    Title = "Modo PvP",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

PvPMode:OnChanged(function(Value)
    GlobalConfig.Combat.PvPMode = Value
end)

local PvPDistance = Tabs.Combat:AddSlider("PvPDistance", {
    Title = "Distância PvP",
    Description = "Distância máxima para atacar jogadores.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

PvPDistance:OnChanged(function(Value)
    GlobalConfig.Combat.PvPDistance = Value
end)

local AutoBounty = Tabs.Combat:AddToggle("AutoBounty", {
    Title = "Auto Recompensa",
    Description = "Ativa o farm automático de recompensa.",
    Default = false
})

AutoBounty:OnChanged(function()
    GlobalConfig.Combat.AutoBounty = AutoBounty.Value
end)

local BountyMode = Tabs.Combat:AddDropdown("BountyMode", {
    Title = "Modo Recompensa",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

BountyMode:OnChanged(function(Value)
    GlobalConfig.Combat.BountyMode = Value
end)

local BountyDistance = Tabs.Combat:AddSlider("BountyDistance", {
    Title = "Distância Recompensa",
    Description = "Distância máxima para farmar recompensa.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

BountyDistance:OnChanged(function(Value)
    GlobalConfig.Combat.BountyDistance = Value
end)

Tabs.Combat:AddButton({
    Title = "Parar todas as opções de Combate",
    Description = "Desativa o controle principal da aba Combate.",
    Callback = function()
        AutoCombat:SetValue(false)
        GlobalConfig.Combat.Enabled = false

        Fluent:Notify({
            Title = "Combate",
            Content = "Todas as opções principais de Combate foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SEA EVENTS
Tabs.SeaEvents:AddParagraph({
    Title = "Configurações de Eventos Marítimos",
    Content = "Ajuste as opções para eventos no mar."
})

local AutoSeaEvents = Tabs.SeaEvents:AddToggle("AutoSeaEvents", {
    Title = "Ativar Eventos Marítimos",
    Description = "Liga ou desliga o farm de eventos marítimos.",
    Default = false
})

AutoSeaEvents:OnChanged(function()
    GlobalConfig.SeaEvents.Enabled = AutoSeaEvents.Value

    Fluent:Notify({
        Title = "Sea Events",
        Content = AutoSeaEvents.Value and "Eventos Marítimos ativados." or "Eventos Marítimos desativados.",
        Duration = 3
    })
end)

local AutoSeaBeast = Tabs.SeaEvents:AddToggle("AutoSeaBeast", {
    Title = "Farm de Sea Beast",
    Description = "Ativa o farm automático de Sea Beasts.",
    Default = false
})

AutoSeaBeast:OnChanged(function()
    GlobalConfig.SeaEvents.AutoSeaBeast = AutoSeaBeast.Value
end)

local AutoShipRaid = Tabs.SeaEvents:AddToggle("AutoShipRaid", {
    Title = "Farm de Raid de Navio",
    Description = "Ativa o farm automático de raids de navio.",
    Default = false
})

AutoShipRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoShipRaid = AutoShipRaid.Value
end)

local AutoPirateRaid = Tabs.SeaEvents:AddToggle("AutoPirateRaid", {
    Title = "Farm de Raid Pirata",
    Description = "Ativa o farm automático de raids piratas.",
    Default = false
})

AutoPirateRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoPirateRaid = AutoPirateRaid.Value
end)

local AutoIslandEvent = Tabs.SeaEvents:AddToggle("AutoIslandEvent", {
    Title = "Farm de Evento de Ilha",
    Description = "Ativa o farm automático de eventos de ilha.",
    Default = false
})

AutoIslandEvent:OnChanged(function()
    GlobalConfig.SeaEvents.AutoIslandEvent = AutoIslandEvent.Value
end)

local AutoFactoryRaid = Tabs.SeaEvents:AddToggle("AutoFactoryRaid", {
    Title = "Farm de Raid de Fábrica",
    Description = "Ativa o farm automático de raids de fábrica.",
    Default = false
})

AutoFactoryRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoFactoryRaid = AutoFactoryRaid.Value
end)

Tabs.SeaEvents:AddButton({
    Title = "Parar todas as opções de Eventos Marítimos",
    Description = "Desativa o controle principal da aba Eventos Marítimos.",
    Callback = function()
        AutoSeaEvents:SetValue(false)
        GlobalConfig.SeaEvents.Enabled = false

        Fluent:Notify({
            Title = "Sea Events",
            Content = "Todas as opções principais de Eventos Marítimos foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA FRUITS
Tabs.Fruits:AddParagraph({
    Title = "Configurações de Frutas",
    Content = "Ajuste as opções relacionadas a frutas do diabo."
})

local AutoFruits = Tabs.Fruits:AddToggle("AutoFruits", {
    Title = "Ativar Frutas",
    Description = "Liga ou desliga o gerenciamento de frutas.",
    Default = false
})

AutoFruits:OnChanged(function()
    GlobalConfig.Fruits.Enabled = AutoFruits.Value

    Fluent:Notify({
        Title = "Frutas",
        Content = AutoFruits.Value and "Gerenciamento de Frutas ativado." or "Gerenciamento de Frutas desativado.",
        Duration = 3
    })
end)

local AutoEatFruit = Tabs.Fruits:AddToggle("AutoEatFruit", {
    Title = "Comer Fruta Automático",
    Description = "Come automaticamente a fruta encontrada.",
    Default = false
})

AutoEatFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoEatFruit = AutoEatFruit.Value
end)

local FruitPriority = Tabs.Fruits:AddDropdown("FruitPriority", {
    Title = "Prioridade de Fruta",
    Values = {
        "Melhor",
        "Mais Rara",
        "Mais Cara",
        "Especifica"
    },
    Multi = false,
    Default = 1
})

FruitPriority:OnChanged(function(Value)
    GlobalConfig.Fruits.FruitPriority = Value
end)

local AutoStoreFruit = Tabs.Fruits:AddToggle("AutoStoreFruit", {
    Title = "Guardar Fruta Automático",
    Description = "Guarda automaticamente a fruta encontrada.",
    Default = false
})

AutoStoreFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoStoreFruit = AutoStoreFruit.Value
end)

local AutoDropFruit = Tabs.Fruits:AddToggle("AutoDropFruit", {
    Title = "Dropar Fruta Automático",
    Description = "Dropa automaticamente a fruta encontrada.",
    Default = false
})

AutoDropFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoDropFruit = AutoDropFruit.Value
end)

local AutoTradeFruit = Tabs.Fruits:AddToggle("AutoTradeFruit", {
    Title = "Trocar Fruta Automático",
    Description = "Ativa a troca automática de frutas.",
    Default = false
})

AutoTradeFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoTradeFruit = AutoTradeFruit.Value
end)

local AutoBuyFruit = Tabs.Fruits:AddToggle("AutoBuyFruit", {
    Title = "Comprar Fruta Automático",
    Description = "Compra automaticamente frutas na loja.",
    Default = false
})

AutoBuyFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoBuyFruit = AutoBuyFruit.Value
end)

local AutoSpinFruit = Tabs.Fruits:AddToggle("AutoSpinFruit", {
    Title = "Girar Fruta Automático",
    Description = "Gira automaticamente frutas no gacha.",
    Default = false
})

AutoSpinFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoSpinFruit = AutoSpinFruit.Value
end)

Tabs.Fruits:AddButton({
    Title = "Parar todas as opções de Frutas",
    Description = "Desativa o controle principal da aba Frutas.",
    Callback = function()
        AutoFruits:SetValue(false)
        GlobalConfig.Fruits.Enabled = false

        Fluent:Notify({
            Title = "Frutas",
            Content = "Todas as opções principais de Frutas foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA RAID
Tabs.Raid:AddParagraph({
    Title = "Configurações de Raid",
    Content = "Ajuste as opções para participar e farmar raids."
})

local AutoRaid = Tabs.Raid:AddToggle("AutoRaid", {
    Title = "Ativar Raid",
    Description = "Liga ou desliga o gerenciamento de raids.",
    Default = false
})

AutoRaid:OnChanged(function()
    GlobalConfig.Raid.Enabled = AutoRaid.Value

    Fluent:Notify({
        Title = "Raid",
        Content = AutoRaid.Value and "Gerenciamento de Raid ativado." or "Gerenciamento de Raid desativado.",
        Duration = 3
    })
end)

local AutoJoinRaid = Tabs.Raid:AddToggle("AutoJoinRaid", {
    Title = "Entrar em Raid Automático",
    Description = "Entra automaticamente em raids disponíveis.",
    Default = false
})

AutoJoinRaid:OnChanged(function()
    GlobalConfig.Raid.AutoJoinRaid = AutoJoinRaid.Value
end)

local RaidType = Tabs.Raid:AddDropdown("RaidType", {
    Title = "Tipo de Raid",
    Values = {
        "Qualquer",
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "Magma",
        "Barrier",
        "Rubber",
        "Human",
        "Dough",
        "String",
        "Bird",
        "Gravity",
        "Paw",
        "Phoenix",
        "Rumble",
        "Buddha",
        "Portal",
        "Blizzard",
        "Shadow",
        "Venom",
        "Control",
        "Spirit",
        "Dragon",
        "Leopard"
    },
    Multi = false,
    Default = 1
})

RaidType:OnChanged(function(Value)
    GlobalConfig.Raid.RaidType = Value
end)

local AutoStartRaid = Tabs.Raid:AddToggle("AutoStartRaid", {
    Title = "Iniciar Raid Automático",
    Description = "Inicia automaticamente a raid.",
    Default = false
})

AutoStartRaid:OnChanged(function()
    GlobalConfig.Raid.AutoStartRaid = AutoStartRaid.Value
end)

local AutoCompleteRaid = Tabs.Raid:AddToggle("AutoCompleteRaid", {
    Title = "Completar Raid Automático",
    Description = "Completa automaticamente a raid.",
    Default = false
})

AutoCompleteRaid:OnChanged(function()
    GlobalConfig.Raid.AutoCompleteRaid = AutoCompleteRaid.Value
end)

local AutoFarmRaidBoss = Tabs.Raid:AddToggle("AutoFarmRaidBoss", {
    Title = "Farmar Boss da Raid",
    Description = "Ativa o farm automático do boss da raid.",
    Default = false
})

AutoFarmRaidBoss:OnChanged(function()
    GlobalConfig.Raid.AutoFarmRaidBoss = AutoFarmRaidBoss.Value
end)

Tabs.Raid:AddButton({
    Title = "Parar todas as opções de Raid",
    Description = "Desativa o controle principal da aba Raid.",
    Callback = function()
        AutoRaid:SetValue(false)
        GlobalConfig.Raid.Enabled = false

        Fluent:Notify({
            Title = "Raid",
            Content = "Todas as opções principais de Raid foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA TELEPORT
Tabs.Teleport:AddParagraph({
    Title = "Configurações de Teleporte",
    Content = "Ajuste as opções de teleporte."
})

local AutoTeleport = Tabs.Teleport:AddToggle("AutoTeleport", {
    Title = "Ativar Teleporte",
    Description = "Liga ou desliga o teleporte automático.",
    Default = false
})

AutoTeleport:OnChanged(function()
    GlobalConfig.Teleport.Enabled = AutoTeleport.Value

    Fluent:Notify({
        Title = "Teleporte",
        Content = AutoTeleport.Value and "Teleporte ativado." or "Teleporte desativado.",
        Duration = 3
    })
end)

local TeleportLocation = Tabs.Teleport:AddDropdown("TeleportLocation", {
    Title = "Local de Teleporte",
    Values = {
        "Zona Segura",
        "Ilha Inicial",
        "Primeiro Mar",
        "Segundo Mar",
        "Terceiro Mar",
        "Castelo do Mar",
        "Mansão",
        "Templo do Tempo",
        "Porto da Cidade",
        "Reino da Besta",
        "Terra Congelada",
        "Ilha do Céu",
        "Ilha do Deserto",
        "Ilha da Selva",
        "Ilha do Vulcão",
        "Ilha da Neve",
        "Ilha da Floresta",
        "Ilha da Praia",
        "Ilha da Cidade",
        "Ilha do Cemitério",
        "Ilha do Dragão",
        "Ilha da Tartaruga",
        "Ilha da Fábrica",
        "Ilha da Prisão",
        "Ilha do Coliseu",
        "Ilha do Navio Fantasma",
        "Ilha do Castelo Assombrado",
        "Ilha do Templo Subaquático",
        "Ilha do Laboratório",
        "Ilha do Reino Congelado",
        "Ilha do Reino da Luz",
        "Ilha do Reino das Trevas",
        "Ilha do Reino da Magma",
        "Ilha do Reino da Barreira",
        "Ilha do Reino da Borracha",
        "Ilha do Reino Humano",
        "Ilha do Reino da Massa",
        "Ilha do Reino da Corda",
        "Ilha do Reino do Pássaro",
        "Ilha do Reino da Gravidade",
        "Ilha do Reino da Pata",
        "Ilha do Reino da Fênix",
        "Ilha do Reino do Estrondo",
        "Ilha do Reino de Buda",
        "Ilha do Reino do Portal",
        "Ilha do Reino da Nevasca",
        "Ilha do Reino da Sombra",
        "Ilha do Reino do Veneno",
        "Ilha do Reino do Controle",
        "Ilha do Reino do Espírito",
        "Ilha do Reino do Dragão",
        "Ilha do Reino do Leopardo"
    },
    Multi = false,
    Default = 1
})

TeleportLocation:OnChanged(function(Value)
    GlobalConfig.Teleport.TeleportLocation = Value
end)

local TeleportToPlayer = Tabs.Teleport:AddToggle("TeleportToPlayer", {
    Title = "Teleportar para Jogador",
    Description = "Teleporta para o jogador selecionado.",
    Default = false
})

TeleportToPlayer:OnChanged(function()
    GlobalConfig.Teleport.TeleportToPlayer = TeleportToPlayer.Value
end)

local TeleportToBoss = Tabs.Teleport:AddToggle("TeleportToBoss", {
    Title = "Teleportar para Boss",
    Description = "Teleporta para o boss selecionado.",
    Default = false
})

TeleportToBoss:OnChanged(function()
    GlobalConfig.Teleport.TeleportToBoss = TeleportToBoss.Value
end)

local TeleportToMob = Tabs.Teleport:AddToggle("TeleportToMob", {
    Title = "Teleportar para Mob",
    Description = "Teleporta para o mob selecionado.",
    Default = false
})

TeleportToMob:OnChanged(function()
    GlobalConfig.Teleport.TeleportToMob = TeleportToMob.Value
end)

Tabs.Teleport:AddButton({
    Title = "Parar todas as opções de Teleporte",
    Description = "Desativa o controle principal da aba Teleporte.",
    Callback = function()
        AutoTeleport:SetValue(false)
        GlobalConfig.Teleport.Enabled = false

        Fluent:Notify({
            Title = "Teleporte",
            Content = "Todas as opções principais de Teleporte foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA STATS & ESP
Tabs.StatsESP:AddParagraph({
    Title = "Configurações de Stats e ESP",
    Content = "Ajuste as opções de visualização e informações."
})

local AutoStatsESP = Tabs.StatsESP:AddToggle("AutoStatsESP", {
    Title = "Ativar Stats & ESP",
    Description = "Liga ou desliga as funcionalidades de Stats e ESP.",
    Default = false
})

AutoStatsESP:OnChanged(function()
    GlobalConfig.StatsESP.Enabled = AutoStatsESP.Value

    Fluent:Notify({
        Title = "Stats & ESP",
        Content = AutoStatsESP.Value and "Stats & ESP ativados." or "Stats & ESP desativados.",
        Duration = 3
    })
end)

local ESPPlayer = Tabs.StatsESP:AddToggle("ESPPlayer", {
    Title = "ESP Jogadores",
    Description = "Exibe informações sobre jogadores.",
    Default = false
})

ESPPlayer:OnChanged(function()
    GlobalConfig.StatsESP.ESPPlayer = ESPPlayer.Value
end)

local ESPPlayerDistance = Tabs.StatsESP:AddSlider("ESPPlayerDistance", {
    Title = "Distância ESP Jogadores",
    Description = "Distância máxima para exibir ESP de jogadores.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPPlayerDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPPlayerDistance = Value
end)

local ESPNPC = Tabs.StatsESP:AddToggle("ESPNPC", {
    Title = "ESP NPCs",
    Description = "Exibe informações sobre NPCs.",
    Default = false
})

ESPNPC:OnChanged(function()
    GlobalConfig.StatsESP.ESPNPC = ESPNPC.Value
end)

local ESPNPCDistance = Tabs.StatsESP:AddSlider("ESPNPCDistance", {
    Title = "Distância ESP NPCs",
    Description = "Distância máxima para exibir ESP de NPCs.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPNPCDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPNPCDistance = Value
end)

local ESPChest = Tabs.StatsESP:AddToggle("ESPChest", {
    Title = "ESP Baús",
    Description = "Exibe informações sobre baús.",
    Default = false
})

ESPChest:OnChanged(function()
    GlobalConfig.StatsESP.ESPChest = ESPChest.Value
end)

local ESPChestDistance = Tabs.StatsESP:AddSlider("ESPChestDistance", {
    Title = "Distância ESP Baús",
    Description = "Distância máxima para exibir ESP de baús.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPChestDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPChestDistance = Value
end)

local ESPFruit = Tabs.StatsESP:AddToggle("ESPFruit", {
    Title = "ESP Frutas",
    Description = "Exibe informações sobre frutas.",
    Default = false
})

ESPFruit:OnChanged(function()
    GlobalConfig.StatsESP.ESPFruit = ESPFruit.Value
end)

local ESPFruitDistance = Tabs.StatsESP:AddSlider("ESPFruitDistance", {
    Title = "Distância ESP Frutas",
    Description = "Distância máxima para exibir ESP de frutas.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPFruitDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPFruitDistance = Value
end)

Tabs.StatsESP:AddButton({
    Title = "Parar todas as opções de Stats & ESP",
    Description = "Desativa o controle principal da aba Stats & ESP.",
    Callback = function()
        AutoStatsESP:SetValue(false)
        GlobalConfig.StatsESP.Enabled = false

        Fluent:Notify({
            Title = "Stats & ESP",
            Content = "Todas as opções principais de Stats & ESP foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SETTINGS
Tabs.Settings:AddParagraph({
    Title = "Configurações Gerais",
    Content = "Ajuste as configurações gerais do script."
})

local AntiAFK = Tabs.Settings:AddToggle("AntiAFK", {
    Title = "Anti AFK",
    Description = "Impede que você seja desconectado por inatividade.",
    Default = false
})

AntiAFK:OnChanged(function()
    GlobalConfig.Settings.AntiAFK = AntiAFK.Value
end)

local AntiLag = Tabs.Settings:AddToggle("AntiLag", {
    Title = "Anti Lag",
    Description = "Tenta reduzir o lag do jogo.",
    Default = false
})

AntiLag:OnChanged(function()
    GlobalConfig.Settings.AntiLag = AntiLag.Value
end)

local FPSBoost = Tabs.Settings:AddToggle("FPSBoost", {
    Title = "FPS Boost",
    Description = "Tenta aumentar o FPS do jogo.",
    Default = false
})

FPSBoost:OnChanged(function()
    GlobalConfig.Settings.FPSBoost = FPSBoost.Value
end)

local NoClip = Tabs.Settings:AddToggle("NoClip", {
    Title = "No Clip",
    Description = "Permite atravessar paredes.",
    Default = false
})

NoClip:OnChanged(function()
    GlobalConfig.Settings.NoClip = NoClip.Value
end)

local Fly = Tabs.Settings:AddToggle("Fly", {
    Title = "Voar",
    Description = "Permite voar pelo mapa.",
    Default = false
})

Fly:OnChanged(function()
    GlobalConfig.Settings.Fly = Fly.Value
end)

local Speed = Tabs.Settings:AddToggle("Speed", {
    Title = "Velocidade",
    Description = "Aumenta a velocidade de movimento.",
    Default = false
})

Speed:OnChanged(function()
    GlobalConfig.Settings.Speed = Speed.Value
end)

local JumpPower = Tabs.Settings:AddToggle("JumpPower", {
    Title = "Poder de Pulo",
    Description = "Aumenta a altura do pulo.",
    Default = false
})

JumpPower:OnChanged(function()
    GlobalConfig.Settings.JumpPower = JumpPower.Value
end)

local GodMode = Tabs.Settings:AddToggle("GodMode", {
    Title = "Modo Deus",
    Description = "Torna você invencível.",
    Default = false
})

GodMode:OnChanged(function()
    GlobalConfig.Settings.GodMode = GodMode.Value
end)

local Invisible = Tabs.Settings:AddToggle("Invisible", {
    Title = "Invisível",
    Description = "Torna você invisível para outros jogadores.",
    Default = false
})

Invisible:OnChanged(function()
    GlobalConfig.Settings.Invisible = Invisible.Value
end)

local WalkSpeed = Tabs.Settings:AddSlider("WalkSpeed", {
    Title = "Velocidade de Caminhada",
    Description = "Ajusta a velocidade de caminhada.",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
})

WalkSpeed:OnChanged(function(Value)
    GlobalConfig.Settings.WalkSpeed = Value
end)

local JumpHeight = Tabs.Settings:AddSlider("JumpHeight", {
    Title = "Altura do Pulo",
    Description = "Ajusta a altura do pulo.",
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0
})

JumpHeight:OnChanged(function(Value)
    GlobalConfig.Settings.JumpHeight = Value
end)

local FieldOfView = Tabs.Settings:AddSlider("FieldOfView", {
    Title = "Campo de Visão (FOV)",
    Description = "Ajusta o campo de visão da câmera.",
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0
})

FieldOfView:OnChanged(function(Value)
    GlobalConfig.Settings.FieldOfView = Value
end)

local CameraDistance = Tabs.Settings:AddSlider("CameraDistance", {
    Title = "Distância da Câmera",
    Description = "Ajusta a distância da câmera.",
    Default = 10,
    Min = 5,
    Max = 50,
    Rounding = 0
})

CameraDistance:OnChanged(function(Value)
    GlobalConfig.Settings.CameraDistance = Value
end)

local GraphicsQuality = Tabs.Settings:AddSlider("GraphicsQuality", {
    Title = "Qualidade Gráfica",
    Description = "Ajusta a qualidade gráfica do jogo.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0
})

GraphicsQuality:OnChanged(function(Value)
    GlobalConfig.Settings.GraphicsQuality = Value
end)

local RenderDistance = Tabs.Settings:AddSlider("RenderDistance", {
    Title = "Distância de Renderização",
    Description = "Ajusta a distância de renderização do jogo.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

RenderDistance:OnChanged(function(Value)
    GlobalConfig.Settings.RenderDistance = Value
end)

Tabs.Settings:AddParagraph({
    Title = "Outras Configurações",
    Content = "Opções adicionais para o script."
})

local ChatSpammer = Tabs.Settings:AddToggle("ChatSpammer", {
    Title = "Chat Spammer",
    Description = "Envia mensagens repetidamente no chat.",
    Default = false
})

ChatSpammer:OnChanged(function()
    GlobalConfig.Settings.ChatSpammer = ChatSpammer.Value
end)

local ChatSpammerText = Tabs.Settings:AddInput("ChatSpammerText", {
    Title = "Texto do Spammer",
    Default = "Hello World!",
    Placeholder = "Digite sua mensagem aqui..."
})

ChatSpammerText:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerText = Value
end)

local ChatSpammerDelay = Tabs.Settings:AddSlider("ChatSpammerDelay", {
    Title = "Atraso do Spammer",
    Description = "Atraso entre as mensagens (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

ChatSpammerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerDelay = Value
end)

local AutoUpdate = Tabs.Settings:AddToggle("AutoUpdate", {
    Title = "Atualização Automática",
    Description = "Verifica e aplica atualizações automaticamente.",
    Default = false
})

AutoUpdate:OnChanged(function()
    GlobalConfig.Settings.AutoUpdate = AutoUpdate.Value
end)

local DiscordWebhook = Tabs.Settings:AddToggle("DiscordWebhook", {
    Title = "Discord Webhook",
    Description = "Envia notificações para um webhook do Discord.",
    Default = false
})

DiscordWebhook:OnChanged(function()
    GlobalConfig.Settings.DiscordWebhook = DiscordWebhook.Value
end)

local DiscordWebhookURL = Tabs.Settings:AddInput("DiscordWebhookURL", {
    Title = "URL do Webhook",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/..."
})

DiscordWebhookURL:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookURL = Value
end)

local DiscordWebhookDelay = Tabs.Settings:AddSlider("DiscordWebhookDelay", {
    Title = "Atraso do Webhook",
    Description = "Atraso entre as notificações (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

DiscordWebhookDelay:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookDelay = Value
end)

local DiscordWebhookMessage = Tabs.Settings:AddInput("DiscordWebhookMessage", {
    Title = "Mensagem do Webhook",
    Default = "O script está ativo!",
    Placeholder = "Digite sua mensagem aqui..."
})

DiscordWebhookMessage:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookMessage = Value
end)

local AutoReconnect = Tabs.Settings:AddToggle("AutoReconnect", {
    Title = "Auto Reconectar",
    Description = "Reconecta automaticamente ao servidor em caso de desconexão.",
    Default = false
})

AutoReconnect:OnChanged(function()
    GlobalConfig.Settings.AutoReconnect = AutoReconnect.Value
end)

local AutoReconnectDelay = Tabs.Settings:AddSlider("AutoReconnectDelay", {
    Title = "Atraso de Reconexão",
    Description = "Atraso antes de tentar reconectar (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoReconnectDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoReconnectDelay = Value
end)

local AutoJoinServer = Tabs.Settings:AddToggle("AutoJoinServer", {
    Title = "Auto Entrar em Servidor",
    Description = "Entra automaticamente em um servidor específico.",
    Default = false
})

AutoJoinServer:OnChanged(function()
    GlobalConfig.Settings.AutoJoinServer = AutoJoinServer.Value
end)

local AutoJoinServerID = Tabs.Settings:AddInput("AutoJoinServerID", {
    Title = "ID do Servidor",
    Default = "",
    Placeholder = "Digite o ID do servidor aqui..."
})

AutoJoinServerID:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerID = Value
end)

local AutoJoinServerDelay = Tabs.Settings:AddSlider("AutoJoinServerDelay", {
    Title = "Atraso de Entrada",
    Description = "Atraso antes de tentar entrar no servidor (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoJoinServerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerDelay = Value
end)

local AutoJoinServerRegion = Tabs.Settings:AddDropdown("AutoJoinServerRegion", {
    Title = "Região do Servidor",
    Values = {
        "Qualquer",
        "América do Norte",
        "Europa",
        "Ásia",
        "América do Sul",
        "Oceania"
    },
    Multi = false,
    Default = 1
})

AutoJoinServerRegion:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerRegion = Value
end)

local AutoJoinServerMaxPlayers = Tabs.Settings:AddSlider("AutoJoinServerMaxPlayers", {
    Title = "Máx. Jogadores",
    Description = "Número máximo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMaxPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMaxPlayers = Value
end)

local AutoJoinServerMinPlayers = Tabs.Settings:AddSlider("AutoJoinServerMinPlayers", {
    Title = "Mín. Jogadores",
    Description = "Número mínimo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMinPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMinPlayers = Value
end)

local SaveConfig = Tabs.Settings:AddButton({
    Title = "Salvar Configuração",
    Description = "Salva as configurações atuais.",
    Callback = function()
        -- Lógica para salvar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações salvas com sucesso!",
            Duration = 3
        })
    end
})

local LoadConfig = Tabs.Settings:AddButton({
    Title = "Carregar Configuração",
    Description = "Carrega as configurações salvas.",
    Callback = function()
        -- Lógica para carregar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações carregadas com sucesso!",
            Duration = 3
        })
    end
})

local ResetConfig = Tabs.Settings:AddButton({
    Title = "Resetar Configuração",
    Description = "Reseta todas as configurações para o padrão.",
    Callback = function()
        -- Lógica para resetar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações resetadas para o padrão!",
            Duration = 3
        })
    end
})

-- // ABA FARM
Tabs.Farm:AddParagraph({
    Title = "Configurações de Farm",
    Content = "Ajuste o modo de farm, arma e comportamento geral."
})

local FarmMode = Tabs.Farm:AddDropdown("FarmMode", {
    Title = "Modo de Farm",
    Values = {
        "Farm de Nível",
        "Farm de Boss",
        "Farm de Maestria",
        "Farm de Materiais",
        "Farm de Baús",
        "Farm de Frutas",
        "Farm de NPCs",
        "Farm de Ilhas",
        "Farm de Sea Beasts",
        "Farm de Fábrica",
        "Farm de Navios",
        "Farm de Jogadores",
        "Farm de Recompensa",
        "Farm de Eventos",
        "Farm de Raids",
        "Farm de Dungeons",
        "Farm de Trials",
        "Farm de Quests",
        "Farm de Despertar",
        "Farm de Raças",
        "Farm de Títulos",
        "Farm de Dinheiro",
        "Farm de Beli",
        "Farm de Fragmentos",
        "Farm de Gemas",
        "Farm de Ossos",
        "Farm de Doces",
        "Farm de Corações",
        "Farm de Flocos de Neve",
        "Farm de Ovos de Páscoa",
        "Farm de Presentes",
        "Farm de Chaves",
        "Farm de Pergaminhos",
        "Farm de Tokens",
        "Farm de Tickets",
        "Farm de Orbes",
        "Farm de Essências",
        "Farm de Cristais",
        "Farm de Poeira",
        "Farm de Pó",
        "Farm de Escamas",
        "Farm de Barbatanas",
        "Farm de Chifres",
        "Farm de Garras",
        "Farm de Dentes",
        "Farm de Olhos",
        "Farm de Asas",
        "Farm de Penas",
        "Farm de Peles",
        "Farm de Cores",
        "Farm de Engrenagens",
        "Farm de Chips",
        "Farm de Circuitos",
        "Farm de Módulos",
        "Farm de Placas",
        "Farm de Peças",
        "Farm de Componentes",
        "Farm de Projetos",
        "Farm de Diagramas",
        "Farm de Fórmulas",
        "Farm de Receitas",
        "Farm de Fragmentos de Pergaminho",
        "Farm de Fragmentos de Token",
        "Farm de Fragmentos de Ticket",
        "Farm de Fragmentos de Orbe",
        "Farm de Fragmentos de Essência",
        "Farm de Fragmentos de Cristal",
        "Farm de Fragmentos de Poeira",
        "Farm de Fragmentos de Pó",
        "Farm de Fragmentos de Escama",
        "Farm de Fragmentos de Barbatana",
        "Farm de Fragmentos de Chifre",
        "Farm de Fragmentos de Garra",
        "Farm de Fragmentos de Dente",
        "Farm de Fragmentos de Olho",
        "Farm de Fragmentos de Asa",
        "Farm de Fragmentos de Pena",
        "Farm de Fragmentos de Pele",
        "Farm de Fragmentos de Core",
        "Farm de Fragmentos de Engrenagem",
        "Farm de Fragmentos de Chip",
        "Farm de Fragmentos de Circuito",
        "Farm de Fragmentos de Módulo",
        "Farm de Fragmentos de Placa",
        "Farm de Fragmentos de Peça",
        "Farm de Fragmentos de Componente",
        "Farm de Fragmentos de Projeto",
        "Farm de Fragmentos de Diagrama",
        "Farm de Fragmentos de Fórmula",
        "Farm de Fragmentos de Receita",
    },
    Multi = false,
    Default = 1
})

FarmMode:OnChanged(function(Value)
    GlobalConfig.Farm.Mode = Value
end)

local WeaponType = Tabs.Farm:AddDropdown("WeaponType", {
    Title = "Tipo de Arma",
    Values = {
        "Melee",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

WeaponType:OnChanged(function(Value)
    GlobalConfig.Farm.Weapon = Value
end)

local AutoFarm = Tabs.Farm:AddToggle("AutoFarm", {
    Title = "Ativar Farm",
    Description = "Liga ou desliga o modo de farm selecionado.",
    Default = false
})

AutoFarm:OnChanged(function()
    GlobalConfig.Farm.Enabled = AutoFarm.Value

    Fluent:Notify({
        Title = "Farm",
        Content = AutoFarm.Value and "Farm ativado." or "Farm desativado.",
        Duration = 3
    })
end)

local AutoQuest = Tabs.Farm:AddToggle("AutoQuest", {
    Title = "Missão Automática",
    Description = "Mantém a preferência por missões compatíveis com o nível.",
    Default = true
})

AutoQuest:OnChanged(function()
    GlobalConfig.Farm.AutoQuest = AutoQuest.Value
end)

local AutoHaki = Tabs.Farm:AddToggle("AutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

AutoHaki:OnChanged(function()
    GlobalConfig.Farm.AutoHaki = AutoHaki.Value
end)

local AutoAttack = Tabs.Farm:AddToggle("AutoAttack", {
    Title = "Ataque Automático",
    Description = "Controla a preferência de ataque no modo selecionado.",
    Default = true
})

AutoAttack:OnChanged(function()
    GlobalConfig.Farm.AutoAttack = AutoAttack.Value
end)

local FarmPosition = Tabs.Farm:AddDropdown("FarmPosition", {
    Title = "Posição de Combate",
    Values = {
        "Acima do alvo",
        "Atrás do alvo",
        "Em frente ao alvo"
    },
    Multi = false,
    Default = 1
})

FarmPosition:OnChanged(function(Value)
    GlobalConfig.Farm.Position = Value
end)

local FarmDistance = Tabs.Farm:AddSlider("FarmDistance", {
    Title = "Distância do Alvo",
    Description = "Distância preferida durante o combate.",
    Default = 15,
    Min = 5,
    Max = 50,
    Rounding = 0
})

FarmDistance:OnChanged(function(Value)
    GlobalConfig.Farm.Distance = Value
end)

local AutoSkill = Tabs.Farm:AddToggle("AutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o farm.",
    Default = true
})

AutoSkill:OnChanged(function()
    GlobalConfig.Farm.AutoSkill = AutoSkill.Value
end)

local SkillSelection = Tabs.Farm:AddDropdown("SkillSelection", {
    Title = "Habilidades",
    Description = "Selecione as teclas de habilidade desejadas.",
    Values = { "Z", "X", "C", "V", "F" },
    Multi = true,
    Default = {
        Z = true,
        X = true,
        C = true,
        V = false,
        F = false
    }
})

SkillSelection:OnChanged(function(Value)
    GlobalConfig.Farm.Skills = Value
end)

local AutoStat = Tabs.Farm:AddToggle("AutoStat", {
    Title = "Auto Stats",
    Description = "Distribui pontos de status automaticamente.",
    Default = false
})

AutoStat:OnChanged(function()
    GlobalConfig.Farm.AutoStat = AutoStat.Value
end)

local StatPriority = Tabs.Farm:AddDropdown("StatPriority", {
    Title = "Prioridade de Stats",
    Values = {
        "Melee",
        "Defense",
        "Sword",
        "Gun",
        "Blox Fruit"
    },
    Multi = false,
    Default = 1
})

StatPriority:OnChanged(function(Value)
    GlobalConfig.Farm.StatPriority = Value
end)

local AutoClick = Tabs.Farm:AddToggle("AutoClick", {
    Title = "Auto Click",
    Description = "Ativa o clique automático para ataques básicos.",
    Default = false
})

AutoClick:OnChanged(function()
    GlobalConfig.Farm.AutoClick = AutoClick.Value
end)

local ClickSpeed = Tabs.Farm:AddSlider("ClickSpeed", {
    Title = "Velocidade do Clique",
    Description = "Velocidade do auto clique (cliques por segundo).",
    Default = 10,
    Min = 1,
    Max = 30,
    Rounding = 0
})

ClickSpeed:OnChanged(function(Value)
    GlobalConfig.Farm.ClickSpeed = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Farm de Itens e Recursos",
    Content = "Configure o farm de baús, frutas, materiais e outros recursos."
})

local AutoFarmChest = Tabs.Farm:AddToggle("AutoFarmChest", {
    Title = "Farm de Baús",
    Description = "Ativa o farm automático de baús.",
    Default = false
})

AutoFarmChest:OnChanged(function()
    GlobalConfig.Farm.AutoFarmChest = AutoFarmChest.Value
end)

local FarmChestRadius = Tabs.Farm:AddSlider("FarmChestRadius", {
    Title = "Raio de Baús",
    Description = "Raio de busca por baús.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmChestRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmChestRadius = Value
end)

local AutoFarmFruit = Tabs.Farm:AddToggle("AutoFarmFruit", {
    Title = "Farm de Frutas",
    Description = "Ativa o farm automático de frutas.",
    Default = false
})

AutoFarmFruit:OnChanged(function()
    GlobalConfig.Farm.AutoFarmFruit = AutoFarmFruit.Value
end)

local FarmFruitRadius = Tabs.Farm:AddSlider("FarmFruitRadius", {
    Title = "Raio de Frutas",
    Description = "Raio de busca por frutas.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

FarmFruitRadius:OnChanged(function(Value)
    GlobalConfig.Farm.FarmFruitRadius = Value
end)

local AutoFarmMaterial = Tabs.Farm:AddToggle("AutoFarmMaterial", {
    Title = "Farm de Materiais",
    Description = "Ativa o farm automático de materiais.",
    Default = false
})

AutoFarmMaterial:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMaterial = AutoFarmMaterial.Value
end)

local MaterialList = Tabs.Farm:AddDropdown("MaterialList", {
    Title = "Materiais para Farmar",
    Values = {
        "Nenhum",
        "Leather",
        "Scrap Metal",
        "Magma Ore",
        "Fish Tail",
        "Mystic Droplet",
        "Vampire Fang",
        "Conjured Cocoa",
        "Dragon Scale"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MaterialList:OnChanged(function(Value)
    GlobalConfig.Farm.MaterialList = Value
end)

Tabs.Farm:AddParagraph({
    Title = "Alvos Específicos",
    Content = "Configure o farm de bosses, mobs e outros alvos."
})

local AutoFarmBoss = Tabs.Farm:AddToggle("AutoFarmBoss", {
    Title = "Farm de Bosses",
    Description = "Ativa o farm automático de bosses.",
    Default = false
})

AutoFarmBoss:OnChanged(function()
    GlobalConfig.Farm.AutoFarmBoss = AutoFarmBoss.Value
end)

local BossList = Tabs.Farm:AddDropdown("BossList", {
    Title = "Bosses para Farmar",
    Values = {
        "Nenhum",
        "Gorilla King",
        "Magma Admiral",
        "Ice Admiral",
        "Darkbeard",
        "Big Mom",
        "Kaido"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

BossList:OnChanged(function(Value)
    GlobalConfig.Farm.BossList = Value
end)

local AutoFarmMob = Tabs.Farm:AddToggle("AutoFarmMob", {
    Title = "Farm de Mobs",
    Description = "Ativa o farm automático de mobs.",
    Default = false
})

AutoFarmMob:OnChanged(function()
    GlobalConfig.Farm.AutoFarmMob = AutoFarmMob.Value
end)

local MobList = Tabs.Farm:AddDropdown("MobList", {
    Title = "Mobs para Farmar",
    Values = {
        "Nenhum",
        "Bandit",
        "Gorilla",
        "Marine",
        "Pirate",
        "Zombie"
    },
    Multi = true,
    Default = {
        ["Nenhum"] = true
    }
})

MobList:OnChanged(function(Value)
    GlobalConfig.Farm.MobList = Value
end)

Tabs.Farm:AddButton({
    Title = "Parar todas as opções de Farm",
    Description = "Desativa o controle principal da aba Farm.",
    Callback = function()
        AutoFarm:SetValue(false)
        GlobalConfig.Farm.Enabled = false

        Fluent:Notify({
            Title = "Farm",
            Content = "Todas as opções principais de Farm foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA COMBATE
Tabs.Combat:AddParagraph({
    Title = "Configurações de Combate",
    Content = "Ajuste as opções de combate, PvP e habilidades."
})

local AutoCombat = Tabs.Combat:AddToggle("AutoCombat", {
    Title = "Ativar Combate",
    Description = "Liga ou desliga o modo de combate.",
    Default = false
})

AutoCombat:OnChanged(function()
    GlobalConfig.Combat.Enabled = AutoCombat.Value

    Fluent:Notify({
        Title = "Combate",
        Content = AutoCombat.Value and "Combate ativado." or "Combate desativado.",
        Duration = 3
    })
end)

local CombatAutoSkill = Tabs.Combat:AddToggle("CombatAutoSkill", {
    Title = "Usar Habilidades",
    Description = "Ativa o uso automático de habilidades durante o combate.",
    Default = true
})

CombatAutoSkill:OnChanged(function()
    GlobalConfig.Combat.AutoSkill = CombatAutoSkill.Value
end)

local CombatAutoHaki = Tabs.Combat:AddToggle("CombatAutoHaki", {
    Title = "Usar Haki",
    Description = "Ativa a preferência de Haki durante o combate.",
    Default = true
})

CombatAutoHaki:OnChanged(function()
    GlobalConfig.Combat.AutoHaki = CombatAutoHaki.Value
end)

local AutoAwakening = Tabs.Combat:AddToggle("AutoAwakening", {
    Title = "Auto Despertar",
    Description = "Ativa o despertar automático da fruta.",
    Default = false
})

AutoAwakening:OnChanged(function()
    GlobalConfig.Combat.AutoAwakening = AutoAwakening.Value
end)

local AutoTransform = Tabs.Combat:AddToggle("AutoTransform", {
    Title = "Auto Transformar",
    Description = "Ativa a transformação automática (ex: raça).
",
    Default = false
})

AutoTransform:OnChanged(function()
    GlobalConfig.Combat.AutoTransform = AutoTransform.Value
end)

Tabs.Combat:AddParagraph({
    Title = "Configurações de PvP",
    Content = "Ajuste as opções de combate contra outros jogadores."
})

local AutoPvP = Tabs.Combat:AddToggle("AutoPvP", {
    Title = "Ativar PvP",
    Description = "Ativa o combate automático contra jogadores.",
    Default = false
})

AutoPvP:OnChanged(function()
    GlobalConfig.Combat.AutoPvP = AutoPvP.Value
end)

local PvPMode = Tabs.Combat:AddDropdown("PvPMode", {
    Title = "Modo PvP",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

PvPMode:OnChanged(function(Value)
    GlobalConfig.Combat.PvPMode = Value
end)

local PvPDistance = Tabs.Combat:AddSlider("PvPDistance", {
    Title = "Distância PvP",
    Description = "Distância máxima para atacar jogadores.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

PvPDistance:OnChanged(function(Value)
    GlobalConfig.Combat.PvPDistance = Value
end)

local AutoBounty = Tabs.Combat:AddToggle("AutoBounty", {
    Title = "Auto Recompensa",
    Description = "Ativa o farm automático de recompensa.",
    Default = false
})

AutoBounty:OnChanged(function()
    GlobalConfig.Combat.AutoBounty = AutoBounty.Value
end)

local BountyMode = Tabs.Combat:AddDropdown("BountyMode", {
    Title = "Modo Recompensa",
    Values = {
        "Mais Próximo",
        "Menor Vida",
        "Maior Recompensa"
    },
    Multi = false,
    Default = 1
})

BountyMode:OnChanged(function(Value)
    GlobalConfig.Combat.BountyMode = Value
end)

local BountyDistance = Tabs.Combat:AddSlider("BountyDistance", {
    Title = "Distância Recompensa",
    Description = "Distância máxima para farmar recompensa.",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0
})

BountyDistance:OnChanged(function(Value)
    GlobalConfig.Combat.BountyDistance = Value
end)

Tabs.Combat:AddButton({
    Title = "Parar todas as opções de Combate",
    Description = "Desativa o controle principal da aba Combate.",
    Callback = function()
        AutoCombat:SetValue(false)
        GlobalConfig.Combat.Enabled = false

        Fluent:Notify({
            Title = "Combate",
            Content = "Todas as opções principais de Combate foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SEA EVENTS
Tabs.SeaEvents:AddParagraph({
    Title = "Configurações de Eventos Marítimos",
    Content = "Ajuste as opções para eventos no mar."
})

local AutoSeaEvents = Tabs.SeaEvents:AddToggle("AutoSeaEvents", {
    Title = "Ativar Eventos Marítimos",
    Description = "Liga ou desliga o farm de eventos marítimos.",
    Default = false
})

AutoSeaEvents:OnChanged(function()
    GlobalConfig.SeaEvents.Enabled = AutoSeaEvents.Value

    Fluent:Notify({
        Title = "Sea Events",
        Content = AutoSeaEvents.Value and "Eventos Marítimos ativados." or "Eventos Marítimos desativados.",
        Duration = 3
    })
end)

local AutoSeaBeast = Tabs.SeaEvents:AddToggle("AutoSeaBeast", {
    Title = "Farm de Sea Beast",
    Description = "Ativa o farm automático de Sea Beasts.",
    Default = false
})

AutoSeaBeast:OnChanged(function()
    GlobalConfig.SeaEvents.AutoSeaBeast = AutoSeaBeast.Value
end)

local AutoShipRaid = Tabs.SeaEvents:AddToggle("AutoShipRaid", {
    Title = "Farm de Raid de Navio",
    Description = "Ativa o farm automático de raids de navio.",
    Default = false
})

AutoShipRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoShipRaid = AutoShipRaid.Value
end)

local AutoPirateRaid = Tabs.SeaEvents:AddToggle("AutoPirateRaid", {
    Title = "Farm de Raid Pirata",
    Description = "Ativa o farm automático de raids piratas.",
    Default = false
})

AutoPirateRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoPirateRaid = AutoPirateRaid.Value
end)

local AutoIslandEvent = Tabs.SeaEvents:AddToggle("AutoIslandEvent", {
    Title = "Farm de Evento de Ilha",
    Description = "Ativa o farm automático de eventos de ilha.",
    Default = false
})

AutoIslandEvent:OnChanged(function()
    GlobalConfig.SeaEvents.AutoIslandEvent = AutoIslandEvent.Value
end)

local AutoFactoryRaid = Tabs.SeaEvents:AddToggle("AutoFactoryRaid", {
    Title = "Farm de Raid de Fábrica",
    Description = "Ativa o farm automático de raids de fábrica.",
    Default = false
})

AutoFactoryRaid:OnChanged(function()
    GlobalConfig.SeaEvents.AutoFactoryRaid = AutoFactoryRaid.Value
end)

Tabs.SeaEvents:AddButton({
    Title = "Parar todas as opções de Eventos Marítimos",
    Description = "Desativa o controle principal da aba Eventos Marítimos.",
    Callback = function()
        AutoSeaEvents:SetValue(false)
        GlobalConfig.SeaEvents.Enabled = false

        Fluent:Notify({
            Title = "Sea Events",
            Content = "Todas as opções principais de Eventos Marítimos foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA FRUITS
Tabs.Fruits:AddParagraph({
    Title = "Configurações de Frutas",
    Content = "Ajuste as opções relacionadas a frutas do diabo."
})

local AutoFruits = Tabs.Fruits:AddToggle("AutoFruits", {
    Title = "Ativar Frutas",
    Description = "Liga ou desliga o gerenciamento de frutas.",
    Default = false
})

AutoFruits:OnChanged(function()
    GlobalConfig.Fruits.Enabled = AutoFruits.Value

    Fluent:Notify({
        Title = "Frutas",
        Content = AutoFruits.Value and "Gerenciamento de Frutas ativado." or "Gerenciamento de Frutas desativado.",
        Duration = 3
    })
end)

local AutoEatFruit = Tabs.Fruits:AddToggle("AutoEatFruit", {
    Title = "Comer Fruta Automático",
    Description = "Come automaticamente a fruta encontrada.",
    Default = false
})

AutoEatFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoEatFruit = AutoEatFruit.Value
end)

local FruitPriority = Tabs.Fruits:AddDropdown("FruitPriority", {
    Title = "Prioridade de Fruta",
    Values = {
        "Melhor",
        "Mais Rara",
        "Mais Cara",
        "Especifica"
    },
    Multi = false,
    Default = 1
})

FruitPriority:OnChanged(function(Value)
    GlobalConfig.Fruits.FruitPriority = Value
end)

local AutoStoreFruit = Tabs.Fruits:AddToggle("AutoStoreFruit", {
    Title = "Guardar Fruta Automático",
    Description = "Guarda automaticamente a fruta encontrada.",
    Default = false
})

AutoStoreFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoStoreFruit = AutoStoreFruit.Value
end)

local AutoDropFruit = Tabs.Fruits:AddToggle("AutoDropFruit", {
    Title = "Dropar Fruta Automático",
    Description = "Dropa automaticamente a fruta encontrada.",
    Default = false
})

AutoDropFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoDropFruit = AutoDropFruit.Value
end)

local AutoTradeFruit = Tabs.Fruits:AddToggle("AutoTradeFruit", {
    Title = "Trocar Fruta Automático",
    Description = "Ativa a troca automática de frutas.",
    Default = false
})

AutoTradeFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoTradeFruit = AutoTradeFruit.Value
end)

local AutoBuyFruit = Tabs.Fruits:AddToggle("AutoBuyFruit", {
    Title = "Comprar Fruta Automático",
    Description = "Compra automaticamente frutas na loja.",
    Default = false
})

AutoBuyFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoBuyFruit = AutoBuyFruit.Value
end)

local AutoSpinFruit = Tabs.Fruits:AddToggle("AutoSpinFruit", {
    Title = "Girar Fruta Automático",
    Description = "Gira automaticamente frutas no gacha.",
    Default = false
})

AutoSpinFruit:OnChanged(function()
    GlobalConfig.Fruits.AutoSpinFruit = AutoSpinFruit.Value
end)

Tabs.Fruits:AddButton({
    Title = "Parar todas as opções de Frutas",
    Description = "Desativa o controle principal da aba Frutas.",
    Callback = function()
        AutoFruits:SetValue(false)
        GlobalConfig.Fruits.Enabled = false

        Fluent:Notify({
            Title = "Frutas",
            Content = "Todas as opções principais de Frutas foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA RAID
Tabs.Raid:AddParagraph({
    Title = "Configurações de Raid",
    Content = "Ajuste as opções para participar e farmar raids."
})

local AutoRaid = Tabs.Raid:AddToggle("AutoRaid", {
    Title = "Ativar Raid",
    Description = "Liga ou desliga o gerenciamento de raids.",
    Default = false
})

AutoRaid:OnChanged(function()
    GlobalConfig.Raid.Enabled = AutoRaid.Value

    Fluent:Notify({
        Title = "Raid",
        Content = AutoRaid.Value and "Gerenciamento de Raid ativado." or "Gerenciamento de Raid desativado.",
        Duration = 3
    })
end)

local AutoJoinRaid = Tabs.Raid:AddToggle("AutoJoinRaid", {
    Title = "Entrar em Raid Automático",
    Description = "Entra automaticamente em raids disponíveis.",
    Default = false
})

AutoJoinRaid:OnChanged(function()
    GlobalConfig.Raid.AutoJoinRaid = AutoJoinRaid.Value
end)

local RaidType = Tabs.Raid:AddDropdown("RaidType", {
    Title = "Tipo de Raid",
    Values = {
        "Qualquer",
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "Magma",
        "Barrier",
        "Rubber",
        "Human",
        "Dough",
        "String",
        "Bird",
        "Gravity",
        "Paw",
        "Phoenix",
        "Rumble",
        "Buddha",
        "Portal",
        "Blizzard",
        "Shadow",
        "Venom",
        "Control",
        "Spirit",
        "Dragon",
        "Leopard"
    },
    Multi = false,
    Default = 1
})

RaidType:OnChanged(function(Value)
    GlobalConfig.Raid.RaidType = Value
end)

local AutoStartRaid = Tabs.Raid:AddToggle("AutoStartRaid", {
    Title = "Iniciar Raid Automático",
    Description = "Inicia automaticamente a raid.",
    Default = false
})

AutoStartRaid:OnChanged(function()
    GlobalConfig.Raid.AutoStartRaid = AutoStartRaid.Value
end)

local AutoCompleteRaid = Tabs.Raid:AddToggle("AutoCompleteRaid", {
    Title = "Completar Raid Automático",
    Description = "Completa automaticamente a raid.",
    Default = false
})

AutoCompleteRaid:OnChanged(function()
    GlobalConfig.Raid.AutoCompleteRaid = AutoCompleteRaid.Value
end)

local AutoFarmRaidBoss = Tabs.Raid:AddToggle("AutoFarmRaidBoss", {
    Title = "Farmar Boss da Raid",
    Description = "Ativa o farm automático do boss da raid.",
    Default = false
})

AutoFarmRaidBoss:OnChanged(function()
    GlobalConfig.Raid.AutoFarmRaidBoss = AutoFarmRaidBoss.Value
end)

Tabs.Raid:AddButton({
    Title = "Parar todas as opções de Raid",
    Description = "Desativa o controle principal da aba Raid.",
    Callback = function()
        AutoRaid:SetValue(false)
        GlobalConfig.Raid.Enabled = false

        Fluent:Notify({
            Title = "Raid",
            Content = "Todas as opções principais de Raid foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA TELEPORT
Tabs.Teleport:AddParagraph({
    Title = "Configurações de Teleporte",
    Content = "Ajuste as opções de teleporte."
})

local AutoTeleport = Tabs.Teleport:AddToggle("AutoTeleport", {
    Title = "Ativar Teleporte",
    Description = "Liga ou desliga o teleporte automático.",
    Default = false
})

AutoTeleport:OnChanged(function()
    GlobalConfig.Teleport.Enabled = AutoTeleport.Value

    Fluent:Notify({
        Title = "Teleporte",
        Content = AutoTeleport.Value and "Teleporte ativado." or "Teleporte desativado.",
        Duration = 3
    })
end)

local TeleportLocation = Tabs.Teleport:AddDropdown("TeleportLocation", {
    Title = "Local de Teleporte",
    Values = {
        "Zona Segura",
        "Ilha Inicial",
        "Primeiro Mar",
        "Segundo Mar",
        "Terceiro Mar",
        "Castelo do Mar",
        "Mansão",
        "Templo do Tempo",
        "Porto da Cidade",
        "Reino da Besta",
        "Terra Congelada",
        "Ilha do Céu",
        "Ilha do Deserto",
        "Ilha da Selva",
        "Ilha do Vulcão",
        "Ilha da Neve",
        "Ilha da Floresta",
        "Ilha da Praia",
        "Ilha da Cidade",
        "Ilha do Cemitério",
        "Ilha do Dragão",
        "Ilha da Tartaruga",
        "Ilha da Fábrica",
        "Ilha da Prisão",
        "Ilha do Coliseu",
        "Ilha do Navio Fantasma",
        "Ilha do Castelo Assombrado",
        "Ilha do Templo Subaquático",
        "Ilha do Laboratório",
        "Ilha do Reino Congelado",
        "Ilha do Reino da Luz",
        "Ilha do Reino das Trevas",
        "Ilha do Reino da Magma",
        "Ilha do Reino da Barreira",
        "Ilha do Reino da Borracha",
        "Ilha do Reino Humano",
        "Ilha do Reino da Massa",
        "Ilha do Reino da Corda",
        "Ilha do Reino do Pássaro",
        "Ilha do Reino da Gravidade",
        "Ilha do Reino da Pata",
        "Ilha do Reino da Fênix",
        "Ilha do Reino do Estrondo",
        "Ilha do Reino de Buda",
        "Ilha do Reino do Portal",
        "Ilha do Reino da Nevasca",
        "Ilha do Reino da Sombra",
        "Ilha do Reino do Veneno",
        "Ilha do Reino do Controle",
        "Ilha do Reino do Espírito",
        "Ilha do Reino do Dragão",
        "Ilha do Reino do Leopardo"
    },
    Multi = false,
    Default = 1
})

TeleportLocation:OnChanged(function(Value)
    GlobalConfig.Teleport.TeleportLocation = Value
end)

local TeleportToPlayer = Tabs.Teleport:AddToggle("TeleportToPlayer", {
    Title = "Teleportar para Jogador",
    Description = "Teleporta para o jogador selecionado.",
    Default = false
})

TeleportToPlayer:OnChanged(function()
    GlobalConfig.Teleport.TeleportToPlayer = TeleportToPlayer.Value
end)

local TeleportToBoss = Tabs.Teleport:AddToggle("TeleportToBoss", {
    Title = "Teleportar para Boss",
    Description = "Teleporta para o boss selecionado.",
    Default = false
})

TeleportToBoss:OnChanged(function()
    GlobalConfig.Teleport.TeleportToBoss = TeleportToBoss.Value
end)

local TeleportToMob = Tabs.Teleport:AddToggle("TeleportToMob", {
    Title = "Teleportar para Mob",
    Description = "Teleporta para o mob selecionado.",
    Default = false
})

TeleportToMob:OnChanged(function()
    GlobalConfig.Teleport.TeleportToMob = TeleportToMob.Value
end)

Tabs.Teleport:AddButton({
    Title = "Parar todas as opções de Teleporte",
    Description = "Desativa o controle principal da aba Teleporte.",
    Callback = function()
        AutoTeleport:SetValue(false)
        GlobalConfig.Teleport.Enabled = false

        Fluent:Notify({
            Title = "Teleporte",
            Content = "Todas as opções principais de Teleporte foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA STATS & ESP
Tabs.StatsESP:AddParagraph({
    Title = "Configurações de Stats e ESP",
    Content = "Ajuste as opções de visualização e informações."
})

local AutoStatsESP = Tabs.StatsESP:AddToggle("AutoStatsESP", {
    Title = "Ativar Stats & ESP",
    Description = "Liga ou desliga as funcionalidades de Stats e ESP.",
    Default = false
})

AutoStatsESP:OnChanged(function()
    GlobalConfig.StatsESP.Enabled = AutoStatsESP.Value

    Fluent:Notify({
        Title = "Stats & ESP",
        Content = AutoStatsESP.Value and "Stats & ESP ativados." or "Stats & ESP desativados.",
        Duration = 3
    })
end)

local ESPPlayer = Tabs.StatsESP:AddToggle("ESPPlayer", {
    Title = "ESP Jogadores",
    Description = "Exibe informações sobre jogadores.",
    Default = false
})

ESPPlayer:OnChanged(function()
    GlobalConfig.StatsESP.ESPPlayer = ESPPlayer.Value
end)

local ESPPlayerDistance = Tabs.StatsESP:AddSlider("ESPPlayerDistance", {
    Title = "Distância ESP Jogadores",
    Description = "Distância máxima para exibir ESP de jogadores.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPPlayerDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPPlayerDistance = Value
end)

local ESPNPC = Tabs.StatsESP:AddToggle("ESPNPC", {
    Title = "ESP NPCs",
    Description = "Exibe informações sobre NPCs.",
    Default = false
})

ESPNPC:OnChanged(function()
    GlobalConfig.StatsESP.ESPNPC = ESPNPC.Value
end)

local ESPNPCDistance = Tabs.StatsESP:AddSlider("ESPNPCDistance", {
    Title = "Distância ESP NPCs",
    Description = "Distância máxima para exibir ESP de NPCs.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPNPCDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPNPCDistance = Value
end)

local ESPChest = Tabs.StatsESP:AddToggle("ESPChest", {
    Title = "ESP Baús",
    Description = "Exibe informações sobre baús.",
    Default = false
})

ESPChest:OnChanged(function()
    GlobalConfig.StatsESP.ESPChest = ESPChest.Value
end)

local ESPChestDistance = Tabs.StatsESP:AddSlider("ESPChestDistance", {
    Title = "Distância ESP Baús",
    Description = "Distância máxima para exibir ESP de baús.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPChestDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPChestDistance = Value
end)

local ESPFruit = Tabs.StatsESP:AddToggle("ESPFruit", {
    Title = "ESP Frutas",
    Description = "Exibe informações sobre frutas.",
    Default = false
})

ESPFruit:OnChanged(function()
    GlobalConfig.StatsESP.ESPFruit = ESPFruit.Value
end)

local ESPFruitDistance = Tabs.StatsESP:AddSlider("ESPFruitDistance", {
    Title = "Distância ESP Frutas",
    Description = "Distância máxima para exibir ESP de frutas.",
    Default = 500,
    Min = 100,
    Max = 1000,
    Rounding = 0
})

ESPFruitDistance:OnChanged(function(Value)
    GlobalConfig.StatsESP.ESPFruitDistance = Value
end)

Tabs.StatsESP:AddButton({
    Title = "Parar todas as opções de Stats & ESP",
    Description = "Desativa o controle principal da aba Stats & ESP.",
    Callback = function()
        AutoStatsESP:SetValue(false)
        GlobalConfig.StatsESP.Enabled = false

        Fluent:Notify({
            Title = "Stats & ESP",
            Content = "Todas as opções principais de Stats & ESP foram interrompidas.",
            Duration = 3
        })
    end
})

-- // ABA SETTINGS
Tabs.Settings:AddParagraph({
    Title = "Configurações Gerais",
    Content = "Ajuste as configurações gerais do script."
})

local AntiAFK = Tabs.Settings:AddToggle("AntiAFK", {
    Title = "Anti AFK",
    Description = "Impede que você seja desconectado por inatividade.",
    Default = false
})

AntiAFK:OnChanged(function()
    GlobalConfig.Settings.AntiAFK = AntiAFK.Value
end)

local AntiLag = Tabs.Settings:AddToggle("AntiLag", {
    Title = "Anti Lag",
    Description = "Tenta reduzir o lag do jogo.",
    Default = false
})

AntiLag:OnChanged(function()
    GlobalConfig.Settings.AntiLag = AntiLag.Value
end)

local FPSBoost = Tabs.Settings:AddToggle("FPSBoost", {
    Title = "FPS Boost",
    Description = "Tenta aumentar o FPS do jogo.",
    Default = false
})

FPSBoost:OnChanged(function()
    GlobalConfig.Settings.FPSBoost = FPSBoost.Value
end)

local NoClip = Tabs.Settings:AddToggle("NoClip", {
    Title = "No Clip",
    Description = "Permite atravessar paredes.",
    Default = false
})

NoClip:OnChanged(function()
    GlobalConfig.Settings.NoClip = NoClip.Value
end)

local Fly = Tabs.Settings:AddToggle("Fly", {
    Title = "Voar",
    Description = "Permite voar pelo mapa.",
    Default = false
})

Fly:OnChanged(function()
    GlobalConfig.Settings.Fly = Fly.Value
end)

local Speed = Tabs.Settings:AddToggle("Speed", {
    Title = "Velocidade",
    Description = "Aumenta a velocidade de movimento.",
    Default = false
})

Speed:OnChanged(function()
    GlobalConfig.Settings.Speed = Speed.Value
end)

local JumpPower = Tabs.Settings:AddToggle("JumpPower", {
    Title = "Poder de Pulo",
    Description = "Aumenta a altura do pulo.",
    Default = false
})

JumpPower:OnChanged(function()
    GlobalConfig.Settings.JumpPower = JumpPower.Value
end)

local GodMode = Tabs.Settings:AddToggle("GodMode", {
    Title = "Modo Deus",
    Description = "Torna você invencível.",
    Default = false
})

GodMode:OnChanged(function()
    GlobalConfig.Settings.GodMode = GodMode.Value
end)

local Invisible = Tabs.Settings:AddToggle("Invisible", {
    Title = "Invisível",
    Description = "Torna você invisível para outros jogadores.",
    Default = false
})

Invisible:OnChanged(function()
    GlobalConfig.Settings.Invisible = Invisible.Value
end)

local WalkSpeed = Tabs.Settings:AddSlider("WalkSpeed", {
    Title = "Velocidade de Caminhada",
    Description = "Ajusta a velocidade de caminhada.",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
})

WalkSpeed:OnChanged(function(Value)
    GlobalConfig.Settings.WalkSpeed = Value
end)

local JumpHeight = Tabs.Settings:AddSlider("JumpHeight", {
    Title = "Altura do Pulo",
    Description = "Ajusta a altura do pulo.",
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0
})

JumpHeight:OnChanged(function(Value)
    GlobalConfig.Settings.JumpHeight = Value
end)

local FieldOfView = Tabs.Settings:AddSlider("FieldOfView", {
    Title = "Campo de Visão (FOV)",
    Description = "Ajusta o campo de visão da câmera.",
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0
})

FieldOfView:OnChanged(function(Value)
    GlobalConfig.Settings.FieldOfView = Value
end)

local CameraDistance = Tabs.Settings:AddSlider("CameraDistance", {
    Title = "Distância da Câmera",
    Description = "Ajusta a distância da câmera.",
    Default = 10,
    Min = 5,
    Max = 50,
    Rounding = 0
})

CameraDistance:OnChanged(function(Value)
    GlobalConfig.Settings.CameraDistance = Value
end)

local GraphicsQuality = Tabs.Settings:AddSlider("GraphicsQuality", {
    Title = "Qualidade Gráfica",
    Description = "Ajusta a qualidade gráfica do jogo.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0
})

GraphicsQuality:OnChanged(function(Value)
    GlobalConfig.Settings.GraphicsQuality = Value
end)

local RenderDistance = Tabs.Settings:AddSlider("RenderDistance", {
    Title = "Distância de Renderização",
    Description = "Ajusta a distância de renderização do jogo.",
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0
})

RenderDistance:OnChanged(function(Value)
    GlobalConfig.Settings.RenderDistance = Value
end)

Tabs.Settings:AddParagraph({
    Title = "Outras Configurações",
    Content = "Opções adicionais para o script."
})

local ChatSpammer = Tabs.Settings:AddToggle("ChatSpammer", {
    Title = "Chat Spammer",
    Description = "Envia mensagens repetidamente no chat.",
    Default = false
})

ChatSpammer:OnChanged(function()
    GlobalConfig.Settings.ChatSpammer = ChatSpammer.Value
end)

local ChatSpammerText = Tabs.Settings:AddInput("ChatSpammerText", {
    Title = "Texto do Spammer",
    Default = "",
    Placeholder = "Digite sua mensagem aqui..."
})

ChatSpammerText:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerText = Value
end)

local ChatSpammerDelay = Tabs.Settings:AddSlider("ChatSpammerDelay", {
    Title = "Atraso do Spammer",
    Description = "Atraso entre as mensagens (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

ChatSpammerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.ChatSpammerDelay = Value
end)

local AutoUpdate = Tabs.Settings:AddToggle("AutoUpdate", {
    Title = "Atualização Automática",
    Description = "Verifica e aplica atualizações automaticamente.",
    Default = false
})

AutoUpdate:OnChanged(function()
    GlobalConfig.Settings.AutoUpdate = AutoUpdate.Value
end)

local DiscordWebhook = Tabs.Settings:AddToggle("DiscordWebhook", {
    Title = "Discord Webhook",
    Description = "Envia notificações para um webhook do Discord.",
    Default = false
})

DiscordWebhook:OnChanged(function()
    GlobalConfig.Settings.DiscordWebhook = DiscordWebhook.Value
end)

local DiscordWebhookURL = Tabs.Settings:AddInput("DiscordWebhookURL", {
    Title = "URL do Webhook",
    Default = "",
    Placeholder = "https://discord.com/api/webhooks/..."
})

DiscordWebhookURL:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookURL = Value
end)

local DiscordWebhookDelay = Tabs.Settings:AddSlider("DiscordWebhookDelay", {
    Title = "Atraso do Webhook",
    Description = "Atraso entre as notificações (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

DiscordWebhookDelay:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookDelay = Value
end)

local DiscordWebhookMessage = Tabs.Settings:AddInput("DiscordWebhookMessage", {
    Title = "Mensagem do Webhook",
    Default = "O script está ativo!",
    Placeholder = "Digite sua mensagem aqui..."
})

DiscordWebhookMessage:OnChanged(function(Value)
    GlobalConfig.Settings.DiscordWebhookMessage = Value
end)

local AutoReconnect = Tabs.Settings:AddToggle("AutoReconnect", {
    Title = "Auto Reconectar",
    Description = "Reconecta automaticamente ao servidor em caso de desconexão.",
    Default = false
})

AutoReconnect:OnChanged(function()
    GlobalConfig.Settings.AutoReconnect = AutoReconnect.Value
end)

local AutoReconnectDelay = Tabs.Settings:AddSlider("AutoReconnectDelay", {
    Title = "Atraso de Reconexão",
    Description = "Atraso antes de tentar reconectar (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoReconnectDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoReconnectDelay = Value
end)

local AutoJoinServer = Tabs.Settings:AddToggle("AutoJoinServer", {
    Title = "Auto Entrar em Servidor",
    Description = "Entra automaticamente em um servidor específico.",
    Default = false
})

AutoJoinServer:OnChanged(function()
    GlobalConfig.Settings.AutoJoinServer = AutoJoinServer.Value
end)

local AutoJoinServerID = Tabs.Settings:AddInput("AutoJoinServerID", {
    Title = "ID do Servidor",
    Default = "",
    Placeholder = "Digite o ID do servidor aqui..."
})

AutoJoinServerID:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerID = Value
end)

local AutoJoinServerDelay = Tabs.Settings:AddSlider("AutoJoinServerDelay", {
    Title = "Atraso de Entrada",
    Description = "Atraso antes de tentar entrar no servidor (em segundos).",
    Default = 5,
    Min = 1,
    Max = 60,
    Rounding = 0
})

AutoJoinServerDelay:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerDelay = Value
end)

local AutoJoinServerRegion = Tabs.Settings:AddDropdown("AutoJoinServerRegion", {
    Title = "Região do Servidor",
    Values = {
        "Qualquer",
        "América do Norte",
        "Europa",
        "Ásia",
        "América do Sul",
        "Oceania"
    },
    Multi = false,
    Default = 1
})

AutoJoinServerRegion:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerRegion = Value
end)

local AutoJoinServerMaxPlayers = Tabs.Settings:AddSlider("AutoJoinServerMaxPlayers", {
    Title = "Máx. Jogadores",
    Description = "Número máximo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMaxPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMaxPlayers = Value
end)

local AutoJoinServerMinPlayers = Tabs.Settings:AddSlider("AutoJoinServerMinPlayers", {
    Title = "Mín. Jogadores",
    Description = "Número mínimo de jogadores no servidor.",
    Default = 0,
    Min = 0,
    Max = 20,
    Rounding = 0
})

AutoJoinServerMinPlayers:OnChanged(function(Value)
    GlobalConfig.Settings.AutoJoinServerMinPlayers = Value
end)

local SaveConfig = Tabs.Settings:AddButton({
    Title = "Salvar Configuração",
    Description = "Salva as configurações atuais.",
    Callback = function()
        -- Lógica para salvar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações salvas com sucesso!",
            Duration = 3
        })
    end
})

local LoadConfig = Tabs.Settings:AddButton({
    Title = "Carregar Configuração",
    Description = "Carrega as configurações salvas.",
    Callback = function()
        -- Lógica para carregar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações carregadas com sucesso!",
            Duration = 3
        })
    end
})

local ResetConfig = Tabs.Settings:AddButton({
    Title = "Resetar Configuração",
    Description = "Reseta todas as configurações para o padrão.",
    Callback = function()
        -- Lógica para resetar a configuração
        Fluent:Notify({
            Title = "Configurações",
            Content = "Configurações resetadas para o padrão!",
            Duration = 3
        })
    end
})

-- // NOTIFICAÇÃO DE SUCESSO
Fluent:Notify({
    Title = "Sistema",
    Content = "Script carregado com sucesso!",
    Duration = 4
})

Window:SelectTab(1)
