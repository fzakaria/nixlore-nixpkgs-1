From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sun, 30 Jun 2024 07:35:03 +0000
Message-ID: <323493.rc1660091972@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1660091972
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +373,37 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +  ...
> +  pnpmWorkspace = "@astrojs/language-server";
> +}
> +
> +The above would make the fetchDeps call only install dependencies for the `@astrojs/language-server` workspace package.
> +Note that you do not to set `sourceRoot` to make this work.
> +
> +#### Additional PNPM Commands

```suggestion
#### Additional PNPM Commands {#javascript-pnpm-extraCommands}
```
