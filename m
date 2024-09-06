From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 08:56:37 +0000
Message-ID: <340019.rc1746746907@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746746907
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,26 +258,38 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
> [...]
> +
> +Here's what `importNpmLock` does:
> +
> +- It processes the `package.json` and `package-lock.json` files from your NPM project.
> +- It replaces the dependency references in these files with paths to the Nix store.
> +- It allows you to customize how each dependency is fetched. See argument: `fetcherOpts`.
> +
>  `importNpmLock` is a Nix function that requires the following optional arguments:

```suggestion
## Inputs
```

I guess this is the new pattern now. And then maybe mark them all optional to make that explicit?
