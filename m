From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Considering Removal of Deepin Desktop Environment (DDE)
Date: Thu, 03 Jul 2025 13:23:39 +0000
Message-ID: <422090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422090
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started porting the Deepin Desktop Environment in 2021, putting significant effort into making it work initially. I actively maintained it for quite a long time, but it's been nearly a year since the [last major update](https://github.com/NixOS/nixpkgs/pull/337842). Since then, I've only updated a few applications and made passive fixes for compilation issues.

Especially after the Qt 6.9 update, I quickly submitted patches to fix compilation issues. However, the system tray stopped working properly, severely affecting usability, forcing me to switch to KDE desktop. Although upstream recently fixed [this issue](https://github.com/NixOS/nixpkgs/pull/421158), I no longer use NixOS DDE myself.

As I'm still the only maintainer, and since switching to KDE, I cannot guarantee the quality of the DDE port. I don't recommend anyone continue using it.

The current NixOS port is for Deepin 23 desktop version, which is essentially unmaintained. Deepin 25 has now been released, but I don't have the time, energy, or interest to port the new DDE.

If anyone is willing to take over maintenance of DDE, you're very welcome. I can provide some help and guidance.

If there's still only me maintaining when NixOS 25.11 is released, I will completely remove all DDE-related packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422090
