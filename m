From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.6.4 -> 2024.7.0
Date: Mon, 15 Jul 2024 23:55:57 +0000
Message-ID: <327501.c2229648267@nixpkgs.nixlore.dev>
In-Reply-To: <327501@nixpkgs.nixlore.dev>
References: <327501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327501#issuecomment-2229648267
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I’m seeing crash on launch with logs:
```
App threw an error during load
Error: /nix/store/mbs369drmrqv0nwrjlb0fkllilq1ddmc-bitwarden-desktop-2024.7.0/opt/Bitwarden/resources/app.asar.unpacked/node_modules/argon2/build/Release/argon2.node: undefined symbol: argon2_ctx
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2214)
    at Module._extensions..node (node:internal/modules/cjs/loader:1470:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2441)
    at Module.load (node:internal/modules/cjs/loader:1215:32)
    at Module._load (node:internal/modules/cjs/loader:1031:12)
    at c._load (node:electron/js2c/node_init:2:13801)
    at Module.require (node:internal/modules/cjs/loader:1240:19)
    at require (node:internal/modules/helpers:179:18)
    at load (/nix/store/mbs369drmrqv0nwrjlb0fkllilq1ddmc-bitwarden-desktop-2024.7.0/opt/Bitwarden/resources/app.asar/node_modules/node-gyp-build/node-gyp-build.js:22:10)
    at Object.<anonymous> (/nix/store/mbs369drmrqv0nwrjlb0fkllilq1ddmc-bitwarden-desktop-2024.7.0/opt/Bitwarden/resources/app.asar/node_modules/argon2/argon2.cjs:7:32)
```
whereas I wasn’t when I tested earlier—not sure what changed. Marking as draft in the interim.
