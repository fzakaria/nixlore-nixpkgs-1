From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 18 Jun 2024 12:29:03 +0000
Message-ID: <317739.rc1644383519@nixpkgs.nixlore.dev>
In-Reply-To: <317739.r2125385705@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.r2125385705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1644383519
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -342,8 +342,8 @@ stdenv.mkDerivation (finalAttrs: {
>  })
>  ```
>  
> -NOTE: It is highly recommended to use a pinned version of pnpm (i.e. `pnpm_8` or `pnpm_9`), to increase future reproducibility. It might also be required to use an older version, if the package needs support for a certain lock file version.
> -
> +It is highly recommended to use a pinned version of pnpm (i.e. `pnpm_8` or `pnpm_9`), to increase future reproducibility. It might also be required to use an older version, if the package needs support for a certain lock file version. The fetchDeps hook will abort, if the used pnpm version is to old.

Typo
```suggestion
It is highly recommended to use a pinned version of pnpm (i.e. `pnpm_8` or `pnpm_9`), to increase future reproducibility. It might also be required to use an older version, if the package needs support for a certain lock file version. The fetchDeps hook will abort if the used pnpm version is too old.
```
