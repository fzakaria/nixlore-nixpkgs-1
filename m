From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Wed, 27 Mar 2024 12:12:55 +0000
Message-ID: <298687.rc1540990597@nixpkgs.nixlore.dev>
In-Reply-To: <298687.rc1536866581@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.rc1536866581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1540990597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -46,30 +46,14 @@ buildPythonPackage rec {
> [...]
> -    "slither.slither"
> -    "slither.slithir"
> -    "slither.solc_parsing"
> -    "slither.utils"
> -    "slither.visitors"
> -    "slither.vyper_parsing"
> -  ];
> +    HOME="$TEMP" $out/bin/slither --version

see https://github.com/NixOS/nixpkgs/blob/f0850972708cea377b39a03a52c8ae628868d191/doc/build-helpers/testers.chapter.md#check-a-program-version-using-all-the-default-values for help on how to do this
