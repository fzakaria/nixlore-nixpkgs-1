From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 21:30:52 +0000
Message-ID: <290715.rc1610675736@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610675736
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -310,6 +310,64 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
>  - `node2nix` has some [bugs](https://github.com/svanderburg/node2nix/issues/238) related to working with lock files from npm distributed with `nodejs_16`.
>  - `node2nix` does not like missing packages from npm. If you see something like `Cannot resolve version: vue-loader-v16@undefined` then you might want to try another tool. The package might have been pulled off of npm.
>  
> +### pnpm {#javascript-pnpm}
> +
> +Pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8` and `pnpm_9`.

We should say a word here about the lock file version link to pnpm versions.
