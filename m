From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: 0.12.0 -> 0.13.0
Date: Sat, 22 Mar 2025 21:48:18 +0000
Message-ID: <391981.rc2008953093@nixpkgs.nixlore.dev>
In-Reply-To: <391981.patch.9141f46cc970@nixpkgs.nixlore.dev>
References: <391981@nixpkgs.nixlore.dev> <391981.patch.9141f46cc970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391981#discussion_r2008953093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
> @@ -31,26 +30,6 @@ buildGoModule rec {
>      lvm2
>    ];
>  
> -  patches = [
> -    # fix scrolling
> -    # See https://github.com/wagoodman/dive/pull/447
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
