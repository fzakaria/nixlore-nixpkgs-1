From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 13 Jun 2025 14:52:56 +0000
Message-ID: <415886.rc2145272345@nixpkgs.nixlore.dev>
In-Reply-To: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2145272345
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "developmentseed";
> +    repo = "geojson-pydantic";
> +    tag = version;
> +    hash = "sha256-SOo4Hs1WMUerMLMgjzUVuDkUXCuiStJ4P9iMSpUF8Uw=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];

```suggestion
  build-system = [ flit-core ];
```
