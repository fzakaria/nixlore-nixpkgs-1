From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nautilus-open-any-terminal: make module function properly
Date: Sat, 21 Sep 2024 08:00:09 +0000
Message-ID: <342104.c2365051441@nixpkgs.nixlore.dev>
In-Reply-To: <342104@nixpkgs.nixlore.dev>
References: <342104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342104#issuecomment-2365051441
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it also seems to be declared [here](https://github.com/NixOS/nixpkgs/blob/f7bfe794a79c69c01f2dce20fb7b287ae98a96eb/nixos/modules/services/x11/desktop-managers/gnome.nix#L446). If anyone wants to make a PR to remove it from this module, feel free.

https://github.com/NixOS/nixpkgs/pull/343447#pullrequestreview-2319684506

Removing the env var from this module completely would make this unusable on non GNOME setups. Should be guarded with `mkIf`
