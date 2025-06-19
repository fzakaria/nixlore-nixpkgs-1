From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.property-cached: init at 1.6.4
Date: Thu, 19 Jun 2025 12:12:52 +0000
Message-ID: <417884.rc2156870213@nixpkgs.nixlore.dev>
In-Reply-To: <417884.patch.e9c52b5ce993@nixpkgs.nixlore.dev>
References: <417884@nixpkgs.nixlore.dev> <417884.patch.e9c52b5ce993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417884#discussion_r2156870213
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --replace 'import pkg_resources' "" \
> +      --replace '__version__ = ' '__version__ = "${version}" # '
> +  '';
> +
> +  pythonImportsCheck = [ "property_cached" ];
> +
> +  meta = {
> +    description = "A (better) decorator for caching properties in classes (forked from cached-property).";

```suggestion
    description = "Decorator for caching properties in classes";
```
