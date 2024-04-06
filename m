From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Sat, 06 Apr 2024 10:58:40 +0000
Message-ID: <301313.c2041048132@nixpkgs.nixlore.dev>
In-Reply-To: <301313@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#issuecomment-2041048132
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 301313` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> ```
> last 25 log lines:
>        > source root is source
>        > Running phase: patchPhase
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: configurePhase
>        > no configure script, doing nothing
>        > Running phase: buildPhase
>        > yarn config v1.22.22
>        > success Set "yarn-offline-mirror" to "/nix/store/ylsg2883c01hh9j1c8myb2law2i5cwgq-offline".
>        > Done in 0.04s.
>        > yarn install v1.22.22
>        > [1/5] Validating package.json...
>        > [2/5] Resolving packages...
>        > [3/5] Fetching packages...
>        > [] 0/554[] 11/554[] 19/554[] 30/554[] 48/554[] 63/554[] 83/554[] 97/554[] 103/554[] 110/554[] 126/554[] 143/554[] 150/554[] 160/554[] 175/554[] 188/554[] 190/554[] 195/554[] 196/554[] 197/554[] 202/554[] 203/554[] 206/554[] 212/554[] 218/554[] 232/554[] 253/554[] 278/554[] 296/554[] 318/554[] 337/554[] 355/554[] 373/554[] 389/554[] 410/554[] 428/554[] 443/554[] 467/554[] 481/554[] 502/554[] 513/554[] 529/554[] 548/554[] 550/554[] 551/554[] 552/554[] 553/554[4/5] Linking dependencies...
>        > [] 554/554[] 0/589[] 0/16489[] 1021/16489[] 2155/16489[] 3290/16489[] 4432/16489[] 5693/16489[] 6960/16489[] 7938/16489[] 9203/16489[] 10098/16489[] 11445/16489[] 12960/16489[] 14471/16489[] 15738/16489[] 0/1017[5/5] Building fresh packages...
>        > 
>        > [] 1017/1017error /build/source/node_modules/esbuild: Command failed.
>        > Exit code: 127
>        > Command: node install.js
>        > Arguments:
>        > Directory: /build/source/node_modules/esbuild
>        > Output:
>        > /bin/sh: node: not found
>        > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
>        > 
>        For full logs, run 'nix log /nix/store/hvmnhqj0s7a0n2aicfgdjp5khzx5lnww-devcontainer-0.58.0.drv'.
> error: 1 dependencies of derivation '/nix/store/mmp4x0x6jx43p60gwb4cyx7ncnvsvfxv-review-shell.drv' failed to build
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/301313
> 
> 1 package failed to build:
> devcontainer
> ```

This is totally unexpected since I can build the derivation myself, will try the nixpkgs review. 

Thanks a lot for the review!
