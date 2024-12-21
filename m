From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-unstable: Nerd fonts characters are blank in pkgs.nerd-fonts.jetbrains-mono
Date: Sat, 21 Dec 2024 20:30:09 +0000
Message-ID: <366979.c2558232315@nixpkgs.nixlore.dev>
In-Reply-To: <366979@nixpkgs.nixlore.dev>
References: <366979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366979#issuecomment-2558232315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://wiki.nixos.org/wiki/Fonts

> add pkgs.nerd-fonts.jetbrains-mono to your environment.

Simply adding font packages to `environment.systemPackages` isn't enough for them to show up in applications and they should be put in the `font.packages` option instead in the NixOS configuration.
