From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam no longer starts - complains about issue with steamwebhelper
Date: Fri, 06 Dec 2024 18:37:33 +0000
Message-ID: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Steam no longer launches.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Try to open Steam
2. Wait a while
3. Notice the window, complaining about steamwebhelper

## Expected behavior

Steam should open normally.

## Screenshots

![2024-12-06_19-33-28-screenshot](https://github.com/user-attachments/assets/fc9c9eb2-642a-483e-a98f-a6b366570e91)

## Additional context

I'm not entirely certain but this may be since I upgraded to 24.11.

- GPU: amd
- Graphical Shell: Hyprland (wayland)

## Metadata
```
fetching path input 'path:/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/josh/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/josh/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/josh/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/josh/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5fpjpa356qcpljidymbalqxq47yjp9lm-lix-2.91.1/share`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`
```
## Logs
```
❯ steam
steam.sh[1431798]: Running Steam on nixos 24.11 64-bit
steam.sh[1431798]: STEAM_RUNTIME is enabled automatically
setup.sh[1432367]: Steam runtime environment up-to-date!
steam.sh[1431798]: Steam client's requirements are satisfied
tid(1432853) burning pthread_key_t == 0 so we never use it
[2024-12-06 19:31:55] Startup - updater built Feb 23 2024 20:15:55
[2024-12-06 19:31:55] Startup - Steam Client launched with: '/home/josh/.local/share/Steam/ubuntu12_32/steam'
12/06 19:31:56 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(1432853)
[2024-12-06 19:31:56] Loading cached metrics from disk (/home/josh/.local/share/Steam/package/steam_client_metrics.bin)
[2024-12-06 19:31:56] Using the following download hosts for Public, Realm steamglobal
[2024-12-06 19:31:56] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2024-12-06 19:31:56] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2024-12-06 19:31:56] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-12-06 19:31:56] Suppressing Steam update

Steam logging initialized: directory: /home/josh/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xe88d5840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xe88d4000
steamwebhelper.sh[1440111]: === Fr 6. Dez 19:32:10 CET 2024 ===
steamwebhelper.sh[1440111]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/josh/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
CAppInfoCacheReadFromDiskThread took 204 milliseconds to initialize
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 1442504
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
src/steamUI/steamuisharedjscontroller.cpp (546) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (546) : Failed creating offscreen shared JS context
12/06 19:32:43 Init: Installing breakpad exception handler for appid(steam)/version(1.0)/tid(1432853)
assert_20241206193243_29.dmp[1458558]: Uploading dump (out-of-process)
/tmp/dumps/assert_20241206193243_29.dmp
assert_20241206193243_29.dmp[1458558]: Finished uploading minidump (out-of-process): success = yes
assert_20241206193243_29.dmp[1458558]: response: CrashID=bp-50977989-f90d-4c32-9e8d-902512241206
assert_20241206193243_29.dmp[1458558]: file ''/tmp/dumps/assert_20241206193243_29.dmp'', upload yes: ''CrashID=bp-50977989-f90d-4c32-9e8d-902512241206''
steamwebhelper.sh[1460191]: === Fr 6. Dez 19:32:49 CET 2024 ===
steamwebhelper.sh[1460191]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/josh/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
BRefreshApplicationsInLibrary 1: 2ms
src/steamUI/steamuisharedjscontroller.cpp (546) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (546) : Failed creating offscreen shared JS context
steamwebhelper.sh[1488653]: === Fr 6. Dez 19:33:48 CET 2024 ===
steamwebhelper.sh[1488653]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/josh/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
```
## Notify maintainers

@Atemu @K900 @mkg20001

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362525
