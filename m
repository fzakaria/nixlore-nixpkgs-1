From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: umu-launcher
Date: Thu, 21 Mar 2024 09:17:58 +0000
Message-ID: <297662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297662
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Previously known as ULWGL (Unified Linux Wine Game Launcher), umu-launcher aims launch any Windows game using the Steam runtime.

> This is a unified launcher for windows games on linux. It is essentially a copy of the Steam Linux Runtime/Steam Runtime Tools (https://gitlab.steamos.cloud/steamrt/steam-runtime-tools) that Valve uses for proton, with some modifications made so that it can be used outside of Steam.

This seems similar to `steam-run` from my understanding, in that the creators want it running underneath a launcher (Lutris/Heroic) while still being usable standalone. I have tried using it under `steam-run` and it seems to run games that crash when simply using proton-ge under `steam-run` on top of being nice and minimalistic for launching games from the command line.

Would this be packageable or would we simply need to run it using `steam-run`? The repo presents this as a standalone launcher--capable of launching games even without steam--so a standalone package seems viable.

> When you use umu-run to run a game, it uses the specified WINEPREFIX, proton version, executable, and arguements passed to it to run the game in proton, inside steam's runtime container JUST like if you were running the game through Steam, except now you're no longer limited to Steam's game library or forced to add the game to Steam's library, in fact, you don't even have to have steam installed.

**Metadata**

* homepage URL: https://github.com/Open-Wine-Components/umu-launcher
* source URL: https://github.com/Open-Wine-Components/umu-launcher
* license: GPL-3.0
* platforms: Linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297662
