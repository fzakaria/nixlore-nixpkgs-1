From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib does not support builds for Qt6 required for Wayland
Date: Sun, 26 May 2024 18:46:03 +0000
Message-ID: <314915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314915
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Matplotlib package currently has a `enableQt` flag that adds pyqt5 to the build. Using Matplotlib Qt on Wayland requires the use of pyqt6 instead. Adding another flag that added pyqt6 to the build would allow qt support on Wayland.

### Notify maintainers

@lovek323 
@veprbl 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314915
