From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 04:10:32 +0000
Message-ID: <304942.rc1569918563@nixpkgs.nixlore.dev>
In-Reply-To: <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1569918563
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen/package.nix b/pkgs/by-name/me/mednafen/package.nix
> @@ -1,33 +1,39 @@
> [...]
> +  libsndfile,
> +  pkg-config,
> +  stdenv,
> +  zlib,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

It was just fine with `rec` before. Why the change?
