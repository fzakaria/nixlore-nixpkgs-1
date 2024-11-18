From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 18:27:26 +0000
Message-ID: <355053.rc1847066015@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.bad8ab6fffd0@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.bad8ab6fffd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847066015
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -594,6 +594,24 @@ To install the package `yarnInstallHook` uses both `npm` and `yarn` to cleanup p
> [...]
> +  };
> +```
> +
> +`yarnVersion = 3` is for `yarn-berry_3` lockfiles and `yarnVersion = 4` will use `yarn-berry_4` to generate `node_modules`.
> +
> +The hook to be used with `yarn-berry` is called `yarnBerry3ConfigHook` for version 3 lockfiles and `yarnBerry4ConfigHook` for version 4 lockfiles.
> +
> +There is currently neither an `yarnBuildHook` nor an `yarnInstallHook` for `yarn-berry`.

And classic yarn v1 doesn't fit such projects? Perhaps that should be slightly more clear?
