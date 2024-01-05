From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota Desktop not saving credentials (better-sqlite3.node different Node.js version error)
Date: Fri, 05 Jan 2024 16:13:30 +0000
Message-ID: <278072.c1878918363@nixpkgs.nixlore.dev>
In-Reply-To: <278072@nixpkgs.nixlore.dev>
References: <278072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278072#issuecomment-1878918363
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with what I currently have (building from nixpkgs-unstable, Tutanota 3.119.3), I get another issue, also about `better-sqlite`, but is related with self-registering:

```
Feedback v3.119.10 - Error - UNKNOWN - linux



 Client: linux
 Type: UNKNOWN
 Tutanota version: 3.119.10
 Timestamp (UTC): Fri, 05 Jan 2024 16:07:24 GMT
 User agent:
Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) tutanota-desktop/3.119.10 Chrome/120.0.6099.109 Electron/28.1.0 Safari/537.36
Error
 Error message: Module did not self-register: '/nix/store/cq47p45445fd39i21m23vj5jmhf6nppb-tutanota-desktop-3.119.10/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better-sqlite3.node'.
Stacktrace: 
Error: Module did not self-register: '/nix/store/cq47p45445fd39i21m23vj5jmhf6nppb-tutanota-desktop-3.119.10/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better-sqlite3.node'.
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:2238)
    at Module._extensions..node (node:internal/modules/cjs/loader:1356:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2465)
    at Module.load (node:internal/modules/cjs/loader:1126:32)
    at Module._load (node:internal/modules/cjs/loader:967:12)
    at l._load (node:electron/js2c/asar_bundle:2:13642)
    at Module.require (node:internal/modules/cjs/loader:1150:19)
    at require (node:internal/modules/cjs/helpers:119:18)
    at new V (/nix/store/cq47p45445fd39i21m23vj5jmhf6nppb-tutanota-desktop-3.119.10/share/tutanota-desktop/resources/app.asar/desktop/sqlworker.js:1:10681)
    at H.openDb (/nix/store/cq47p45445fd39i21m23vj5jmhf6nppb-tutanota-desktop-3.119.10/share/tutanota-desktop/resources/app.asar/desktop/sqlworker.js:1:22587)
```

Password gets stored though.
