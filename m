From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 22:15:39 +0000
Message-ID: <382636.rc1957427119@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957422437@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957422437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957427119
X-GitHub-Login: phaer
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

It should either be done on a best effort basis or be enforced by an automated check + tree-wide change at introduction.
Commenting on minor aesthetics during manual reviews is a waste of time IMO as it scales quite badly.
