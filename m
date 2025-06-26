From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim-ui: init at 3.7.1
Date: Thu, 26 Jun 2025 09:10:16 +0000
Message-ID: <420151.rc2168590598@nixpkgs.nixlore.dev>
In-Reply-To: <420151.patch.a4f9acfc071f@nixpkgs.nixlore.dev>
References: <420151@nixpkgs.nixlore.dev> <420151.patch.a4f9acfc071f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420151#discussion_r2168590598
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Debugging user interface for Nominatim geocoder.";
> +    homepage = "https://github.com/osm-search/nominatim-ui";
> +    license = lib.licenses.gpl2;
> +    teams = with lib; [ teams.geospatial ];
> +    changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${finalAttrs.version}";
```
