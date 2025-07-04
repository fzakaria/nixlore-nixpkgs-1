From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Fri, 04 Jul 2025 18:36:20 +0000
Message-ID: <420916.rc2185920783@nixpkgs.nixlore.dev>
In-Reply-To: <420916.patch.6797d8a8d186@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.patch.6797d8a8d186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2185920783
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -62,10 +63,6 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> -    # AssertionError: assert (1 != 0) == False
> -    # TypeError: list indices must be integers or slices, not numpy.bool
> -    "test_long"
> -

This is the whole point of this PR
