From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.optimum: fix by relaxing dependency
Date: Wed, 31 Jul 2024 03:02:27 +0000
Message-ID: <331084.rc1697831109@nixpkgs.nixlore.dev>
In-Reply-To: <331084.patch.22238b5e38ee@nixpkgs.nixlore.dev>
References: <331084@nixpkgs.nixlore.dev> <331084.patch.22238b5e38ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331084#discussion_r1697831109
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
> @@ -39,6 +45,10 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  pythonRelaxDeps = [
> +    "transformers"
> +  ];

```suggestion
  pythonRelaxDeps = [ "transformers" ];
```
please respect `nixfmt-rfc-style`.
