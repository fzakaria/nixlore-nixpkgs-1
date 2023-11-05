From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: correct kernelPatches.extraConfig documentation
Date: Sun, 05 Nov 2023 12:17:01 +0000
Message-ID: <262595.rc1382564600@nixpkgs.nixlore.dev>
In-Reply-To: <262595.patch.be8065759e22@nixpkgs.nixlore.dev>
References: <262595@nixpkgs.nixlore.dev> <262595.patch.be8065759e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262595#discussion_r1382564600
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -105,7 +105,8 @@ in
>              foo = true;                 # (may be checked by other NixOS modules, optional)
>            };
>  
> -          extraConfig = "CONFIG_FOO y"; # extra configuration options in string form
> +          extraConfig = "FOO y";        # extra configuration options in string form
> +                                        # (without the CONFIG_ prefix, optional)

is it optional or does it break the config ?
