From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.10.0-2.24124.2 -> 4.12.0-1.24378.2
Date: Mon, 29 Jul 2024 07:10:05 +0000
Message-ID: <330683.rc1694700062@nixpkgs.nixlore.dev>
In-Reply-To: <330683.rc1694317041@nixpkgs.nixlore.dev>
References: <330683@nixpkgs.nixlore.dev> <330683.rc1694317041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330683#discussion_r1694700062
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -1,87 +1,56 @@
> -{ lib, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
> +{ lib
> +, buildDotnetModule
> +, dotnetCorePackages
> +, stdenvNoCC
> +, testers
> +, roslyn-ls
> +,

b826e24611ac226a2b8bb59404bad8f60dca57fe
