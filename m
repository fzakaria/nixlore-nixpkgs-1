From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmtiles: add geospatial team as maintainer
Date: Fri, 06 Sep 2024 04:51:58 +0000
Message-ID: <339256.rc1746507351@nixpkgs.nixlore.dev>
In-Reply-To: <339256.patch.f0d9cf51c035@nixpkgs.nixlore.dev>
References: <339256@nixpkgs.nixlore.dev> <339256.patch.f0d9cf51c035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339256#discussion_r1746507351
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmtiles/package.nix b/pkgs/by-name/pm/pmtiles/package.nix
> @@ -22,7 +22,7 @@ buildGoModule rec {
>      description = "Single-file utility for creating and working with PMTiles archives";
>      homepage = "https://github.com/protomaps/go-pmtiles";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.theaninova ];
> +    maintainers = with maintainers; teams.geospatial.members ++ [ theaninova ];

```suggestion
    maintainers = teams.geospatial.members ++ (with maintainers; [ theaninova ]);
```
