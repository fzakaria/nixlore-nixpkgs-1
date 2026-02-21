From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 17:18:35 +0000
Message-ID: <376299.rc2836376385@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836376385
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -540,6 +540,162 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
>  - 2: [Ensure consistent permissions](https://github.com/NixOS/nixpkgs/pull/422975)
>  - 3: [Build a reproducible tarball](https://github.com/NixOS/nixpkgs/pull/469950)
>  
> +### Bun {#javascript-bun}
> +
> +Bun based projects use a `bun.lock` file instead of a `package-lock.json` to pin dependencies. Nixpkgs provides a hooks below to for install dependacies via `bun.configHook` which configures the project to install via the use of `bunDeps` before building the project.

```suggestion
Bun based projects use a `bun.lock` file instead of a `package-lock.json` to pin dependencies. Nixpkgs provides a hooks below to install dependencies via `bun.configHook`, which configures the project to install dependencies through `bunDeps` before building the project.
```
