From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Sat, 25 Nov 2023 03:37:19 +0000
Message-ID: <266260.c1826203275@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1826203275
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's a PR that's trying to fix this (see #268499) it's probably just a matter of waiting for it to be merged.

That said, I'm not sure whether that's the only problem, I think something else might be going on. I still don't have a steam window appearing when launching it with the fix from that PR.


I'm getting the following output
```
$ steam                                                                                                                                                                         
steam.sh[2472427]: Running Steam on nixos 23.05 64-bit
steam.sh[2472427]: STEAM_RUNTIME is enabled automatically
setup.sh[2472505]: Steam runtime environment up-to-date!
steam.sh[2472427]: Steam client's requirements are satisfied
[2023-11-24 19:35:48] Startup - updater built Nov 16 2023 18:22:28
[2023-11-24 19:35:48] Startup - Steam Client launched with: '/home/shaun/.local/share/Steam/ubuntu12_32/steam'
11/24 19:35:48 Init: Installing breakpad exception handler for appid(steam)/version(1700160213)/tid(2472541)
[2023-11-24 19:35:48] Loading cached metrics from disk (/home/shaun/.local/share/Steam/package/steam_client_metrics.bin)
[2023-11-24 19:35:48] Using the following download hosts for Public, Realm steamglobal
[2023-11-24 19:35:48] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-11-24 19:35:48] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-11-24 19:35:48] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-11-24 19:35:48] Verifying installation...
[2023-11-24 19:35:48] Verification complete

Steam logging initialized: directory: /home/shaun/.local/share/Steam/logs

/nix/store/5040pwl69y5y53krr85kv00gyn8xjp19-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/5040pwl69y5y53krr85kv00gyn8xjp19-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf68e27b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf68e0fa0
steamwebhelper.sh[2472805]: Runtime for steamwebhelper: defaulting to /home/shaun/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[2472805]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 94 milliseconds to initialize
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 2473096
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
BRefreshApplicationsInLibrary 1: 1ms
```
