From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.property-cached: init at 1.6.4
Date: Fri, 27 Jun 2025 13:50:19 +0000
Message-ID: <417884.rc2172092136@nixpkgs.nixlore.dev>
In-Reply-To: <417884.patch.e9c52b5ce993@nixpkgs.nixlore.dev>
References: <417884@nixpkgs.nixlore.dev> <417884.patch.e9c52b5ce993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417884#discussion_r2172092136
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pythonImportsCheck = [ "property_cached" ];
> +
> +  meta = {
> +    description = "Decorator for caching properties in classes";
> +    homepage = "https://github.com/althonos/property-cached";
> +    changelog = "https://github.com/althonos/property-cached/blob/v${version}/CHANGELOG.rst";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.unix;

```suggestion
```

Seems like pure python library?
