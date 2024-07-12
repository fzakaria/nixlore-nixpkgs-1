From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 06:01:11 +0000
Message-ID: <326402.rc1675359029@nixpkgs.nixlore.dev>
In-Reply-To: <326402.patch.edc7668a6c24@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.patch.edc7668a6c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675359029
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, mkDerivation, fetchFromGitHub
> +{ lib, stdenv, mkDerivation, fetchFromGitHub, fetchpatch2

Why is `fetchpatch2` used here?
