From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idris2Packages: QoL improvements, test coverage, nixfmt
Date: Fri, 13 Sep 2024 04:39:54 +0000
Message-ID: <341387.r2302109583@nixpkgs.nixlore.dev>
In-Reply-To: <341387@nixpkgs.nixlore.dev>
References: <341387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341387#pullrequestreview-2302109583
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small nit from `nix run .#nixfmt-rfc-style -- -s pkgs/development/compilers/idris2/`

```
diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index ccb837dd4a2b..b42856c49f19 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -1,6 +1,4 @@
-{
-  callPackage,
-}:
+{ callPackage }:
 
 {
   idris2 = callPackage ./idris2.nix { };
diff --git a/pkgs/development/compilers/idris2/idris2-api.nix b/pkgs/development/compilers/idris2/idris2-api.nix
index 112bff542216..bd408a64dee1 100644
--- a/pkgs/development/compilers/idris2/idris2-api.nix
+++ b/pkgs/development/compilers/idris2/idris2-api.nix
@@ -1,7 +1,4 @@
-{
-  lib,
-  idris2Packages,
-}:
+{ lib, idris2Packages }:
 let
   inherit (idris2Packages) idris2 buildIdris;
   apiPkg = buildIdris {
```
