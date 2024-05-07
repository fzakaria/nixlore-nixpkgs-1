From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: "your c++ library is too old to run venmic"
Date: Tue, 07 May 2024 18:08:43 +0000
Message-ID: <309897.c2099020431@nixpkgs.nixlore.dev>
In-Reply-To: <309897@nixpkgs.nixlore.dev>
References: <309897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309897#issuecomment-2099020431
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, I could have run vesktop in a terminal to get the actual output. forgot to include that, whoops

```
[willy@nixbox:~]$ vesktop 
[arRPC > ipc] listening at /run/user/1000/discord-ipc-0
[arRPC > websocket] listening on 6463
[arRPC > process] started
Failed to import venmic Error: /nix/store/hc0jij4wmrcdrad7fd381r4x2j12d550-gcc-12.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.32' not found (required by /nix/store/4ywdc50cffx7wby1hh5iaqkllmdlid0p-vesktop-1.5.2/opt/Vesktop/resources/app.asar.unpacked/static/dist/venmic-x64.node)
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2214)
    at Module._extensions..node (node:internal/modules/cjs/loader:1343:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2441)
    at Module.load (node:internal/modules/cjs/loader:1098:32)
    at Module._load (node:internal/modules/cjs/loader:945:12)
    at c._load (node:electron/js2c/node_init:2:13672)
    at Module.require (node:internal/modules/cjs/loader:1122:19)
    at require (node:internal/modules/helpers:130:18)
    at yl (VCDMain:15:4752)
    at Ca (VCDMain:15:4978) {
  code: 'ERR_DLOPEN_FAILED'
}
```
