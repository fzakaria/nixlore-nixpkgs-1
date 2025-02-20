From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spectra: 0.0.11 -> 0.1.0
Date: Thu, 20 Feb 2025 22:59:20 +0000
Message-ID: <381875.rc1964474717@nixpkgs.nixlore.dev>
In-Reply-To: <381875.patch.b872d76484b1@nixpkgs.nixlore.dev>
References: <381875@nixpkgs.nixlore.dev> <381875.patch.b872d76484b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381875#discussion_r1964474717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -1,40 +1,29 @@
> [...]
> -  ];
> -
>    build-system = [
>      setuptools
>    ];
>  
> -  propagatedBuildInputs = [ colormath ];
> +  propagatedBuildInputs = [ colormath2 ];

```suggestion
  dependencies = [ colormath2 ];
```
