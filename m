From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-sql-cst: init at 0.12.2
Date: Fri, 01 Aug 2025 01:26:42 +0000
Message-ID: <376044.rc2246687240@nixpkgs.nixlore.dev>
In-Reply-To: <376044.patch.d0e1fd731217@nixpkgs.nixlore.dev>
References: <376044@nixpkgs.nixlore.dev> <376044.patch.d0e1fd731217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376044#discussion_r2246687240
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  # Causes the build to fail due to dependencies not available offline
> +  dontNpmPrune = true;
> +
> +  meta = {
> +    description = "Prettier SQL plugin that uses sql-parser-cst";
> +    homepage = "https://github.com/nene/prettier-plugin-sql-cst?tab=readme-ov-file";

```suggestion
    homepage = "https://github.com/nene/prettier-plugin-sql-cst";
    changelog = "https://github.com/nene/prettier-plugin-sql-cst/releases/tag/v${finalAttrs.version}";
```
