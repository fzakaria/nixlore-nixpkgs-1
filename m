From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Fri, 01 Dec 2023 11:23:15 +0000
Message-ID: <269359.c1835922015@nixpkgs.nixlore.dev>
In-Reply-To: <269359@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#issuecomment-1835922015
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269359` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wio

  13 packages built:

- dwl
- dwl.man
- grimblast
- hyprland
- hyprland.dev
- hyprland.man
- hyprshot
- tinywl
- waybar
- waybox
- wlroots (wlroots_0_17)
- wlroots.examples (wlroots_0_17.examples)
- xdg-desktop-portal-hyprland

---

This breaks https://github.com/NixOS/nixpkgs/blob/0da4150a0d5918a045120bb070cd521acfaea54f/pkgs/by-name/wi/wio/package.nix

Perhaps it can be bumped to its latest tag, as that one seems to use wlroots 17. See https://github.com/Rubo3/wio/commits/master, or specifically https://github.com/Rubo3/wio/commits/0.17.0

Edit: It looks like this was already raised in #268858
