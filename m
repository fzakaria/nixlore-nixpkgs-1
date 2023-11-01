From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 20:05:43 +0000
Message-ID: <264531.c1789596114@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789596114
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something about NODE needing to be 114 instead of 116
```
nix run --impure github:IogaMaster/nixpkgs/logseq#logseq
[0/9 built, 8/124/143 copied (236.9/817.9 MiB), 45.9/183.0 MiB DL] fetching openssl-3.0.11(rsapi) init loggers
15:03:55.016 › Logseq App(0.9.20) Starting... 
15:03:55.020 › restore proxy settings {:type "system"}
15:03:55.021 › set proxy to {:type "system"}
DRI driver not from this Mesa build ('23.0.3' vs '23.1.9')
failed to bind extensions
DRI driver not from this Mesa build ('23.0.3' vs '23.1.9')
failed to bind extensions
DRI driver not from this Mesa build ('23.0.3' vs '23.1.9')
failed to bind extensions
DRI driver not from this Mesa build ('23.0.3' vs '23.1.9')
failed to bind extensions
[112349:1101/150355.270324:ERROR:quota_database.cc(939)] Could not open the quota database, resetting.
15:03:56.448 › :electron.handler/watch-dir {:path "/home/mboterf/.logseq/config"}
15:03:56.569 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:56.570 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14577:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15475:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
15:03:56.575 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:56.576 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14551:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15488:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
15:03:57.149 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:57.150 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14577:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15475:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
15:03:57.151 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:57.151 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14551:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15488:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
15:03:57.153 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:57.153 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14551:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15488:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
[112349:1101/150357.881558:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[112349:1101/150357.881946:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[112349:1101/150357.882329:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
15:03:58.296 › Error: The module '/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 116. This version of Node.js requires
NODE_MODULE_VERSION 114. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: local
15:03:58.297 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1780:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14505:42)
    at $electron$search$get_or_open_db$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14547:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:14551:41)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:15488:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:9476:178)
    at /nix/store/vmm3s9fn6p0ci76l7ywpaq558bzrwc1p-logseq-0.9.20/share/logseq/resources/app/electron.js:16063:76
    at node:electron/js2c/browser_init:2:98044
    at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81557)
    at EventEmitter.emit (node:events:513:28)
    
    ```
