From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical installer ISOs are not accessible
Date: Mon, 02 Sep 2024 17:52:11 +0000
Message-ID: <339070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339070
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Users of screen readers cannot reliably install NixOS with the graphical installer ISOs.

### Steps To Reproduce
Boot the GNOME or Plasma installation ISOs and try to start a screen reader (e.g., with `Alt`+`F2` `orca` `Enter`). It may fail to start (because of not being present, or a strange timeout error), but even if it does start, it doesn’t read out our Qt‐based Calamares installer.

### Expected behavior
A screen reader reliably starts and can be used to interact with the installer.

### Notify maintainers
cc @K900 @ndarilek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339070
