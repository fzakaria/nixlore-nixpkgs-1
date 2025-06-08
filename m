From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdoc: 15.0.3 -> 15.0.4
Date: Sun, 08 Jun 2025 03:05:21 +0000
Message-ID: <414572.rc2134363195@nixpkgs.nixlore.dev>
In-Reply-To: <414572.rc2132914612@nixpkgs.nixlore.dev>
References: <414572@nixpkgs.nixlore.dev> <414572.rc2132914612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414572#discussion_r2134363195
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "mitmproxy";
>      repo = "pdoc";
>      rev = "v${version}";

tested with `--check`

Please help review my upcoming `rev`->`tag` treewide once we drop support for 24.11
