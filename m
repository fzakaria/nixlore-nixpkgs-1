From: "LRahlff" <LRahlff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locked Screen with the plasma desktop (Intel/AMD) ISO cant get unlocked
Date: Mon, 10 Jun 2024 12:15:39 +0000
Message-ID: <318782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318782
X-GitHub-Login: LRahlff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Once the screen locks (due to inactivity or shortcut) the screen cant get unlocked, because the authentication fails (i cant type no password in the password field)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download the iso (plasma, Intel/AMD)
2. Put it on the Ventoy-Stick
3. Boot from it
4. Lock the screen with Meta+L or wait until the screen is locked
5. Try to unlock the screen

### Expected behavior
I would expect to get to the last screen (maybe as with the gnome desktop) without the login prompt.

### Notify maintainers

### Metadata
ISO name: nixos-plasma6-24.05.1135.9b5328b7f761-x86_64-linux
If you really need it, i would restart the computer again and check it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318782
