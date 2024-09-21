From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Beyond All Reason
Date: Sat, 21 Sep 2024 22:09:22 +0000
Message-ID: <343597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343597
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Preferably the launcher for the Beyond All Reason game to keep it updated to the correct version to play multiplayer (the main point of the game and updates are frequent).**

Beyond All Reason is a multiplayer RTS based on Total Annihilation and using the Spring engine. I've played it on Windows and significantly enjoy it and would now like to be able to play it on NixOS.

I have had _some_ success with using the launcher appimage from the website in a nix-shell that includes the needed deps, and then manually using steam-run on the installed executable. There is an issue where the game seems to be outdated (?) as the lobby looks significantly older, provides different features for play with the main mode being "Test BAR" and multiplayer only possible through direct connect. This may be a bug in the launcher though and I will likely bring this up at least in the Discord.

**Metadata**

* homepage URL: https://www.beyondallreason.info/
* source URL: https://github.com/beyond-all-reason/Beyond-All-Reason (this is the game itself but it also has a lobby ("Choppy") and an Electron launcher to launch and update the game.
* license: gpl2 "though individual files can have their own license (specified in wupget:GetInfo)"
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343597
