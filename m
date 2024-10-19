From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 09:15:35 +0000
Message-ID: <349472.rc1807255065@nixpkgs.nixlore.dev>
In-Reply-To: <349472.rc1807132612@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.rc1807132612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807255065
X-GitHub-Login: drupol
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

This is precisely that project https://pypi.org/project/torchbench/ that I would like to package here. How to make sure the project I see on Pypi is the one on Github?
