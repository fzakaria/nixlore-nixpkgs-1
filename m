From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BoxBuddy BUG: Unable to launch apps from UI and also from the menu
Date: Sun, 08 Sep 2024 08:21:34 +0000
Message-ID: <340460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340460
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `distrobox v1.7.2.1` and `boxbuddy v2.2.4` on `NixOS 24.05` (`Gnome 46` + `XORG`)
I installed distrobox from the NixOS repository (not from Flathub).

I installed `Ubuntu 24.04` using BoxBuddy and added some apps...

When I try to open any of the installed applications using the UI, nothing happens.
Also when I send the apps to the menu and try to launch them from there, nothing happens.
**Also I do not get any error message..**
Only through the `Console` I am able to start all applications without problems.

![Bildschirmfoto vom 2024-09-07 15-45-21](https://github.com/user-attachments/assets/8057e433-cf52-48cd-89de-593e38b8b8e5)

This is my system:

![Fastfetch](https://github.com/user-attachments/assets/14f74736-5338-4f4e-862d-244f6df242ea)

The issue seems to be related to NixOS and not to BoxBuddy, check: https://github.com/Dvlv/BoxBuddyRS/issues/120

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340460
