From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmldiff: refactor
Date: Mon, 13 May 2024 12:51:17 +0000
Message-ID: <310097.rc1598425616@nixpkgs.nixlore.dev>
In-Reply-To: <310097.rc1598416764@nixpkgs.nixlore.dev>
References: <310097@nixpkgs.nixlore.dev> <310097.rc1598416764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310097#discussion_r1598425616
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmldiff/default.nix b/pkgs/development/python-modules/xmldiff/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      hash = "sha256-GbAws/o30fC1xa2a2pBZiEw78sdRxd2PHrTtSc/j/GA=";
>    };

It is (also) needed as a runtime dependency for the executables - should it be added both to `build-system` and `dependencies`? I have verified it needs the latter for sure.
