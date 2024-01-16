From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: 0.9.2 -> 0.10.5
Date: Tue, 16 Jan 2024 08:45:42 +0000
Message-ID: <281245.rc1453096596@nixpkgs.nixlore.dev>
In-Reply-To: <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
References: <281245@nixpkgs.nixlore.dev> <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281245#discussion_r1453096596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-preview/package.nix b/pkgs/by-name/ty/typst-preview/package.nix
> @@ -1,41 +1,35 @@
> [...]
> -, libgit2
> -, openssl
> -, zlib
> -, stdenv
> -, darwin
> -}:
> +{ lib, rustPlatform, fetchFromGitHub, mkYarnPackage, fetchYarnDeps, pkg-config
> +, libgit2, openssl, zlib, stdenv, darwin }:

Can we keep one line per dependency please?
