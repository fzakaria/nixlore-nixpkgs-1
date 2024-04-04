From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Thu, 04 Apr 2024 19:05:44 +0000
Message-ID: <288422.rc1552276260@nixpkgs.nixlore.dev>
In-Reply-To: <288422.patch.e36b4564d286@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev> <288422.patch.e36b4564d286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#discussion_r1552276260
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanopb/package.nix b/pkgs/by-name/na/nanopb/package.nix
> @@ -0,0 +1,122 @@
> +{ stdenvNoCC
> +, callPackage
> +, fetchFromGitHub
> +, buildPackages
> +, lib
> +, enable_malloc ? false

I think the convention is to use camelCase, not snake_case, for package options.
