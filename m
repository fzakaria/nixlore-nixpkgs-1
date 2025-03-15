From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shairport-sync: add freeform config
Date: Sat, 15 Mar 2025 13:11:08 +0000
Message-ID: <363739.rc1996851938@nixpkgs.nixlore.dev>
In-Reply-To: <363739.patch.c38c90191599@nixpkgs.nixlore.dev>
References: <363739@nixpkgs.nixlore.dev> <363739.patch.c38c90191599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363739#discussion_r1996851938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -29,9 +30,44 @@ in
>  
>        package = lib.options.mkPackageOption pkgs "shairport-sync" { };
>  
> +      config =  mkOption {

Maybe this new freeform option should be named `settings`.
This would be more in line with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).
