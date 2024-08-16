From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Fri, 16 Aug 2024 15:14:42 +0000
Message-ID: <308475.rc1719982424@nixpkgs.nixlore.dev>
In-Reply-To: <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1719982424
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1531,7 +1531,6 @@
>    ./services/x11/display-managers/startx.nix
>    ./services/x11/display-managers/sx.nix
>    ./services/x11/display-managers/xpra.nix
> -  ./services/x11/extra-layouts.nix

This file wasn't removed from the repo.
