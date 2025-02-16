From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 22:07:43 +0000
Message-ID: <382636.rc1957425623@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957422437@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957422437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957425623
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

This PR does neither touch the order nor the attribute, so it doesn't change the status quo here.
You are free to open a separate PR or invest time into writing either policy or ideally an automated check if this is something you care about.
