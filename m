From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-typescript-api: init at 13.2.2
Date: Mon, 16 Jun 2025 18:59:51 +0000
Message-ID: <362472.rc2150662624@nixpkgs.nixlore.dev>
In-Reply-To: <362472.patch.8fc6b9d57215@nixpkgs.nixlore.dev>
References: <362472@nixpkgs.nixlore.dev> <362472.patch.8fc6b9d57215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362472#discussion_r2150662624
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    yarn-berry
> +    nodejs
> +  ];
> +
> +  missingHashes = ./missing-hashes.json;
> +  offlineCache = yarn-berry.fetchYarnBerryDeps {
> +    inherit (finalAttrs) src missingHashes;
> +    hash = "sha256-8zL5rWzEQHY1XOrykoABRuYmfKPPc1YH3n0b10Bk1uI=";

```suggestion
    hash = "sha256-pD/yx1DyccEWczvDQM+gseravu8eIqumOBuG65htYr8=";
```
Think this changed since you fixed the final newline in missing-hashes.json.
