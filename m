From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Tue, 20 Aug 2024 10:47:54 +0000
Message-ID: <308475.rc1723106526@nixpkgs.nixlore.dev>
In-Reply-To: <308475.rc1719955999@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.rc1719955999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1723106526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
> @@ -5,11 +5,10 @@
>    ...
>  }:
>  let
> -  xcfg = config.services.xserver;
>    dmcfg = config.services.displayManager;
>  in
>  {
> -  config = lib.mkIf (xcfg.enable || dmcfg.enable) {

> Nit: Not a necessary change, enlarging the diff.

Resolved (it's an old review comment of mine I only now noticed was still pending).
