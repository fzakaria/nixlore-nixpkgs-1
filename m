From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 13:12:02 +0000
Message-ID: <349472.rc1807323525@nixpkgs.nixlore.dev>
In-Reply-To: <349472.rc1807132612@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.rc1807132612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807323525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchbench/default.nix b/pkgs/development/python-modules/torchbench/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  requests,
> +  submitit,
> +  tabulate,
> +  transformers,
> +}:
> +
> +buildPythonPackage {
> +  pname = "torchbench";

If you would like to package `torchbench` (the first one), you have to use `fetchPypi` as they unfortunarely [don't tag released on GitHub](https://github.com/paperswithcode/torchbench/tags).
