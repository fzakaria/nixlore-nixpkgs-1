From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 13:10:19 +0000
Message-ID: <349472.rc1807323281@nixpkgs.nixlore.dev>
In-Reply-To: <349472.rc1807132612@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.rc1807132612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807323281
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

- [Pypi's `torchbench`](https://pypi.org/project/torchbench) is [paperswithcode/torchbench](https://github.com/paperswithcode/torchbench)
- [Pypi's `torchbenchmark`](https://pypi.org/project/torchbenchmark/) is [pytorch/benchmark](https://github.com/pytorch/benchmark)
