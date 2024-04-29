From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: use module system to combine settings option
Date: Mon, 29 Apr 2024 06:47:53 +0000
Message-ID: <304373.rc1582605180@nixpkgs.nixlore.dev>
In-Reply-To: <304373.rc1572815408@nixpkgs.nixlore.dev>
References: <304373@nixpkgs.nixlore.dev> <304373.rc1572815408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304373#discussion_r1582605180
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -226,7 +226,7 @@ in {
>        };
>  
>        settings = mkOption {
> -        type = types.attrs;
> +        type = types.submodule { freeformType = types.attrs; };

Merged ✅
