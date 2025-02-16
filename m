From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 22:12:02 +0000
Message-ID: <382636.rc1957426513@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957422437@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957422437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957426513
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,23 +2,26 @@
> [...]
>    buildPythonPackage,
>    fetchPypi,
> -  hatchling,
> +  setuptools,
>    pythonOlder,
>  }:
> -
>  buildPythonPackage rec {

Ah I see, argument order should only be done in new packages or reordered in refactors.
