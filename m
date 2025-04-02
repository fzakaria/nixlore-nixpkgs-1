From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Wed, 02 Apr 2025 14:26:31 +0000
Message-ID: <394116.rc2024947611@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2024947611
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Fast and memory-efficient routing engine for OpenStreetMap";
> +    homepage = "https://www.graphhopper.com/";
> +    changelog = "https://github.com/graphhopper/graphhopper/releases/tag/${version.patch}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.baileylu ];

As this is a geospatial package, please add the geospatial team as maintainers. The more we are, the better maintained this package will be!
