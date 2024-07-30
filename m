From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libliftoff_0_4: backport gcc-14 build fix
Date: Tue, 30 Jul 2024 05:49:18 +0000
Message-ID: <323407.rc1696345680@nixpkgs.nixlore.dev>
In-Reply-To: <323407.rc1696271601@nixpkgs.nixlore.dev>
References: <323407@nixpkgs.nixlore.dev> <323407.rc1696271601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323407#discussion_r1696345680
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libliftoff/default.nix b/pkgs/development/libraries/libliftoff/default.nix
> @@ -1,9 +1,9 @@
> -{ callPackage, fetchFromGitLab, ... }:
> +{ callPackage, fetchFromGitLab, fetchpatch }:
>  let
>    mkVariant =
> -    version: hash:
> +    version: hash: patches:

Switched to named arguments.
