From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.49.0 -> 0.51.0
Date: Wed, 14 May 2025 17:58:23 +0000
Message-ID: <407079.rc2089467073@nixpkgs.nixlore.dev>
In-Reply-To: <407079.rc2089432204@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev> <407079.rc2089432204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079#discussion_r2089467073
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -87,11 +90,14 @@ buildPythonPackage rec {
>      "ignore::DeprecationWarning"
>    ];
>  
> -  meta = with lib; {

It does feel wierd, yet it seems to be a common pattern: ~2400 instances of `lib.maintainers.` v. 9400 instances of `lib.maintainers;`. I normally drop the `with` for a single maintainer entry but not multiples.
