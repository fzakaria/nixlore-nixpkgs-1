From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.webtorrent-mpv-hook: 1.4.1 -> 1.4.4
Date: Sun, 09 Feb 2025 22:57:56 +0000
Message-ID: <350461.c2646639326@nixpkgs.nixlore.dev>
In-Reply-To: <350461@nixpkgs.nixlore.dev>
References: <350461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350461#issuecomment-2646639326
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. 
What's needed for this to get merged?
The current version(1.4.1) stopped working because it depends on node_20. (It's built with node_22 on nixos-unstable). 

```
[webtorrent] Running WebTorrent hook
[webtorrent] file:///nix/store/5clf24rpx1q17k1h79qp04i5jn20z1yw-webtorrent-mpv-hook-1.4.1/lib/node_modules/webtorrent-mpv-hook/node_modules/webtorrent/index.js:21
[webtorrent] import info from './package.json' assert { type: 'json' }
[webtorrent]                                   ^^^^^^
[webtorrent] 
[webtorrent] SyntaxError: Unexpected identifier 'assert'
[webtorrent]     at compileSourceTextModule (node:internal/modules/esm/utils:340:16)
[webtorrent]     at ModuleLoader.moduleStrategy (node:internal/modules/esm/translators:102:18)
[webtorrent]     at #translate (node:internal/modules/esm/loader:433:12)
[webtorrent]     at ModuleLoader.loadAndTranslate (node:internal/modules/esm/loader:480:27)
[webtorrent] 
[webtorrent] Node.js v22.11.0
[webtorrent] 
No video or audio streams selected.
```
