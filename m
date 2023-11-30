From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 13:08:44 +0000
Message-ID: <271166.rc1410649964@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410606336@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410606336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410649964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgfutils/default.nix b/pkgs/games/sgfutils/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, makeWrapper
> +, imagemagick
> +, makeFontsConf
> +}:
> +stdenv.mkDerivation
> +{
> +  pname = "sgfutils";
> +  version = "unstable-2017-11-27";

https://homepages.cwi.nl/~aeb/go/sgfutils/ offers a version 0.25, so there must have been some versioning. Please find out where we are in relation to that release.

> there are 1526 instances of unstable-YYYY-MM-DD versions throughout the repo

Yeah, the conventions on that were clarified recently, and all of those should be fixed at some point.
