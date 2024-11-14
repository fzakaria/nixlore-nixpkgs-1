From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] descent3: init at 1.5.0-beta-unstable-2024-10-29
Date: Thu, 14 Nov 2024 03:11:50 +0000
Message-ID: <355710.r2434958623@nixpkgs.nixlore.dev>
In-Reply-To: <355710@nixpkgs.nixlore.dev>
References: <355710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355710#pullrequestreview-2434958623
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Game playing fine (as fine as Descent 3 plays, anyway.). I extracted the game files from the GOG installer, CD'd to the directory and ran the binary. Didn't need to do anything else in the longDescription.
```
┌───────────────────>
│keenan in Games/descent/descent-3 via ❄️  impure (review-shell)
❄️ bsh ›
└─>/home/keenan/.cache/nixpkgs-review/pr-355710/results/descent3-x86_64-linux/bin/Descent3
2024-11-13 21:02:34.344 INFO  [370655] [main@240] Welcome to Descent 3 v1.6.0 d51ce964c7a925333ea64f00cf8d9ae15ee63a6b
2024-11-13 21:02:34.359 INFO  [370655] [CRegistry::Import@242] REGISTRY: Importing /home/keenan/.local/share/Outrage Entertainment/Descent 3/.Descent3Registry
2024-11-13 21:02:34.359 INFO  [370655] [PreInitD3Systems@1091] Using default framecap of 60
2024-11-13 21:02:34.359 INFO  [370655] [CRegistry::Import@242] REGISTRY: Importing /home/keenan/.local/share/Outrage Entertainment/Descent 3/.Descent3Registry
2024-11-13 21:02:34.359 INFO  [370655] [FindArg@117] FindArg: Found [-additionaldir] at argument index (1).
2024-11-13 21:02:34.492 INFO  [370655] [joyGetNumDevs@332] Joystick: Found 0 joysticks.
2024-11-13 21:02:34.492 INFO  [370655] [SetupTempDirectory@1954] Setting up temp directory
2024-11-13 21:02:34.492 INFO  [370655] [SetupTempDirectory@2021] Temp directory set to: /tmp/nix-shell-356282-0/Descent3/cache
2024-11-13 21:02:34.492 WARN  [370655] [mng_InitTableFiles@600] Network is down...
2024-11-13 21:02:34.492 INFO  [370655] [mng_InitLocalTables@682] Local dir: /home/keenan/Games/descent/descent-3
2024-11-13 21:02:34.493 INFO  [370655] [Osiris_ExtractScriptsFromHog@3101] OSIRIS: Extracting Scripts From Hog
2024-11-13 21:02:34.504 INFO  [370655] [InitStringTable@1566] 895 strings loaded from the string tables
2024-11-13 21:02:34.505 INFO  [370655] [InitTextures@304] Initializing texture system.
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <briefing.fnt> height = 10
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <bbriefing.fnt> height = 18
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <newmenu.fnt> height = 19
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <smallui.fnt> height = 11
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <largeui.fnt> height = 18
2024-11-13 21:02:34.505 INFO  [370655] [LoadFont@153] Font <lohud.fnt> height = 10
2024-11-13 21:02:34.506 INFO  [370655] [InitDynamicLighting@121] Initializing dynamic lighting.
2024-11-13 21:02:34.506 INFO  [370655] [InitMission@723] In InitMission()
2024-11-13 21:02:34.507 INFO  [370655] [gspy_Init@150] Using port 20142 for gamespy requests.
2024-11-13 21:02:34.507 INFO  [370655] [gspy_Init@160] Found a gamespy config file!
2024-11-13 21:02:34.540 INFO  [370655] [lnxsound::InitSoundLib@108] Sound: Hardware configured. Kicking off stream thread...
2024-11-13 21:02:34.540 INFO  [370655] [opengl_Init@540] Setting up opengl mode!
2024-11-13 21:02:34.540 INFO  [370655] [opengl_Setup@383] OpenGL: Attempting to use "[system default library]" for OpenGL
2024-11-13 21:02:34.540 INFO  [370655] [LoadOpenGLDLL@107] Loading OpenGL dll...
2024-11-13 21:02:34.594 INFO  [370655] [LoadOpenGLDLL@119] OpenGL dll loading successful.
2024-11-13 21:02:34.753 INFO  [370655] [opengl_GetInformation@241] OpenGL Vendor: AMD
2024-11-13 21:02:34.753 INFO  [370655] [opengl_GetInformation@242] OpenGL Renderer: AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 18.1.8, DRM 3.59, 6.11.7)
2024-11-13 21:02:34.753 INFO  [370655] [opengl_GetInformation@243] OpenGL Version: 4.6 (Core Profile) Mesa 24.2.5
2024-11-13 21:02:34.753 INFO  [370655] [opengl_Init@631] Building OpenGL translate table...
2024-11-13 21:02:34.753 INFO  [370655] [opengl_SetDefaults@303] Setting states
2024-11-13 21:02:34.758 INFO  [370655] [opengl_Init@697] OpenGL initialization at 640 x 480 was successful.
2024-11-13 21:02:34.758 INFO  [370655] [SetScreenMode@996] Setting rend_width=640 height=480
2024-11-13 21:02:34.758 INFO  [370655] [SetScreenMode@1038] rend_width=640 height=480
2024-11-13 21:02:34.758 INFO  [370655] [SetScreenMode@1081] NEW rend_width=640 height=480
2024-11-13 21:02:42.230 ERROR [370655] [PlayMovie@92] Movie error -6.
2024-11-13 21:02:48.617 ERROR [370655] [PlayMovie@92] Movie error -6.
2024-11-13 21:02:48.618 INFO  [370655] [IntroScreen@1742] Intro screen!
2024-11-13 21:02:48.620 INFO  [370655] [mng_LoadNetPages@1226] Loading pages...
2024-11-13 21:02:48.772 WARN  [370655] [mng_AssignGenericPageToObjInfo@1993] Couldn't load sound file 'AmbMotorizedLight' in AssignPowPage Rotatinglight2...
2024-11-13 21:02:48.912 INFO  [370655] [mng_LoadNetPages@1307] 5554 pages read in 0.3 seconds.
2024-11-13 21:02:48.912 INFO  [370655] [mng_LoadNetPages@1318] Loading extra.gam
2024-11-13 21:02:48.913 INFO  [370655] [mng_LoadNetPages@1359] 22 extra pages read.
2024-11-13 21:02:48.913 INFO  [370655] [mng_LoadLocalPages@1370] Overlaying local pages...
2024-11-13 21:02:48.913 WARN  [370655] [mng_LoadLocalPages@1373] Couldn't open local table file (Table.loc) to read pages!
2024-11-13 21:02:48.927 INFO  [370655] [InitVoices@110] Voice System: Init
2024-11-13 21:02:48.989 WARN  [370655] [ForceInit@151] Force: Force Feedback System Not Found
2024-11-13 21:02:48.991 INFO  [370655] [InitControls@616] Initialized control system.
2024-11-13 21:02:49.002 INFO  [370655] [OutrageMusicSeq::Start@238] Music system on.
2024-11-13 21:02:49.005 INFO  [370655] [PltGetPilots@1714] Found 0 pilots
2024-11-13 21:02:49.042 INFO  [370655] [OutrageMusicSeq::Frame@319] Starting pending song.
2024-11-13 21:02:49.073 INFO  [370655] [OutrageMusicSeq::ExecScript@382] Starting stream with MenuMain.osf on channel 1.
2024-11-13 21:02:49.108 INFO  [370655] [OutrageMusicSeq::ExecScript@432] Playing MenuMain.osf.
2024-11-13 21:02:49.108 INFO  [370655] [OutrageMusicSeq::ExecScript@433] State of played stream is 536607296.
2024-11-13 21:02:51.287 INFO  [370655] [PilotCreate@1230] Creating Pilot!
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found Keenan.plt
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1714] Found 1 pilots
2024-11-13 21:02:51.287 INFO  [370655] [PilotListSelectChangeCallback@888] Pilot has changed to: Keenan
2024-11-13 21:02:51.287 INFO  [370655] [PilotListSelectChangeCallback@865] Pilot saved
2024-11-13 21:02:51.287 INFO  [370655] [PilotListSelectChangeCallback@888] Pilot has changed to: Keenan
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found 2 button stick.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found default joystick.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found default keyboard.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found default mouse.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found logitech wingman ext.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found saitek cyborg 3d.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found sdwnder 3d pro.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found sdwnder freestyle.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found sdwnder precision.pld
2024-11-13 21:02:51.287 INFO  [370655] [PltGetPilots@1714] Found 9 pilots
2024-11-13 21:02:53.721 INFO  [370655] [PltGetPilots@1707] Getting Pilots... found Keenan.plt
2024-11-13 21:02:53.721 INFO  [370655] [PltGetPilots@1714] Found 1 pilots
2024-11-13 21:02:53.721 INFO  [370655] [PilotListSelectChangeCallback@865] Pilot saved
2024-11-13 21:02:53.721 INFO  [370655] [PilotListSelectChangeCallback@888] Pilot has changed to: Keenan
2024-11-13 21:03:00.926 INFO  [370655] [PilotListSelectChangeCallback@865] Pilot saved
2024-11-13 21:03:00.926 INFO  [370655] [PilotListSelectChangeCallback@888] Pilot has changed to: Keenan
2024-11-13 21:03:00.926 INFO  [370655] [PilotSelect@1005] Pilot To Use: Keenan
2024-11-13 21:03:02.980 INFO  [370655] [OutrageMusicSeq::Frame@319] Starting pending song.
2024-11-13 21:03:03.031 INFO  [370655] [OutrageMusicSeq::ExecScript@382] Starting stream with MenuMainSubB.osf on channel 0.
2024-11-13 21:03:03.082 INFO  [370655] [OutrageMusicSeq::ExecScript@432] Playing MenuMainSubB.osf.
2024-11-13 21:03:03.082 INFO  [370655] [OutrageMusicSeq::ExecScript@433] State of played stream is 536607552.
2024-11-13 21:03:07.393 INFO  [370655] [OutrageMusicSeq::Frame@319] Starting pending song.
2024-11-13 21:03:07.444 INFO  [370655] [OutrageMusicSeq::ExecScript@382] Starting stream with MenuMain.osf on channel 1.
2024-11-13 21:03:07.495 INFO  [370655] [OutrageMusicSeq::ExecScript@432] Playing MenuMain.osf.
2024-11-13 21:03:07.495 INFO  [370655] [OutrageMusicSeq::ExecScript@433] State of played stream is 536607296.
2024-11-13 21:03:08.594 INFO  [370655] [OutrageMusicSeq::Frame@319] Starting pending song.
2024-11-13 21:03:08.643 INFO  [370655] [LoadMission@883] In LoadMission()
2024-11-13 21:03:08.643 INFO  [370655] [ResetMission@746] In ResetMission()
2024-11-13 21:03:08.643 INFO  [370655] [Osiris_ExtractScriptsFromHog@3101] OSIRIS: Extracting Scripts From Hog
2024-11-13 21:03:08.643 INFO  [370655] [CurrentPilotUpdateMissionStatus@1476] PILOT: New Mission being added to mission data (Pilot Training)
2024-11-13 21:03:08.645 INFO  [370655] [OutrageMusicSeq::Stop@248] Music system off.
2024-11-13 21:03:08.849 INFO  [370655] [BuildMinMaxTerrain@329] Building min/max terrain table.
2024-11-13 21:03:08.888 WARN  [370655] [LoadLevel@4103]   Unknown chunk: EDIT, size=6496
2024-11-13 21:03:08.894 INFO  [370655] [BOAGetMineChecksum@1247] Computed Checksum is 481448107
2024-11-13 21:03:08.894 INFO  [370655] [BOAGetMineChecksum@1247] Computed Checksum is 481448107
2024-11-13 21:03:08.897 INFO  [370655] [LoadLevel@4228] End of load level checksum = 6db74a2eb0c563de4eb11e6d4e91e59c
2024-11-13 21:03:08.897 INFO  [370655] [BOAGetMineChecksum@1247] Computed Checksum is 481448107
2024-11-13 21:03:09.222 INFO  [370655] [LoadLevelProgress@1354] Prepare for Descent goes here...
2024-11-13 21:03:09.224 INFO  [370655] [BOAGetMineChecksum@1247] Computed Checksum is 481448107
2024-11-13 21:03:09.224 INFO  [370655] [BOAGetMineChecksum@1247] Computed Checksum is 481448107
2024-11-13 21:03:09.227 INFO  [370655] [SpewInit@150] Initializing Spew System
2024-11-13 21:03:09.227 INFO  [370655] [SpewInit@157] Done Initializing Spew System
2024-11-13 21:03:09.231 INFO  [370655] [opengl_Init@540] Setting up opengl mode!
2024-11-13 21:03:09.234 INFO  [370655] [opengl_GetInformation@241] OpenGL Vendor: AMD
2024-11-13 21:03:09.234 INFO  [370655] [opengl_GetInformation@242] OpenGL Renderer: AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 18.1.8, DRM 3.59, 6.11.7)
2024-11-13 21:03:09.234 INFO  [370655] [opengl_GetInformation@243] OpenGL Version: 4.6 (Core Profile) Mesa 24.2.5
2024-11-13 21:03:09.234 INFO  [370655] [opengl_Init@631] Building OpenGL translate table...
2024-11-13 21:03:09.234 INFO  [370655] [opengl_SetDefaults@303] Setting states
2024-11-13 21:03:09.236 INFO  [370655] [opengl_Init@697] OpenGL initialization at 640 x 480 was successful.
2024-11-13 21:03:09.236 INFO  [370655] [SetScreenMode@1038] rend_width=640 height=480
2024-11-13 21:03:09.236 INFO  [370655] [SetScreenMode@1081] NEW rend_width=640 height=480
2024-11-13 21:03:09.236 INFO  [370655] [InitCockpit@256] Initializing cockpit.
2024-11-13 21:03:09.236 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0a.ogf
2024-11-13 21:03:09.236 WARN  [370655] [InitReticle@1827] Unable to load ret_pr0a.ogf reticle image.
2024-11-13 21:03:09.236 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0b.ogf
2024-11-13 21:03:09.236 WARN  [370655] [InitReticle@1837] Unable to load ret_pr0b.ogf reticle image.
2024-11-13 21:03:09.238 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0a.ogf
2024-11-13 21:03:09.238 WARN  [370655] [InitReticle@1827] Unable to load ret_pr0a.ogf reticle image.
2024-11-13 21:03:09.238 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0b.ogf
2024-11-13 21:03:09.238 WARN  [370655] [InitReticle@1837] Unable to load ret_pr0b.ogf reticle image.
2024-11-13 21:03:09.239 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0a.ogf
2024-11-13 21:03:09.239 WARN  [370655] [InitReticle@1827] Unable to load ret_pr0a.ogf reticle image.
2024-11-13 21:03:09.239 ERROR [370655] [bm_AllocLoadFileBitmap@726] Unable to find bitmap ret_pr0b.ogf
2024-11-13 21:03:09.239 WARN  [370655] [InitReticle@1837] Unable to load ret_pr0b.ogf reticle image.
2024-11-13 21:03:09.240 INFO  [370655] [Osiris_LoadLevelModule@1129] OSIRIS: Level Module (trainingmission) loaded successfully (26 custom handles)
2024-11-13 21:03:09.240 INFO  [370655] [Osiris_LoadGameModule@1189] OSIRIS: Found module (aigame) in a temp file
2024-11-13 21:03:09.240 INFO  [370655] [CreateStringTable@423] String Table (aigame.str) loaded with 146 strings
2024-11-13 21:03:09.240 INFO  [370655] [Osiris_LoadGameModule@1298] OSIRIS: Game Module (aigame) loaded successfully
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Blinking Red Light-DM)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Hangturret)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Blinking Red Light-DM)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Blinking Red Light-DM)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Blinking Red Light-DM)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Camera Monitor)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Blinking Red Light-DM)
2024-11-13 21:03:09.240 INFO  [370655] [Osiris_LoadGameModule@1189] OSIRIS: Found module (generic) in a temp file
2024-11-13 21:03:09.240 INFO  [370655] [CreateStringTable@423] String Table (generic.str) loaded with 7 strings
2024-11-13 21:03:09.240 INFO  [370655] [Osiris_LoadGameModule@1298] OSIRIS: Game Module (generic) loaded successfully
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (Invisiblepowerup)
2024-11-13 21:03:09.240 ERROR [370655] [Osiris_BindScriptsToObject@1494] OSIRIS: Unable to load module () to bind to object (new wall cam)
2024-11-13 21:03:14.235 INFO  [370655] [PauseGame@2771] Game paused.
2024-11-13 21:03:15.706 INFO  [370655] [ResumeGame@2785] Game resumed.
2024-11-13 21:03:15.706 INFO  [370655] [SpewInit@150] Initializing Spew System
2024-11-13 21:03:15.706 INFO  [370655] [SpewInit@157] Done Initializing Spew System
2024-11-13 21:03:15.707 INFO  [370655] [DestroyBSPTree@763] Destroying bsptree!
2024-11-13 21:03:15.707 INFO  [370655] [ResetMission@746] In ResetMission()
2024-11-13 21:03:15.709 INFO  [370655] [opengl_Init@540] Setting up opengl mode!
2024-11-13 21:03:15.712 INFO  [370655] [opengl_GetInformation@241] OpenGL Vendor: AMD
2024-11-13 21:03:15.712 INFO  [370655] [opengl_GetInformation@242] OpenGL Renderer: AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 18.1.8, DRM 3.59, 6.11.7)
2024-11-13 21:03:15.712 INFO  [370655] [opengl_GetInformation@243] OpenGL Version: 4.6 (Core Profile) Mesa 24.2.5
2024-11-13 21:03:15.712 INFO  [370655] [opengl_Init@631] Building OpenGL translate table...
2024-11-13 21:03:15.712 INFO  [370655] [opengl_SetDefaults@303] Setting states
2024-11-13 21:03:15.714 INFO  [370655] [opengl_Init@697] OpenGL initialization at 640 x 480 was successful.
2024-11-13 21:03:15.714 INFO  [370655] [SetScreenMode@1038] rend_width=640 height=480
2024-11-13 21:03:15.714 INFO  [370655] [SetScreenMode@1081] NEW rend_width=640 height=480
2024-11-13 21:03:15.716 INFO  [370655] [OutrageMusicSeq::Start@238] Music system on.
2024-11-13 21:03:15.755 INFO  [370655] [OutrageMusicSeq::Frame@319] Starting pending song.
2024-11-13 21:03:15.786 INFO  [370655] [OutrageMusicSeq::ExecScript@382] Starting stream with MenuMain.osf on channel 1.
2024-11-13 21:03:15.819 INFO  [370655] [OutrageMusicSeq::ExecScript@432] Playing MenuMain.osf.
2024-11-13 21:03:15.819 INFO  [370655] [OutrageMusicSeq::ExecScript@433] State of played stream is 559173504.
2024-11-13 21:03:18.188 INFO  [370655] [OutrageMusicSeq::Stop@248] Music system off.
```

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
