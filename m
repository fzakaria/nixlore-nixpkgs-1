From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 16:24:14 +0000
Message-ID: <329667.rc1690108975@nixpkgs.nixlore.dev>
In-Reply-To: <329667.rc1690097893@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev> <329667.rc1690097893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#discussion_r1690108975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -26,20 +63,21 @@ python3Packages.buildPythonApplication rec {
>        --replace-fail "distutils.util" "setuptools.dist"

Yes but I'm just wondering what brings in setuptools as a dependency because it's not in rockcraft's `dependencies`.
