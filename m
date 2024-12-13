From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pairdrop: 1.7.6 -> 1.10.10
Date: Fri, 13 Dec 2024 13:11:32 +0000
Message-ID: <364866.r2502267405@nixpkgs.nixlore.dev>
In-Reply-To: <364866@nixpkgs.nixlore.dev>
References: <364866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364866#pullrequestreview-2502267405
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't work for me, following error message:
```sh
➜  ~ /nix/store/sp5kxp2kglqa00px7fn2dand61vy7yw9-pairdrop-1.10.10/bin/pairdrop
node:internal/modules/cjs/loader:1228
  throw err;
  ^

Error: Cannot find module '/nix/store/sp5kxp2kglqa00px7fn2dand61vy7yw9-pairdrop-1.10.10/lib/index.js'
    at Module._resolveFilename (node:internal/modules/cjs/loader:1225:15)
    at Module._load (node:internal/modules/cjs/loader:1051:27)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:173:12)
    at node:internal/main/run_main_module:28:49 {
  code: 'MODULE_NOT_FOUND',
  requireStack: []
}

Node.js v20.18.1
```
