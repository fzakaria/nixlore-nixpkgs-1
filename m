From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-schema-catalog-rs: init at 0.1.1
Date: Wed, 21 May 2025 16:26:08 +0000
Message-ID: <409475.rc2100716288@nixpkgs.nixlore.dev>
In-Reply-To: <409475.patch.72eaf394d30c@nixpkgs.nixlore.dev>
References: <409475@nixpkgs.nixlore.dev> <409475.patch.72eaf394d30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409475#discussion_r2100716288
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-schema-catalog-rs/package.nix b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-tMeRAFe4j7UnVojYsxVecRvyOnzytf7I7Qfp2al7WH4=";
> +
> +  passthru.tests = {
> +    run = callPackage ./test-run.nix { json-schema-catalog-rs = finalAttrs.finalPackage; };
> +  };
> +
> +  meta = {
> +    description = "A CLI for working with JSON Schema Catalogs";

```suggestion
    description = "CLI for working with JSON Schema Catalogs";
```
