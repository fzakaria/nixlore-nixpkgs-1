From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 13 Jun 2025 14:53:22 +0000
Message-ID: <415886.rc2145273152@nixpkgs.nixlore.dev>
In-Reply-To: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2145273152
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    shapely
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${src.tag}/CHANGELOG.md";
```
