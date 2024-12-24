From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl-9_0,tk-9_0: 9.0.0 -> 9.0.1
Date: Tue, 24 Dec 2024 11:58:57 +0000
Message-ID: <367873.r2521882486@nixpkgs.nixlore.dev>
In-Reply-To: <367873@nixpkgs.nixlore.dev>
References: <367873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367873#pullrequestreview-2521882486
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on current master ab6998e83282a01827f660e5e25ea526ac559a50 `tk-9_0` builds fine on darwin
```diff
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index dfe14f22ec45..73d37d55db93 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -87,6 +87,6 @@ tcl.mkTclDerivation {
     platforms = platforms.all;
     maintainers = [ ];
     broken = stdenv.hostPlatform.isDarwin
-      && lib.elem (lib.versions.majorMinor tcl.version) ["8.5" "9.0"];
+      && lib.elem (lib.versions.majorMinor tcl.version) ["8.5"];
   };
 }
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- tcl-9_0
- tcl-9_0.man
- tk-9_0
- tk-9_0.dev
- tk-9_0.man

---

### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- tcl-9_0
- tcl-9_0.man
- tk-9_0
- tk-9_0.dev
- tk-9_0.man

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
