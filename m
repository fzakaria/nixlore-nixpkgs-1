From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maltego not launching
Date: Tue, 30 Jul 2024 19:10:02 +0000
Message-ID: <330846.c2259028631@nixpkgs.nixlore.dev>
In-Reply-To: <330846@nixpkgs.nixlore.dev>
References: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846#issuecomment-2259028631
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I cannot reproduce your issues. I tested it by using unstable NixOS images GNOME and by using:
```
export NIXPKGS_ALLOW_UNFREE=1
nix-shell -p maltego
```
or
```
export NIXPKGS_ALLOW_UNFREE=1
nix --extra-experimental-features "nix-command flakes" run github:nixos/nixpkgs/nixos-unstable-small#maltego --impure
```
seems to work well... Probably is there something weird on your configuration?

@SuperSandro2000 what do you think?
