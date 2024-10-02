From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencodetools: fix build
Date: Wed, 02 Oct 2024 10:28:29 +0000
Message-ID: <345860.rc1784274091@nixpkgs.nixlore.dev>
In-Reply-To: <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev> <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860#discussion_r1784274091
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bencodetools/default.nix b/pkgs/development/libraries/bencodetools/default.nix
> @@ -1,10 +1,11 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitLab,
> +  python3,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {

Could you put these kinds of style updates into a separate commit please?
