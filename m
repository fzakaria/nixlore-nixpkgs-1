From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi: 0.23.0 -> 0.24.2
Date: Wed, 19 Jun 2024 19:05:31 +0000
Message-ID: <319466.rc1646609669@nixpkgs.nixlore.dev>
In-Reply-To: <319466.patch.cdf86e638cec@nixpkgs.nixlore.dev>
References: <319466@nixpkgs.nixlore.dev> <319466.patch.cdf86e638cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319466#discussion_r1646609669
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -72,7 +72,10 @@ rustPlatform.buildRustPackage rec {
>      "--skip=test_purl_are_added_for_pypi"
>  
>      # `/usr/bin/env` required

maybe outside of the scope for this PR, but `/bin/sh` and `/usr/bin/env` are the two paths guaranteed in nix/nixos. Can you expand on this comment?
