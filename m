From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 07 Jul 2025 15:54:53 +0000
Message-ID: <421313.rc2190470120@nixpkgs.nixlore.dev>
In-Reply-To: <421313.patch.5081c3fe74a1@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.patch.5081c3fe74a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2190470120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
> @@ -13,10 +13,11 @@ buildPythonPackage rec {
> [...]
> -  src = fetchPypi {
> -    pname = "ruamel.yaml";
> -    inherit version;
> -    hash = "sha256-IMhqsprCFT+ApCjhJUqK32htM4PfBEkFFMo7eaNi21g=";
> +  src = fetchhg {
> +    url = "http://hg.code.sf.net/p/ruamel-yaml/code";
> +    # tag = version;
> +    rev = version;

```suggestion
    rev = version;
```
