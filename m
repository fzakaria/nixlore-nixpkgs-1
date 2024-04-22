From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: use system jemalloc
Date: Mon, 22 Apr 2024 13:29:11 +0000
Message-ID: <305996.rc1574761766@nixpkgs.nixlore.dev>
In-Reply-To: <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
References: <305996@nixpkgs.nixlore.dev> <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305996#discussion_r1574761766
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -1,14 +1,13 @@
> [...]
> +  installShellFiles,
> +  stdenv,
> +  Foundation,
> +  rust-jemalloc-sys,
> +  nix-update-script,
>  }:
> -
>  rustPlatform.buildRustPackage rec {

Most of the diff here has nothing to do with the actual change in the commit.
