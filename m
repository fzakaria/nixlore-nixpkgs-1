From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lzip: 1.23 -> 1.24
Date: Wed, 14 Feb 2024 10:20:26 +0000
Message-ID: <285341.rc1489235505@nixpkgs.nixlore.dev>
In-Reply-To: <285341.patch.96562a750e8e@nixpkgs.nixlore.dev>
References: <285341@nixpkgs.nixlore.dev> <285341.patch.96562a750e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285341#discussion_r1489235505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzip/package.nix b/pkgs/by-name/lz/lzip/package.nix
> @@ -7,12 +7,13 @@
>  
>  stdenv.mkDerivation rec {

maybe use finalAttrs convention instead of rec
