From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.radios: 0.3.0 -> 0.3.1
Date: Wed, 13 Mar 2024 08:05:10 +0000
Message-ID: <295505.rc1522709596@nixpkgs.nixlore.dev>
In-Reply-To: <295505.patch.afea7eb53b16@nixpkgs.nixlore.dev>
References: <295505@nixpkgs.nixlore.dev> <295505.patch.afea7eb53b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295505#discussion_r1522709596
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -55,17 +51,18 @@ buildPythonPackage rec {
>      pyyaml
>      requests
>      rich
> -    termcolor

why removing these dependencies?
