From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:30:17 +0000
Message-ID: <376299.rc1930000757@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1930000757
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -525,6 +526,131 @@ pnpmDeps = pnpm.fetchDeps {
> [...]
> +
> +```
> +
> +`bun.configHook` supports additional flags to `bun install` via `bunInstallFlags`
> +
> +```nix
> +{
> +  bun,

```suggestion
  stdenv,
  bun,
```
Nit
