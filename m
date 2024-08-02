From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 02 Aug 2024 08:12:13 +0000
Message-ID: <323493.rc1701474440@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1701474440
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +375,55 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +pnpmDeps = pnpm.fetchDeps {
> +  inherit (finalAttrs) pnpmWorkspace;
> +  ...
> +}
> +```
> +
> +The above would make `pnpm.fetchDeps` call only install dependencies for the `@astrojs/language-server` workspace package.
> +Note that you do not to set `sourceRoot` to make this work.

```suggestion
Note that you do not need to set `sourceRoot` to make this work.
```
