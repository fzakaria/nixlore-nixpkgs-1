From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 07:10:30 +0000
Message-ID: <326402.rc1675417548@nixpkgs.nixlore.dev>
In-Reply-To: <326402.rc1675359029@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.rc1675359029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675417548
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, mkDerivation, fetchFromGitHub
> +{ lib, stdenv, mkDerivation, fetchFromGitHub, fetchpatch2

`fetchpatch` is “deprecated”; `fetchpatch2` is meant to be better but is backwards‐incompatible, so you have to opt in.

Ironically we probably need a `fetchpatch3`: https://github.com/NixOS/nixpkgs/issues/266556
