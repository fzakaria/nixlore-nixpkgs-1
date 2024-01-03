From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable optional dependencies in Nautilus (and other GNOME packages)
Date: Wed, 03 Jan 2024 11:29:01 +0000
Message-ID: <278468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278468
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋🏻 hello everyone and Happy New Year!

Let me start with providing a bit of context. I am in the process of moving from Gentoo to NixOS as my daily driver. I have been using Nix for quite a while now on my work macOS based laptop and over the holiday period I finally decided to pull the plug and migrate my personal system to NixOS as well.

As a result I plan to heavily rely on overlays and turn off a lot of dependencies that I don't care about for many packages and build them locally. However, I noticed that quite a few packages in nixpkgs currently don't allow turning optional and runtime-only dependencies off. One such example is Nautilus with its dependency on `gnome-user-share`. I never use (or plan to use) sharing functionality and am really bothered by the fact it ends up pulling the apache webserver as a dependency.

This issue is a conversation started aiming to figure out if the maintainers are open to accept a bunch of changes making various things optional (but still enabled by default to preserve backwards compatibility), before I put any effort into actually making all the changes. Is that something people are okay and comfortable with?

Looking forward to hearing from you @bobby285271 @hedning @jtojnar @dasj19 @amaxine and thanks in advance!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278468
