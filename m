From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 16:26:07 +0000
Message-ID: <264166.rc1375468535@nixpkgs.nixlore.dev>
In-Reply-To: <264166.r1702988700@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.r1702988700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375468535
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airlift/default.nix b/pkgs/development/python-modules/airlift/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, poetry-core, argparse, halo, pyyaml, hiyapyco, jinja2, dotmap, requests
> +, kubernetes-helm, kind, docker, pythonOlder, buildPythonPackage
> +, fetchFromGitHub }:
> +
> +buildPythonPackage rec {

Is this package a library?
If not, we should use `buildPythonApplication` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function

Also, this section is helpful for you.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
