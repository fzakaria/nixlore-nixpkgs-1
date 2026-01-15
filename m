From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Thu, 15 Jan 2026 10:57:42 +0000
Message-ID: <415886.rc2693925868@nixpkgs.nixlore.dev>
In-Reply-To: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2693925868
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dependencies = [ pydantic ];
> +
> +  pythonImportsCheck = [ "geojson_pydantic" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    shapely

shapely should be in `checkInputs`.
