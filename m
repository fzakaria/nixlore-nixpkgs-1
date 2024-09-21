From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 21 Sep 2024 06:26:13 +0000
Message-ID: <330303.rc1769487029@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1769487029
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -46,20 +59,34 @@ stdenv.mkDerivation rec {
> [...]
> -    cmake
> -    llvm
> -    python3
> -    perl
> -    pkg-config
> -    rsync
> +  patches = [
> +    (fetchpatch {

A commit why this patch is necessary and whether it can be removed with the next or future update would be helpful.
