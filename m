From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.49.0 -> 0.51.0
Date: Wed, 14 May 2025 17:38:40 +0000
Message-ID: <407079.rc2089432204@nixpkgs.nixlore.dev>
In-Reply-To: <407079.patch.950bf3aef402@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev> <407079.patch.950bf3aef402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079#discussion_r2089432204
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -87,11 +90,14 @@ buildPythonPackage rec {
>      "ignore::DeprecationWarning"
>    ];
>  
> -  meta = with lib; {

Removing the `with lib` here but then using `with lib.maintainers` below seems a bit counterintuitive, but it’s fine I guess.
