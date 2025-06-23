From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] geoserver: 2.27.0 -> 2.27.1
Date: Mon, 23 Jun 2025 19:03:49 +0000
Message-ID: <419147.rc2162349685@nixpkgs.nixlore.dev>
In-Reply-To: <419147.rc2162254382@nixpkgs.nixlore.dev>
References: <419147@nixpkgs.nixlore.dev> <419147.rc2162254382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419147#discussion_r2162349685
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geoserver/package.nix b/pkgs/by-name/ge/geoserver/package.nix
> @@ -10,20 +10,14 @@
> [...]
> -  version = "2.27.0";
> +  version = "2.27.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/geoserver/GeoServer/${version}/geoserver-${version}-bin.zip";
> -    hash = "sha256-bhL+u+BoKgW2cwOXEzaq0h07dKFz9u9WB2jW8nAF0vI=";
> +    url = "mirror://sourceforge/geoserver/GeoServer/${finalAttrs.version}/geoserver-${finalAttrs.version}-bin.zip";
> +    hash = "sha256-7IrnznWa5NI/2gFHVTRQ0IerOkodStbr0aGpKPpeLQk=";

Now split into three commits (1 identical to the treewide, 2 cherry-picks).
