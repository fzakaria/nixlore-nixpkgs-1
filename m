From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 17 Apr 2026 18:23:03 +0000
Message-ID: <415886.rc3102405381@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r3102405381
X-GitHub-Login: thunze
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

I encourage you to open an issue to discuss this further. Maybe some contributors with relevant background knowledge can clarify this :)
