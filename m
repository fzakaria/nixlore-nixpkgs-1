From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 09:00:53 +0000
Message-ID: <340019.rc1746755180@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746755180
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,26 +258,38 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
> [...]
>  
> -- `npmRoot`: Path to package directory containing the source tree
> +- `npmRoot`: Path to package directory containing the source tree. If this is omited `package` and `packageLock` arguments must be specified instead.
>  - `package`: Parsed contents of `package.json`
>  - `packageLock`: Parsed contents of `package-lock.json`
>  - `pname`: Package name
>  - `version`: Package version
> +- `fetcherOpts`: An attribute set of arguments forwarded to the underlying fetcher.

```suggestion
- `fetcherOpts`: An attribute set of arguments forwarded to the underlying [fetcher](#chap-pkgs-fetchers).
```
