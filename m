From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix CVE-2025-5278
Date: Fri, 30 May 2025 16:33:26 +0000
Message-ID: <412276.rc2116234165@nixpkgs.nixlore.dev>
In-Reply-To: <412276.rc2115369790@nixpkgs.nixlore.dev>
References: <412276@nixpkgs.nixlore.dev> <412276.rc2115369790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412276#discussion_r2116234165
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -124,6 +132,8 @@ stdenv.mkDerivation rec {
>      [
>        perl
>        xz.bin
> +      autoconf
> +      automake

Thought of that approach, guess it's the path forward 😅
