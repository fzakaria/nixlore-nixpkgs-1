From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Tue, 18 Jun 2024 08:51:09 +0000
Message-ID: <319516.rc1644091319@nixpkgs.nixlore.dev>
In-Reply-To: <319516.rc1643144384@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.rc1643144384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1644091319
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
> @@ -1,32 +1,44 @@
> [...]
> +, testers
> +, wstunnel
> +, nixosTests
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +let
>    pname = "wstunnel";

Right, I inlined it.
