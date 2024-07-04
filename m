From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:22:39 +0000
Message-ID: <318525.rc1665897153@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665897153
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -1,9 +1,14 @@
> [...]
> +  ...
> +}:
>  
>  {
>    options.programs.clash-verge = {
>      enable = lib.mkEnableOption "Clash Verge";
> -    package = lib.mkPackageOption pkgs "clash-verge" {};
> +    package = lib.mkPackageOption pkgs "clash-verge-rev" { };

I think Aleksana recommended to use throw by default

cc @Aleksanaa
