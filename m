From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python3-application: 3.0.6 -> 3.0.9, add NGI team
Date: Fri, 04 Jul 2025 20:51:18 +0000
Message-ID: <421509.rc2186104587@nixpkgs.nixlore.dev>
In-Reply-To: <421509.patch.dfcb217fd0e0@nixpkgs.nixlore.dev>
References: <421509@nixpkgs.nixlore.dev> <421509.patch.dfcb217fd0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421509#discussion_r2186104587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -3,13 +3,14 @@
> [...]
>    twisted,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python3-application";
> -  version = "3.0.6";
> +  version = "3.0.9";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
