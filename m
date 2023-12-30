From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add FSMRMP font package
Date: Sat, 30 Dec 2023 06:20:00 +0000
Message-ID: <277602.rc1438478844@nixpkgs.nixlore.dev>
In-Reply-To: <277602.r1799454372@nixpkgs.nixlore.dev>
References: <277602@nixpkgs.nixlore.dev> <277602.r1799454372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277602#discussion_r1438478844
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fsmrmp/default.nix b/pkgs/data/fonts/fsmrmp/default.nix
> @@ -0,0 +1,64 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, fetchurl
> +, pkgs

```suggestion
, python3
, fontforge
, unar
```
Do not use `pkgs` as a parameter. This is already being called by `callPackage`, so you will only need to add the needed packages.
