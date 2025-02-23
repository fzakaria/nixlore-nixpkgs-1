From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Failed to load steamui.so
Date: Sun, 23 Feb 2025 22:51:26 +0000
Message-ID: <384622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384622
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Steam (stable, version 1738026274) fails to open with the fatal error listed below

### Steps to reproduce

Run `steam` from cli, or the .desktop launcher

### Expected behaviour

It's expected to launch

### Screenshots

![Image](https://github.com/user-attachments/assets/bc54b115-1567-482f-b7dc-dc54cd422ad1)

### Relevant log output

```console
steam.sh[37109]: Running Steam on nixos 25.05 64-bit
steam.sh[37109]: STEAM_RUNTIME is enabled automatically
setup.sh[37168]: Steam runtime environment up-to-date!
steam.sh[37109]: Log already open
steam.sh[37109]: Using supervisor /home/dinckelman/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steam.sh[37109]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-02-23 23:39:54] Startup - updater built Jan 28 2025 00:50:36
[2025-02-23 23:39:54] Startup - Steam Client launched with: '/home/dinckelman/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
02/23 23:39:54 minidumps folder is set to /tmp/dumps
02/23 23:39:54 Init: Installing breakpad exception handler for appid(steam)/version(1738026274)/tid(37228)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2025-02-23 23:39:54] Loading cached metrics from disk (/home/dinckelman/.local/share/Steam/package/steam_client_metrics.bin)
[2025-02-23 23:39:54] Using the following download hosts for Public, Realm steamglobal
[2025-02-23 23:39:54] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2025-02-23 23:39:54] 2. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2025-02-23 23:39:54] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-02-23 23:39:54] Checking for update on startup
[2025-02-23 23:39:54] Checking for available updates...
[2025-02-23 23:39:54] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2025-02-23 23:39:54] Manifest download: send request
[2025-02-23 23:39:54] Manifest download: waiting for download to finish
[2025-02-23 23:39:55] Manifest download: finished
[2025-02-23 23:39:55] Download skipped: /steam_client_ubuntu12 version 1738026274, installed version 1738026274, existing pending version 0
[2025-02-23 23:39:55] Nothing to do
[2025-02-23 23:39:55] Verifying installation...
[2025-02-23 23:39:55] Performing checksum verification of executable files
[2025-02-23 23:39:55] Verification complete
UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libmount.so.1: version `MOUNT_2_40' not found (required by /lib32/libgio-2.0.so.0)
Failed to load steamui.so - dlerror(): (null)
[2025-02-23 23:40:08] Shutdown
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.3-cachyos, NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0`

### Notify maintainers

@Atemu @K900 @mkg20001 @jagajaga 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384622
