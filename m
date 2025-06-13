From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 13 Jun 2025 14:54:53 +0000
Message-ID: <415886.rc2145276221@nixpkgs.nixlore.dev>
In-Reply-To: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2145276221
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    shapely
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${version}/CHANGELOG.md";
> +    description = "geojson_pydantic provides a suite of Pydantic models matching the GeoJSON specification rfc7946. Those models can be used for creating or validating geojson data";

```suggestion
    description = "Suite of Pydantic models matching the GeoJSON specification RFC 7946";
```

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

If you want to add more information, feel free to use [`longDescription`](https://nixos.org/manual/nixpkgs/stable/#var-meta-longDescription).
