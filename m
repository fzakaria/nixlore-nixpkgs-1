From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.brother-ql: switch to maintained fork
Date: Fri, 06 Sep 2024 20:19:45 +0000
Message-ID: <328273.rc1747671578@nixpkgs.nixlore.dev>
In-Reply-To: <328273.patch.5bc1418a2b31@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev> <328273.patch.5bc1418a2b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273#discussion_r1747671578
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
> @@ -10,36 +10,30 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "brother-ql";
> -  version = "0.9.4";
> -  format = "setuptools";
> +  version = "0.11.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters

this will use newer pypa infra to build packages
