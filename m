From: "CabalCrow" <CabalCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS GNOME Graphical installer, keyboard layout configuration issue.
Date: Sat, 16 Mar 2024 13:07:00 +0000
Message-ID: <296408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296408
X-GitHub-Login: CabalCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing NixOS via the provided GNOME graphical installer from the nixos.org/download site, does not set up the console keymap only xkb layout & variant.
This is not an issue when you have a desktop enviroment, however if you have selected no desktop enviroment in the settings you are unable to use your prefered layout straight from the login screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS via the GNOME graphical installer on a VM
2. Select a non qwerty keyboard variant in the installer settings, ex. English (Dvorak)
3. Select no desktop enviroment
4. Finish the installation
5. Boot into the machine and type

### Expected behavior
The installer should either provides an option for configuring, or automatically configure the consule to use the selected keyboard layout & variant via the ``console.useXkbConfig = true`` setting in the /etc/nixos/configuration.nix file prior to installation.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296408
