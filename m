From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sun, 24 Mar 2024 19:18:32 +0000
Message-ID: <297426.rc1536890280@nixpkgs.nixlore.dev>
In-Reply-To: <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1536890280
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,47 @@
> +{ fetchFromGitHub
> +, stdenv
> +, lib
> +, cmake
> +, gcc9
> +, clang_14
> +}:
> +stdenv.mkDerivation rec {

I prefer the finalAttrs pattern here.
