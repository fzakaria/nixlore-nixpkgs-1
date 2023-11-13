From: "mairs8" <mairs8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android Emulator not working on NixOS unstable
Date: Mon, 13 Nov 2023 08:49:43 +0000
Message-ID: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176
X-GitHub-Login: mairs8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to run emulator in android studio but getting error "The emulator process for AVD has terminated". I have installed the `android-studio` package in home-manger. Android studio opens but it is just the emulator that is not working.

Is there any additional configuration i need to declare in my nix files in order to get the emulator to run?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `android-studio` package to home-manager and run `home-manager switch`.
2. Launch Android Studio.
3. Open new project. 
4. Run app

### Expected behavior
Android Emulator should launch and show on screen. 

### Notify maintainers
@alapshin

### Metadata
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Some other points that I think could be causing the issue:
- do i need to change any environment variables.
- do i need to change any setting in android studio e.g. to make sure it works with the nixos file hierachy.
- i do not have Wifi working. i know this is needed for a physical device but didn't think i need this for an avd.
- I am using hyprland desktop which is Wayland compositor (the emulator was working on my arch + hyprland setup however).
- I am using flakes and home-manager.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267176
