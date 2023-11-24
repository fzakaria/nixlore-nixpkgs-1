From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Fri, 24 Nov 2023 18:33:20 +0000
Message-ID: <267320.c1825986221@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1825986221
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's an issue with the frontend's dependencies
```
error: builder for '/nix/store/zz6ygb1x8276b17mx645xbphwl3h4v2r-woodpecker-ci-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >     at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:169:29) {
       >   code: 'MODULE_NOT_FOUND',
       >   requireStack: [
       >     '/nix/store/rfn1870qbs1zpds5v3grs5lb2r6z6jp5-woodpecker-ci-modules-2.0.0/node_modules/rollup/dist/native.js'
       >   ]
       > }
       >
       > Node.js v18.18.2
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/zz6ygb1x8276b17mx645xbphwl3h4v2r-woodpecker-ci-2.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/likvhw9jz9d6c78k1f7kg89bd52n1i3v-woodpecker-server-2.0.0.drv' failed to build
```
