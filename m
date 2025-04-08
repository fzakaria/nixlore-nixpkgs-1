From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.filecheck: 0.0.24 -> 1.0.1
Date: Tue, 08 Apr 2025 16:30:23 +0000
Message-ID: <391568.rc2033589284@nixpkgs.nixlore.dev>
In-Reply-To: <391568.rc2005943439@nixpkgs.nixlore.dev>
References: <391568@nixpkgs.nixlore.dev> <391568.rc2005943439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391568#discussion_r2033589284
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -2,33 +2,33 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "mull-project";
> -    repo = "FileCheck.py";
> +    owner = "AntonLydike";
> +    repo = "filecheck";
>      tag = "v${version}";
> -    hash = "sha256-VbMlCqGd3MVpj0jEKjSGC2L0s/3e/d53b+2eZcXZneo=";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

In my local branch of nixpkgs I would generally try to build the package of which I want to get the hash of, and then it would throw an error message with the correct hash.

I generally use nix build for that, e.g. for this package it would be `nix build .#python3Packages.filecheck` which returns an error message with the correct hash in this case `sha256-orOfrXqIT/qgwPtEcuuJSK3fwmdRPjx4LmzTshxNN0I=`.
