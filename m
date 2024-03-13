From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corrscope: 0.8.1 -> 0.9.0
Date: Wed, 13 Mar 2024 13:22:48 +0000
Message-ID: <295607.rc1523252739@nixpkgs.nixlore.dev>
In-Reply-To: <295607.patch.5475817996d3@nixpkgs.nixlore.dev>
References: <295607@nixpkgs.nixlore.dev> <295607.patch.5475817996d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295607#discussion_r1523252739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
> @@ -1,49 +1,39 @@
> [...]
>  }:
>  
> -mkDerivationWith python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "corrscope";
> -  version = "0.8.1";
> +  version = "0.9.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
