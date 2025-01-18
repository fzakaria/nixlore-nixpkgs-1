From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lianad: 8.0 -> 9.0
Date: Sat, 18 Jan 2025 03:59:37 +0000
Message-ID: <374476.rc1920945272@nixpkgs.nixlore.dev>
In-Reply-To: <374476.rc1920868942@nixpkgs.nixlore.dev>
References: <374476@nixpkgs.nixlore.dev> <374476.rc1920868942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374476#discussion_r1920945272
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -8,19 +8,22 @@
> [...]
>  
> -  cargoHash = "sha256-/EkDAZPNka+vRWsAo4i/65lufUu8N/m8cfBsOInjaxQ=";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-nj7L4glbjevVd1ef6RUGPm4hpzeNdnsCLC01BOJj6kI=";
>  
>    buildInputs = [ udev ];
>  
> +  buildAndTestSubdir = "lianad";

The project moved to workspaces now so there’s only one lock file. This is how you build a workspace member.
