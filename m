From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Window Buttons: kdecorations missing
Date: Tue, 31 Oct 2023 01:07:01 +0000
Message-ID: <264489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264489
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

![Screenshot_20231031_015950](https://github.com/NixOS/nixpkgs/assets/6344099/04c262b3-aec0-47fd-9237-ab6191db02e9)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install [libsForQt5.applet-window-buttons](https://search.nixos.org/packages?channel=23.05&show=libsForQt5.applet-window-buttons&from=0&size=50&sort=relevance&type=packages&query=window+button)
2. Try to apply them

### Additional context

I get the same issue, when I download the variant from the build in KDE Store (Get new widgets)

The library in question is [this one](https://github.com/KDE/kdecoration).

### Notify maintainers

@dotlambda

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264489
