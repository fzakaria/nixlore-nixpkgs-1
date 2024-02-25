From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Sun, 25 Feb 2024 11:08:06 +0000
Message-ID: <287805.rc1501796795@nixpkgs.nixlore.dev>
In-Reply-To: <287805.rc1501704668@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev> <287805.rc1501704668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#discussion_r1501796795
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -11,19 +11,16 @@
>  , trayEnabled ? systemdSupport
>  }:
>  
> -let
> -  wlroots = wlroots_0_16;

Should pin to `wlroots_0_17`, there will always be breaking changes before wlroots 1.0 is released

https://github.com/NixOS/nixpkgs/pull/245704#pullrequestreview-1553286765
