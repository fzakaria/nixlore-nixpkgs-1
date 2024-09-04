From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Wed, 04 Sep 2024 18:14:34 +0000
Message-ID: <263120.rc1744230195@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.6d3cc7422121@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.6d3cc7422121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1744230195
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spnavcfg/default.nix b/pkgs/applications/misc/spnavcfg/default.nix
> @@ -1,33 +1,40 @@
> [...]
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  pkg-config,
> +  libspnav,
> +  qtbase,

I'd prefer if this needs qt5 to have that be encoded in the package, not in `all-packages.nix`.
