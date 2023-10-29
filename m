From: "jl178" <jl178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 17:29:30 +0000
Message-ID: <264166.rc1375478765@nixpkgs.nixlore.dev>
In-Reply-To: <264166.rc1375468535@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.rc1375468535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375478765
X-GitHub-Login: jl178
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

Oh interesting, I didn't know this existed. Thanks!
