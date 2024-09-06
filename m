From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 08:54:45 +0000
Message-ID: <340019.rc1746743758@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746743758
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,26 +258,38 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
> [...]
>  
>  It returns a derivation with a patched `package.json` & `package-lock.json` with all dependencies resolved to Nix store paths.
>  
> -This function is analogous to using `fetchNpmDeps`, but instead of specifying `hash` it uses metadata from `package.json` & `package-lock.json`.
> -
> -Note that `npmHooks.npmConfigHook` cannot be used with `importNpmLock`. You will instead need to use `importNpmLock.npmConfigHook`:
> +:::{.note}
> +`npmHooks.npmConfigHook` cannot be used with `importNpmLock`. Use `importNpmLock.npmConfigHook` instead.

```suggestion
`npmHooks.npmConfigHook` cannot be used with `importNpmLock`.
Use `importNpmLock.npmConfigHook` instead.
```
