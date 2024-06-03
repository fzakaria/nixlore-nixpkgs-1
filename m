From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 13:55:29 +0000
Message-ID: <290715.c2145269835@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2145269835
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that kiwitalk is working fine. Thanks.

But `bash-language-server` doesn't seem to work.
```shell
->> bash-language-server 
node:internal/modules/cjs/loader:1146
  throw err;
  ^

Error: Cannot find module 'vscode-languageserver/node'
Require stack:
- /nix/store/0qihgy16wg7qh01fs8rswb0h230kfdn2-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1143:15)
    at Module._load (node:internal/modules/cjs/loader:984:27)
    at Module.require (node:internal/modules/cjs/loader:1231:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/0qihgy16wg7qh01fs8rswb0h230kfdn2-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js:15:13)
    at Module._compile (node:internal/modules/cjs/loader:1369:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
    at Module.load (node:internal/modules/cjs/loader:1206:32)
    at Module._load (node:internal/modules/cjs/loader:1022:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:135:12) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/0qihgy16wg7qh01fs8rswb0h230kfdn2-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js'
  ]
}

Node.js v20.12.2
```
