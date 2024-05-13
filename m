From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmldiff: refactor
Date: Mon, 13 May 2024 22:12:28 +0000
Message-ID: <310097.rc1599147726@nixpkgs.nixlore.dev>
In-Reply-To: <310097.rc1598416764@nixpkgs.nixlore.dev>
References: <310097@nixpkgs.nixlore.dev> <310097.rc1598416764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310097#discussion_r1599147726
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmldiff/default.nix b/pkgs/development/python-modules/xmldiff/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      hash = "sha256-GbAws/o30fC1xa2a2pBZiEw78sdRxd2PHrTtSc/j/GA=";
>    };

this is to properly support cross builds, and was implicit in `format = "setuptools"` ;)
