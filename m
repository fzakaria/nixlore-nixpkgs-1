From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch and causes the user environment to become unresponsive.
Date: Wed, 09 Oct 2024 16:41:27 +0000
Message-ID: <292690.c2402812495@nixpkgs.nixlore.dev>
In-Reply-To: <292690@nixpkgs.nixlore.dev>
References: <292690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292690#issuecomment-2402812495
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still occurs for me. The end result is the same but the output differ a bit. Did any of you manage to resolve this? 

```sh
steam.sh[7958]: Running Steam on nixos 24.11 64-bit
steam.sh[7958]: STEAM_RUNTIME is enabled automatically
setup.sh[8036]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[8048]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[8048]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[7958]: Steam client's requirements are satisfied
[2024-10-09 18:26:28] Startup - updater built Sep 17 2024 20:02:19
[2024-10-09 18:26:28] Startup - Steam Client launched with: '/home/lx/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
10/09 18:26:28 minidumps folder is set to /tmp/dumps
10/09 18:26:28 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(8096)
[2024-10-09 18:26:28] Loading cached metrics from disk (/home/lx/.local/share/Steam/package/steam_client_metrics.bin)
[2024-10-09 18:26:28] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2024-10-09 18:26:28] Using the following download hosts for Public, Realm steamglobal
[2024-10-09 18:26:28] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-10-09 18:26:28] Verifying installation...
[2024-10-09 18:26:29] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/lx/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf0451840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf0450000
steamwebhelper.sh[8106]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8106]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8106]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8106]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8133]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 8184
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
libEGL warning: egl: failed to create dri2 screen
steamwebhelper.sh[8242]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8242]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8242]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8242]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8268]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
steamwebhelper.sh[8308]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8308]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8308]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8308]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8334]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
src/steamUI/steamuisharedjscontroller.cpp (653) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (653) : Failed creating offscreen shared JS context
10/09 18:26:51 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(8096)
10/09 18:26:51 Failed writing minidump, nothing to upload.
steamwebhelper.sh[8449]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8449]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8449]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8449]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8475]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
steamwebhelper.sh[8540]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8540]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8540]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8540]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8566]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
reaping pid: 8540 -- unknown
src/steamexe/main.cpp (297) : Assertion Failed: ReapProcess: waitid failed: 'No child processes'. Possibly leaking a zombie.

src/steamexe/main.cpp (297) : Assertion Failed: ReapProcess: waitid failed: 'No child processes'. Possibly leaking a zombie.

10/09 18:27:21 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(8096)
10/09 18:27:21 Failed writing minidump, nothing to upload.
steamwebhelper.sh[8653]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8653]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8653]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8653]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8680]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
reaping pid: 8653 -- unknown
src/steamexe/main.cpp (297) : Assertion Failed: ReapProcess: waitid failed: 'No child processes'. Possibly leaking a zombie.

src/steamexe/main.cpp (297) : Assertion Failed: ReapProcess: waitid failed: 'No child processes'. Possibly leaking a zombie.

steamwebhelper.sh[8713]: Using supervisor /home/lx/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[8713]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[8713]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[8713]: Starting steamwebhelper with Sniper steam runtime at /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[8739]: E: While reading a line from /home/lx/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/sniper_platform_0.20240618.92328/usr-mtree.txt.gz: Need more input
[2024-10-09 18:27:42] Shutdown
```
