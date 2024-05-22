From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 21:30:09 +0000
Message-ID: <290715.rc1610675224@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610675224
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -310,6 +310,64 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "foo";
> +  version = "0-unstable-1980-01-01";
> +
> +  src = ...;
> +
> +  nativeBuildInputs = [nodejs pnpm.configHook];

```suggestion
  nativeBuildInputs = [
    nodejs
    pnpm_8.configHook
  ];
```
