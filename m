From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 16:16:53 +0000
Message-ID: <329667.rc1690099664@nixpkgs.nixlore.dev>
In-Reply-To: <329667.rc1690097893@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev> <329667.rc1690097893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#discussion_r1690099664
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -26,20 +63,21 @@ python3Packages.buildPythonApplication rec {
>        --replace-fail "distutils.util" "setuptools.dist"

Seems like it's still used in `rockcraft` - at least for now: https://github.com/canonical/rockcraft/blob/8042e14b27120278cdf4ffd1d66447b439588857/rockcraft/utils.py#L25
