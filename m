From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Mon, 19 Aug 2024 00:25:01 +0000
Message-ID: <333137.rc1721098517@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1721098517
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -287,6 +287,51 @@ buildNpmPackage {
> [...]
> +- `package`: Parsed contents of `package.json`
> +- `packageLock`: Parsed contents of `package-lock.json`
> +- `pname`: Package name
> +- `version`: Package version
> +- `derivationArgs`: Arguments passed to `stdenv.mkDerivation`
> +
> +It returns a derivation with a pre-built `node_modules` directory, as imported by `importNpmLock`.
> +This is to be used together with `importNpmLock.hooks.linkNodeModulesHook` to facilitate `nix-shell`/`nix develop` based development workflows.

I think this needs to get delete now, since it's integrated above.
```suggestion
### Example
```
