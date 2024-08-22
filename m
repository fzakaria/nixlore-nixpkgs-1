From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygeoip: drop
Date: Thu, 22 Aug 2024 14:27:29 +0000
Message-ID: <330509.rc1727167977@nixpkgs.nixlore.dev>
In-Reply-To: <330509.patch.33f43c502df0@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev> <330509.patch.33f43c502df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509#discussion_r1727167977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -28,43 +29,48 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> 
> -  postCheck = ''
> -    popd
> -  '';
> +  disabledTests = [
> +    # requires network access
> +

```suggestion
```
