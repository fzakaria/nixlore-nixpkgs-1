From: "BenjaminPalko" <BenjaminPalko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam unable to start (Failed to create symlink 18)
Date: Thu, 11 Jul 2024 15:29:53 +0000
Message-ID: <326336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326336
X-GitHub-Login: BenjaminPalko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to launch after setting up through configuration.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Steam following Wiki guide: https://nixos.wiki/wiki/Steam

### Expected behavior
Steam Launches

### Additional context
Running NixOS on Hyprland w/ Nvidia GPU

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.2662.249fbde2a178`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
❯ steam
steam.sh[9432]: Running Steam on nixos 24.05 64-bit
steam.sh[9432]: STEAM_RUNTIME is enabled automatically
setup.sh[9511]: Steam runtime environment up-to-date!
steam.sh[9432]: Can't find 'steam-runtime-check-requirements', continuing anyway
[2024-07-11 11:25:40] Startup - updater built Nov 22 2021 22:06:59
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
Installing breakpad exception handler for appid(steam)/version(0)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2024-07-11 11:25:40] Loading cached metrics from disk (/home/benjamin/.local/share/Steam/package/steam_client_metrics.bin)
[2024-07-11 11:25:40] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2024-07-11 11:25:40] Using the following download hosts for Public, Realm steamglobal
[2024-07-11 11:25:40] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:40] Checking for update on startup
[2024-07-11 11:25:40] Checking for available update...
[2024-07-11 11:25:40] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:40] Downloaded new manifest: /client/steam_client_ubuntu12 version 1718904662, installed version 0, existing pending version 0
[2024-07-11 11:25:40] Download Complete.
[2024-07-11 11:25:40] uninstalled manifest found in /home/benjamin/.local/share/Steam/package/steam_client_ubuntu12 (1).
[2024-07-11 11:25:40] Found pending update
[2024-07-11 11:25:40] Applying update...
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:41] Extracting package...
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:45] Error: Failed to create symlink 18 (package/tmp/ubuntu12_32/video/libavcodec.so.58_ -> ../libavcodec.so.58) - errno=17
[2024-07-11 11:25:45] Error: Failed to unzip package (/home/benjamin/.local/share/Steam/package/bins_codecs_ubuntu12.zip.vz.6592f3734983aaf25efdad3db98c8428a0dd6c1a_8752219)
[2024-07-11 11:25:45] Verifying installation...
[2024-07-11 11:25:45] Performing checksum verification of executable files
[2024-07-11 11:25:45] Unable to read and verify install manifest /home/benjamin/.local/share/Steam/package/steam_client_ubuntu12.installed
[2024-07-11 11:25:45] Verification complete
[2024-07-11 11:25:45] Downloading Update...
[2024-07-11 11:25:45] Checking for available update...
[2024-07-11 11:25:45] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2024-07-11 11:25:46] Downloaded new manifest: /client/steam_client_ubuntu12 version 1718904662, installed version 0, existing pending version 1718904662
[2024-07-11 11:25:46] Download Complete.
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:46] Extracting package...
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
[2024-07-11 11:25:50] Error: Failed to create symlink 18 (package/tmp/ubuntu12_32/video/libavcodec.so.58_ -> ../libavcodec.so.58) - errno=17
[2024-07-11 11:25:50] Error: Failed to unzip package (/home/benjamin/.local/share/Steam/package/bins_codecs_ubuntu12.zip.vz.6592f3734983aaf25efdad3db98c8428a0dd6c1a_8752219)
Failed to load steamui.so - dlerror(): steamui.so: cannot open shared object file: No such file or directory
[2024-07-11 11:25:52] Shutdown
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326336
