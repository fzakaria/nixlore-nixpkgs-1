From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{imagecodecs, sdflit, swcgeom}: init at {2025.3.30, 0.2.6, 0.19.3}
Date: Mon, 28 Apr 2025 12:24:02 +0000
Message-ID: <399413.rc2063547246@nixpkgs.nixlore.dev>
In-Reply-To: <399413.patch.c1d3a123a444@nixpkgs.nixlore.dev>
References: <399413@nixpkgs.nixlore.dev> <399413.patch.c1d3a123a444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399413#discussion_r2063547246
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      --replace-fail "/usr/include/openjpeg" "${openjpeg.dev}/include/openjpeg" \
> +      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib"
> +  '';
> +
> +  pythonImportsCheck = [
> +    "imagecodecs"
> +  ];
> +

Can you please check if there are tests?
If not, perhaps add a note on why tests are not run.
