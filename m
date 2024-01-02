From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.12.0 -> 2023.12.1
Date: Tue, 02 Jan 2024 10:36:26 +0000
Message-ID: <277134.c1873856784@nixpkgs.nixlore.dev>
In-Reply-To: <277134@nixpkgs.nixlore.dev>
References: <277134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277134#issuecomment-1873856784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why I get
```
building '/nix/store/qwfadaw7434nmk3l119c2djx398l0g39-bitwarden-2023.12.1-vendor.tar.gz.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/bm99ygwpsy30kjl49cjd6dq6yczdn8nj-source
source root is source/apps/desktop/desktop_native
Running phase: patchPhase
applying patch /nix/store/65vr435qkz40ph27idq12n8v06vdnxlv-electron-27.patch
can't find file to patch at input line 19
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From e2c15e826fe9d4d2d12868ef5409e423e3191b58 Mon Sep 17 00:00:00 2001
|From: Daniel James Smith <2670567+djsmith85@users.noreply.github.com>
|Date: Fri, 8 Dec 2023 13:07:46 +0100
|Subject: [PATCH] Bump electron to v27.1.3 (#7134)
|
|Co-authored-by: Daniel James Smith <djsmith85@users.noreply.github.com>
|
|(cherry picked from commit d76602343f36d8e17a9b0204e0290488456c96d5)
|---
| apps/desktop/electron-builder.json | 2 +-
| package-lock.json                  | 8 ++++----
| package.json                       | 2 +-
| 3 files changed, 6 insertions(+), 6 deletions(-)
|
|diff --git a/apps/desktop/electron-builder.json b/apps/desktop/electron-builder.json
|index 69d1c0074f..a12870bd96 100644
|--- a/apps/desktop/electron-builder.json
|+++ b/apps/desktop/electron-builder.json
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 32
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/package-lock.json b/package-lock.json
|index 3f0afde95b..9b7b2dbcd9 100644
|--- a/package-lock.json
|+++ b/package-lock.json
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 58
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/package.json b/package.json
|index 9ee884b31d..4a5c3513fd 100644
|--- a/package.json
|+++ b/package.json
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
error: builder for '/nix/store/qwfadaw7434nmk3l119c2djx398l0g39-bitwarden-2023.12.1-vendor.tar.gz.drv' failed with exit code 1;
```
