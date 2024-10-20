From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Themes folder for LXQt is read only (can't add custom themes)
Date: Sun, 20 Oct 2024 19:03:53 +0000
Message-ID: <350084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350084
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Themes folder for LXQt is read only (/run/current-system/sw/share/lxqt/themes). Themes normally would be dragged into this folder to be accessed by the theme picker.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Navigate to LXQt Themes in Appearance preferences
2. Right click and select "Show Themes Folder"
3. Drag theme folder in –> you can't because it is read only

### Expected behavior
Drag and drop themes into folder. I believe it is usually ~/.local/share/lxqt/themes/

I would expect from NixOS an option something along the lines of `services.xserver.desktopManager.lxqt.extraThemes = [path to user-selected directory];`. The contents would be added to the themes folder at /run/current-system/sw/share/lxqt/themes along with the default themes.

### Notify maintainers
@romildo

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350084
