From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 02 Aug 2024 08:19:07 +0000
Message-ID: <323493.rc1701483698@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1701483698
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +375,55 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +'';
> +pnpmDeps = pnpm.fetchDeps {
> +  inherit (finalAttrs) prePnpmInstall;
> +  ...
> +};
> +```
> +
> +In this example, the will be run by both `pnpm.configHook` and by the `pnpm.fetchDeps` builder.

```suggestion
In this example, `prePnpmInstall` will be run by both `pnpm.configHook` and by the `pnpm.fetchDeps` builder.
```
