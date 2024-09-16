From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fscryptctl: 1.0.0 -> 1.2.0
Date: Mon, 16 Sep 2024 10:57:34 +0000
Message-ID: <338344.rc1760936408@nixpkgs.nixlore.dev>
In-Reply-To: <338344.patch.840e9ca127fe@nixpkgs.nixlore.dev>
References: <338344@nixpkgs.nixlore.dev> <338344.patch.840e9ca127fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338344#discussion_r1760936408
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fscryptctl/package.nix b/pkgs/by-name/fs/fscryptctl/package.nix
> @@ -1,21 +1,28 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  pandoc,
> +}:
>  
>  stdenv.mkDerivation rec {

maybe we could take the opportunity to switch finalAttrs
