From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Wed, 10 Apr 2024 19:25:12 +0000
Message-ID: <303157.c2048284283@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2048284283
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the same error with that :/
```
[Nix] Disabling updates already done
Discord 0.0.49
Starting app.
Starting updater.
2024-04-10T19:24:02.984Z [Modules] Modules initializing
2024-04-10T19:24:02.984Z [Modules] Distribution: remote
2024-04-10T19:24:02.984Z [Modules] Host updates: disabled
2024-04-10T19:24:02.984Z [Modules] Module updates: enabled
2024-04-10T19:24:02.984Z [Modules] Module install path: /home/nils/.config/discord/0.0.49/modules
2024-04-10T19:24:02.984Z [Modules] Module installed file path: /home/nils/.config/discord/0.0.49/modules/installed.json
2024-04-10T19:24:02.985Z [Modules] Module download path: /home/nils/.config/discord/0.0.49/modules/pending
splashScreen.initSplash(false)
CDM component API not found, skipping
blackbox: 2024-04-10T19:24:03.025Z 0 

----------------------------------------------
blackbox: 2024-04-10T19:24:03.046Z 1 Discord starting: {"releaseChannel":"stable","version":"0.0.49"}, modulepath: /home/nils/.config/discord/0.0.49/modules
blackbox: 2024-04-10T19:24:03.056Z 2 ✅ webContents.created web1 ""
blackbox: 2024-04-10T19:24:03.062Z 3 ✅ window.created win1 "discord"
src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

[249322:0410/212403.491277:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=139
blackbox: 2024-04-10T19:24:03.493Z 4 ❌ child-process-gone { type: 'GPU', reason: 'crashed', exitCode: 139, serviceName: 'GPU' }
src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
2024-04-10T19:24:03.695Z [Modules] No updates to install
splashScreen: no-pending-updates
2024-04-10T19:24:03.695Z [Modules] Host is up to date.
2024-04-10T19:24:03.695Z [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
2024-04-10T19:24:03.699Z [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
CDM completed with status (old updater): "api-not-found"
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 2024-04-10T19:24:03.766Z 5 ✅ webContents.created web2 ""
blackbox: 2024-04-10T19:24:03.773Z 6 ✅ window.created win2 "Discord"
[249322:0410/212403.979208:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=139
(electron) 'gpu-process-crashed event' is deprecated and will be removed. Please use 'child-process-gone event' instead.
child-process-gone! child: GPU (undefined) exitCode: 139
blackbox: 2024-04-10T19:24:03.980Z 7 ❌ child-process-gone { type: 'GPU', reason: 'crashed', exitCode: 139, serviceName: 'GPU' }
notificationScreen.webContentsSend: win is invalid undefined.
```
One thing I forgot to mention is that after updating, it works on the first try (both with your PR and the one i tried before). Then, after I close it, subsequent launches fail.
