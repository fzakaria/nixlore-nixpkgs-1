From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsync: fix build
Date: Tue, 31 Dec 2024 08:23:22 +0000
Message-ID: <368971.rc1899980061@nixpkgs.nixlore.dev>
In-Reply-To: <368971.patch.071f88331374@nixpkgs.nixlore.dev>
References: <368971@nixpkgs.nixlore.dev> <368971.patch.071f88331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368971#discussion_r1899980061
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
> @@ -1,31 +1,47 @@
>  {
>    lib,
>    stdenv,
> -  fetchurl,
> +  fetchFromGitHub,
> +  fetchpatch2,

This is not used.
