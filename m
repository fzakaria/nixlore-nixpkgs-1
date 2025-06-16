From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-typescript-api: init at 13.2.2
Date: Mon, 16 Jun 2025 11:43:36 +0000
Message-ID: <362472.rc2149744925@nixpkgs.nixlore.dev>
In-Reply-To: <362472.patch.8fc6b9d57215@nixpkgs.nixlore.dev>
References: <362472@nixpkgs.nixlore.dev> <362472.patch.8fc6b9d57215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362472#discussion_r2149744925
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      repo = "swagger-typescript-api";
> +      rev = version;
> +      hash = "sha256-Ahb/6RfLBJXRL0eSTDp5KPBdtwisCnNnugJ09LsOUTA=";
> +    };
> +
> +    # Project use corepack and modern yarn (v4+), which has different lockfile format than yarn v1.
> +    # Use yarn/lockfile v1 for usage with mkYarnPackage and fetchYarnDeps.
> +    patches = [ ./yarnv1.patch ];

Have you tried the new yarn-berry fetcher? https://nixos.org/manual/nixpkgs/unstable/#javascript-yarn-v3-v4
