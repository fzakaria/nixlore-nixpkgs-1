From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS live ISO storage and settings persistence
Date: Thu, 04 Jan 2024 15:37:39 +0000
Message-ID: <278719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The image being an immutable ISO is rather silly nowadays, when virtually everyone is writing these images to USB sticks.
Nonetheless, I suppose we do want to keep supporting the immutable media use case. Ideally we can keep the same image. I don't know how other distros implement this, but they support it and we're lagging behind them by years.

Benefits:
- Remembers wifi password
- Remembers keyboard configuration
- Allows the installer to be treated exactly as any other NixOS system (given the right generated file system config, of course)
  - No need for imperative package management
- Remembers any other non-trivial customization

See also [short discussion on matrix](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$2qU9XP13TT_sZj0Ckf09FGmPAFRBJWDh72wExWPpWiA?via=nixos.org&via=matrix.org&via=tchncs.de).

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278719
