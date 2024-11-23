From: "aurecchia" <aurecchia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myst-docutils: fix failure in amsmath test
Date: Sat, 23 Nov 2024 14:58:18 +0000
Message-ID: <358446.rc1855207709@nixpkgs.nixlore.dev>
In-Reply-To: <358446.rc1855205443@nixpkgs.nixlore.dev>
References: <358446@nixpkgs.nixlore.dev> <358446.rc1855205443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358446#discussion_r1855207709
X-GitHub-Login: aurecchia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
> @@ -33,6 +33,8 @@ buildPythonPackage rec {
>      hash = "sha256-QbFENC/Msc4pkEOPdDztjyl+2TXtAbMTHPJNAsUB978=";
>    };
>  
> +  patches = [ ./fix-amsmath-test.patch ];

Updated it to use `fetchpatch`. Thanks for the suggestion!
