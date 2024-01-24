From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: add meta.mainProgram
Date: Wed, 24 Jan 2024 23:01:27 +0000
Message-ID: <283569.c1909060370@nixpkgs.nixlore.dev>
In-Reply-To: <283569@nixpkgs.nixlore.dev>
References: <283569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283569#issuecomment-1909060370
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what volar is. Your PR looks fine, I just wondered if the following is expected ?
```
➜ nix run .#nodePackages.volar
/nix/store/c0x8p3nrx94yl0cayc054bcz3h339k5y-volar-1.6.5/lib/node_modules/@volar/vue-language-server/node_modules/vscode-languageserver/lib/node/main.js:189
        throw new Error('Connection input stream is not set. ' + commandLineMessage);
        ^

Error: Connection input stream is not set. Use arguments of createConnection or set command line parameters: '--node-ipc', '--stdio' or '--socket={number}'
    at _createConnection (/nix/store/c0x8p3nrx94yl0cayc054bcz3h339k5y-volar-1.6.5/lib/node_modules/@volar/vue-language-server/node_modules/vscode-languageserver/lib/node/main.js:189:15)
    at Object.createConnection (/nix/store/c0x8p3nrx94yl0cayc054bcz3h339k5y-volar-1.6.5/lib/node_modules/@volar/vue-language-server/node_modules/vscode-languageserver/lib/node/main.js:136:12)
    at createConnection (/nix/store/c0x8p3nrx94yl0cayc054bcz3h339k5y-volar-1.6.5/lib/node_modules/@volar/vue-language-server/node_modules/@volar/language-server/out/node/index.js:29:19)
    at Object.<anonymous> (/nix/store/c0x8p3nrx94yl0cayc054bcz3h339k5y-volar-1.6.5/lib/node_modules/@volar/vue-language-server/out/nodeServer.js:5:48)
    at Module._compile (node:internal/modules/cjs/loader:1376:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1435:10)
    at Module.load (node:internal/modules/cjs/loader:1207:32)
    at Module._load (node:internal/modules/cjs/loader:1023:12)
    at Module.require (node:internal/modules/cjs/loader:1235:19)
```
