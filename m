From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-js: 3.21.2 -> 4.0.0
Date: Sun, 22 Jun 2025 16:29:35 +0000
Message-ID: <413144.c2994304868@nixpkgs.nixlore.dev>
In-Reply-To: <413144@nixpkgs.nixlore.dev>
References: <413144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413144#issuecomment-2994304868
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413144`

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/15808480149

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413144-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/wlijkgwbjy5d7l872k1x7s4jl5z1igsb-anytype-heart-0.40.21 \
  /nix/store/3lz9v0azl3w03ncmnxs06m8zqhg400fa-anytype-0.46.5 \
  /nix/store/8saw5gj0b02slzs9szaldjpgzz542cx3-protoc-gen-js-3.21.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413144-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0ybz2s4lqmvybjhgr5jrp60j1zkmacin-anytype-0.46.5 \
  /nix/store/rpibbg5ykjz4hac4s2dmniimgwwqszkb-anytype-heart-0.40.21 \
  /nix/store/aypqkf89c3aspsbzf4spj36jdhd701mi-protoc-gen-js-3.21.4
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- protoc-gen-js

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- protoc-gen-js

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js

---

Error logs: `x86_64-darwin`

protoc-gen-js
<pre>external/zlib/zutil.h:147:33: note: expanded from macro 'fdopen'
  147 | #        define fdopen(fd,mode) NULL /* No fdopen() */
      |                                 ^
/nix/store/cpjrfk28hkjl7qxxamsc0v9sndj41wc1-clang-wrapper-19.1.7/resource-root/include/__stddef_null.h:26:22: note: expanded from macro 'NULL'
   26 | #define NULL ((void*)0)
      |                      ^
/nix/store/sjhayh3763d02l76flkf2smzkwkjsfpq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: note: to match this '('
external/zlib/zutil.h:147:33: note: expanded from macro 'fdopen'
  147 | #        define fdopen(fd,mode) NULL /* No fdopen() */
      |                                 ^
/nix/store/cpjrfk28hkjl7qxxamsc0v9sndj41wc1-clang-wrapper-19.1.7/resource-root/include/__stddef_null.h:26:14: note: expanded from macro 'NULL'
   26 | #define NULL ((void*)0)
      |              ^
1 warning and 3 errors generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 659.380s, Critical Path: 72.05s
INFO: 1336 processes: 813 internal, 523 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js

---

Error logs: `aarch64-darwin`

protoc-gen-js
<pre>external/zlib/zutil.h:147:33: note: expanded from macro 'fdopen'
  147 | #        define fdopen(fd,mode) NULL /* No fdopen() */
      |                                 ^
/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7/resource-root/include/__stddef_null.h:26:22: note: expanded from macro 'NULL'
   26 | #define NULL ((void*)0)
      |                      ^
/nix/store/bbq3psy4xax2xyw39fmlihql4czpca7k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: note: to match this '('
external/zlib/zutil.h:147:33: note: expanded from macro 'fdopen'
  147 | #        define fdopen(fd,mode) NULL /* No fdopen() */
      |                                 ^
/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7/resource-root/include/__stddef_null.h:26:14: note: expanded from macro 'NULL'
   26 | #define NULL ((void*)0)
      |              ^
1 warning and 3 errors generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 149.975s, Critical Path: 13.76s
INFO: 1392 processes: 936 internal, 456 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
</pre>
