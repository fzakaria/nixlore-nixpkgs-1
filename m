From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Tue, 29 Oct 2024 18:26:36 +0000
Message-ID: <351767.c2445036700@nixpkgs.nixlore.dev>
In-Reply-To: <351767@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#issuecomment-2445036700
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggested fixes applied. 
> 
> @hsjobeki the error is now the same as during NixCon hackday:
> 
> ```
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/ry807l4bg0s77ymsx01baw7rqvi6d2bc-source
>        > source root is source
>        > Running phase: patchPhase
>        > Executing npmConfigHook
>        > Configuring npm
>        > Validating consistency between /private/tmp/nix-build-elm-review-2.12.0.drv-0/source/package-lock.json and /nix/store/agijrxfmrmqcasr4aydq46m53cnqg3bs-elm-review-2.12.0-npm-deps/package-lock.json
>        > Installing dependencies
>        > npm warn deprecated @types/chalk@2.2.0: This is a stub types definition for chalk (https://github.com/chalk/chalk). chalk provides its own type definitions, so you don't need @types/chalk installed!
>        > npm error code ENOTCACHED
>        > npm error request to https://registry.npmjs.org/yocto-queue failed: cache mode is 'only-if-cached' but no cached response is available.
>        > npm error Log files were not written due to an error writing to the directory: /nix/store/agijrxfmrmqcasr4aydq46m53cnqg3bs-elm-review-2.12.0-npm-deps/_logs
>        > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
>        >
>        > ERROR: npm failed to install dependencies
> ```

I'll try to debug this tomorrow.
