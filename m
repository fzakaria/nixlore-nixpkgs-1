From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmypaint: fix build
Date: Sat, 12 Jul 2025 10:39:40 +0000
Message-ID: <424557.rc2202501690@nixpkgs.nixlore.dev>
In-Reply-To: <424557.patch.295517fd0bfc@nixpkgs.nixlore.dev>
References: <424557@nixpkgs.nixlore.dev> <424557.patch.295517fd0bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424557#discussion_r2202501690
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmypaint/package.nix b/pkgs/by-name/li/libmypaint/package.nix
> @@ -28,12 +30,21 @@ stdenv.mkDerivation rec {
> [...]
> +    ./gettext-0.25.patch
> +  ];
> +
>    strictDeps = true;
>  
>    nativeBuildInputs = [
>      autoconf
>      automake

Presumably these can be dropped now.
