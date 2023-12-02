From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Sat, 02 Dec 2023 04:04:46 +0000
Message-ID: <267320.c1837030430@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1837030430
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```yarn run v1.22.19
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
$ vite build --base=/BASE_PATH
warning Cannot find a suitable global folder. Tried these: "/usr/local, /homeless-shelter/.yarn"
node:internal/modules/cjs/loader:1077
  const err = new Error(message);
              ^

Error: Cannot find module '@rollup/rollup-linux-x64-gnu'
Require stack:
- /nix/store/rfn1870qbs1zpds5v3grs5lb2r6z6jp5-woodpecker-ci-modules-2.0.0/node_modules/rollup/dist/native.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1077:15)
    at Module._load (node:internal/modules/cjs/loader:922:27)
    at Module.require (node:internal/modules/cjs/loader:1143:19)
    at require (node:internal/modules/cjs/helpers:119:18)
    at Object.<anonymous> (/nix/store/rfn1870qbs1zpds5v3grs5lb2r6z6jp5-woodpecker-ci-modules-2.0.0/node_modules/rollup/dist/native.js:60>
    at Module._compile (node:internal/modules/cjs/loader:1256:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:169:29) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/rfn1870qbs1zpds5v3grs5lb2r6z6jp5-woodpecker-ci-modules-2.0.0/node_modules/rollup/dist/native.js'
  ]
}
```
I got this error when trying to upgrade my system to woodpecker 2.0.0 using this branch
