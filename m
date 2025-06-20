From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.flask-security: fix python 3.13 compat
Date: Fri, 20 Jun 2025 18:42:21 +0000
Message-ID: <418456.rc2159508258@nixpkgs.nixlore.dev>
In-Reply-To: <418456.patch.51e4bf74fe96@nixpkgs.nixlore.dev>
References: <418456@nixpkgs.nixlore.dev> <418456.patch.51e4bf74fe96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418456#discussion_r2159508258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
> @@ -21,6 +22,14 @@ buildPythonPackage rec {
>      hash = "sha256-LpdPp5Gp74DSJqD1DJqwNeaMKdN5pEAUkxnKGYZcVis=";
>    };
>  
> +  patches = [
> +    # fix python3.13 compat
> +    (fetchpatch2 {
> +      url = "https://github.com/pallets-eco/flask-sqlalchemy-lite/commit/b4117beaa6caa0a5945d6e3451db8b80dc4cc8cf.patch?full_index=1";
> +      hash = "sha256-S0LGRJCoo0rHNk8K/XPcYl0C0QTruZhN02lC2KlKG+I=";

```suggestion
      hash = "sha256-zCeUWB3iuKqco030pULaRpRsIOpSRz9+VYxI/RQhIyw=";
```
not sure why the hash changed
