From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] xivlauncher-rb: init at 1.0.8.1
Date: Sat, 30 Mar 2024 19:36:43 +0000
Message-ID: <300311.rc1545483961@nixpkgs.nixlore.dev>
In-Reply-To: <300311.patch.99ee15e667b0@nixpkgs.nixlore.dev>
References: <300311@nixpkgs.nixlore.dev> <300311.patch.99ee15e667b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300311#discussion_r1545483961
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -1,19 +1,35 @@
> [...]
> +, useRbPatchedLauncher ? false }:
>  
>  let
> -  rev = "1.0.8";
> +  goatcorp = {
> +    version = "1.0.8";
> +    owner = "goatcorp";
> +    rev = "1.0.8";

Given that `version` and `rev` are the same in upstream XIVLauncher, is there a neater way to do this?
