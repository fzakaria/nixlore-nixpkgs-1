From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/libraries: remove unused fetchpatch and other arguments
Date: Tue, 21 May 2024 14:35:25 +0000
Message-ID: <313402.rc1608447962@nixpkgs.nixlore.dev>
In-Reply-To: <313402.patch.e3a28243e17f@nixpkgs.nixlore.dev>
References: <313402@nixpkgs.nixlore.dev> <313402.patch.e3a28243e17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313402#discussion_r1608447962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
> @@ -1,5 +1,4 @@
> -{ lib, stdenv, fetchurl, fetchpatch
> -, autoreconfHook
> +{ lib, stdenv, fetchurl

autoreconfHook is also not used
