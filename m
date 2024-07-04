From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:26:40 +0000
Message-ID: <318525.rc1665900008@nixpkgs.nixlore.dev>
In-Reply-To: <318525.rc1665897153@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.rc1665897153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665900008
X-GitHub-Login: Aleksanaa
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

I don't mean here, Uh, good question actually.
