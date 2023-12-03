From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] prefetch-npm-deps: use default value when lockfile has no deps
Date: Sun, 03 Dec 2023 22:16:07 +0000
Message-ID: <271815.c1837617120@nixpkgs.nixlore.dev>
In-Reply-To: <271815@nixpkgs.nixlore.dev>
References: <271815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271815#issuecomment-1837617120
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. On my machine I get

```
Validating consistency between /private/tmp/nix-build-antora-3.1.3.drv-0/source/package-lock.json and /nix/store/57k5s0nmzg9mhh4561q3zidjhzxbg6zb-antora-3.1.3-npm-deps/package-lock.json
npm ERR! code EACCES
npm ERR! syscall mkdir
npm ERR! path /nix/store/57k5s0nmzg9mhh4561q3zidjhzxbg6zb-antora-3.1.3-npm-deps/_cacache/tmp
npm ERR! errno -13
npm ERR!
npm ERR! Your cache folder contains root-owned files, due to a bug in
npm ERR! previous versions of npm which has since been addressed.
npm ERR!
npm ERR! To permanently fix this problem, please run:
npm ERR!   sudo chown -R 301:30000 "/nix/store/57k5s0nmzg9mhh4561q3zidjhzxbg6zb-antora-3.1.3-npm-deps"

npm ERR! A complete log of this run can be found in: /private/tmp/nix-build-antora-3.1.3.drv-0/.npm/_logs/2023-12-03T22_02_47_389Z-debug-0.log
```
