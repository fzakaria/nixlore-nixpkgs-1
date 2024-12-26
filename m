From: "noahfraiture" <noahfraiture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Thu, 26 Dec 2024 11:51:29 +0000
Message-ID: <337438.c2562552238@nixpkgs.nixlore.dev>
In-Reply-To: <337438@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#issuecomment-2562552238
X-GitHub-Login: noahfraiture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, on start I get this error 
![image](https://github.com/user-attachments/assets/ffce1182-c35a-4beb-92e1-dcfd39931ff7)

With these logs : 
```


12/26/2024, 12:50:50 PM.415 - info: [MAIN] setup
12/26/2024, 12:50:50 PM.421 - info: [TWITCH] setup
12/26/2024, 12:50:50 PM.424 - info: [APP] setup done
12/26/2024, 12:50:50 PM.431 - info: [MAIN] App ready - version 3.12.27
12/26/2024, 12:50:50 PM.431 - info: [MAIN] Main window opened
12/26/2024, 12:50:50 PM.441 - info: [CONNECTIVITY] setup
12/26/2024, 12:50:50 PM.638 - info: [CONNECTIVITY] navigator-online-changed true
12/26/2024, 12:50:50 PM.659 - info: [CONNECTIVITY] We are now online
12/26/2024, 12:50:50 PM.768 - info: [VUE MAIN] Mounting
12/26/2024, 12:50:50 PM.792 - info: [MAIN] Zaap main window is Ready
12/26/2024, 12:50:50 PM.793 - info: [AUTO_UPDATER] autoUpdate setup
12/26/2024, 12:50:50 PM.801 - info: [AUTO_UPDATER] feed url set to: https://launcher.cdn.ankama.com/installers/production
12/26/2024, 12:50:50 PM.880 - info: [AUTO_UPDATER] Has checked for updates true
12/26/2024, 12:50:50 PM.880 - info: [AUTO_UPDATER] An update is available
12/26/2024, 12:50:50 PM.884 - error: [1015 AUTO_UPDATER] error, Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:1:54148)
    at Object.task (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:184:186147)
    at d.executeDownload (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:71:80166) Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:1:54148)
    at Object.task (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:184:186147)
    at d.executeDownload (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:71:80166)
12/26/2024, 12:50:50 PM.884 - error: [MAIN] Autoupdater failed
12/26/2024, 12:50:50 PM.884 - info: [MAIN] primarySetups
12/26/2024, 12:50:50 PM.885 - error: [1074 MAIN] A fatal error occurred (unhandled rejection) Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:1:54148)
    at Object.task (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:184:186147)
    at d.executeDownload (/nix/store/fvgrx8sabnkglz6hlr71sgv9fcs8vm36-ankama-launcher-3.12.27-extracted/resources/app.asar/main.js:71:80166)
12/26/2024, 12:50:50 PM.894 - error: [1083 SENTRY] Sending error data to sentry, event id: 60402d314aa444e9b70572fd34a4de54
12/26/2024, 12:50:50 PM.901 - info: [I18next] Successfully initialized
12/26/2024, 12:50:50 PM.901 - info: [UNIVERSE] setup
12/26/2024, 12:50:50 PM.978 - info: [UNIVERSE] Downloaded universes config
12/26/2024, 12:50:50 PM.990 - info: No settings for service webtoon in universe /home/noah/.config/zaap/universe/Allskreen
12/26/2024, 12:50:50 PM.990 - info: No settings for service shop in universe /home/noah/.config/zaap/universe/Allskreen
12/26/2024, 12:50:50 PM.996 - info: No settings for service stream in universe /home/noah/.config/zaap/universe/Krosmoz
12/26/2024, 12:50:50 PM.997 - info: No settings for service shop in universe /home/noah/.config/zaap/universe/Krosmoz
12/26/2024, 12:50:50 PM.997 - info: No settings for service webtoon in universe /home/noah/.config/zaap/universe/Krosmoz
12/26/2024, 12:50:50 PM.997 - info: No settings for service video in universe /home/noah/.config/zaap/universe/Krosmoz
12/26/2024, 12:50:51 PM.10 - info: [REGISTRY] setup
12/26/2024, 12:50:51 PM.21 - warn: [ZB-514] setConfiguration (load)
12/26/2024, 12:50:51 PM.23 - info: [RELEASE]  dofus release must be repaired
12/26/2024, 12:50:51 PM.50 - info: [UNIVERSE] Register universe Krosmoz
12/26/2024, 12:50:51 PM.50 - info: [UNIVERSE] Register universe Allskreen
12/26/2024, 12:50:51 PM.51 - info: [UNIVERSE] krosmoz selected
12/26/2024, 12:50:51 PM.85 - info: [AUTH] Sign on user
12/26/2024, 12:50:51 PM.522 - info: [TEXTSOCKETSERVER] starting server on port 26117
12/26/2024, 12:50:51 PM.524 - info: [SHOP] setup
12/26/2024, 12:50:51 PM.526 - info: [PIP] setup
12/26/2024, 12:50:51 PM.526 - info: [OVERLAY] setup
12/26/2024, 12:50:51 PM.527 - info: [AUTO_LAUNCH] setting to false
12/26/2024, 12:50:51 PM.527 - info: [NEWS] setup
12/26/2024, 12:50:51 PM.527 - info: [CHANGELOGS] setup
12/26/2024, 12:50:51 PM.527 - info: [TERMS] setup
12/26/2024, 12:50:51 PM.529 - info: [SERVICE] started server on port 26116
12/26/2024, 12:50:51 PM.529 - info: [TEXTSOCKETSERVER] started server on port 26117
12/26/2024, 12:50:51 PM.835 - info: [CHAT] Chat connected
12/26/2024, 12:50:51 PM.837 - info: [CHAT] Chat initialized
```

is it normal ?
