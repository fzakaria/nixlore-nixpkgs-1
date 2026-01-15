From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Thu, 15 Jan 2026 10:50:15 +0000
Message-ID: <415886.rc2693903168@nixpkgs.nixlore.dev>
In-Reply-To: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2693903168
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${src.tag}/CHANGELOG.md";
> +    description = "Suite of Pydantic models matching the GeoJSON specification RFC 7946";
> +    homepage = "https://github.com/developmentseed/geojson-pydantic";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ deej-io ];

Can you add the geospatial team as well please?
```suggestion
    maintainers = with lib.maintainers; [ deej-io ];
   teams = [ lib.teams.geospatial ];
```
