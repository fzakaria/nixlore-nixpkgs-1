From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nautilus-open-any-terminal: make module function properly
Date: Sat, 21 Sep 2024 03:02:04 +0000
Message-ID: <342104.c2364962315@nixpkgs.nixlore.dev>
In-Reply-To: <342104@nixpkgs.nixlore.dev>
References: <342104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342104#issuecomment-2364962315
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NAUTILUS_4_EXTENSION_DIR variable seems to have been defined in the nautilus package

Yeah, it also seems to be declared [here](https://github.com/NixOS/nixpkgs/blob/f7bfe794a79c69c01f2dce20fb7b287ae98a96eb/nixos/modules/services/x11/desktop-managers/gnome.nix#L446). If anyone wants to make a PR to remove it from this module, feel free.
