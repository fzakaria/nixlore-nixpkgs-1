From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Sun, 16 Mar 2025 11:18:12 +0000
Message-ID: <389848.rc1997562912@nixpkgs.nixlore.dev>
In-Reply-To: <389848.rc1997562531@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.rc1997562531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r1997562912
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  openssl,
> +  pkg-config,
> +  rust-jemalloc-sys,
> +  rustPlatform,
> +  stdenv,

most of the package is taken from `nix-init`
