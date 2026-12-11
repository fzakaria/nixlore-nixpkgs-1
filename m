From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.5.0 -> 19.5.1
Date: Fri, 11 Dec 2026 21:50:13 +0000
Message-ID: <601043.patch.2013aa6482c1@nixpkgs.nixlore.dev>
In-Reply-To: <601043@nixpkgs.nixlore.dev>
References: <601043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601043/commits/2013aa6482c1ece8d1b0a9bf76e2eb6f23fe469d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.5.0...v19.5.1

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.5.1
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 7e6b1949c357..683f64867976 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.5.0";
+  version = "19.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BmBC2cxnRwC5hbKMzKnGx4o7Eh01MlzOUgsCeOuuONA=";
+    hash = "sha256-EIqEQER7HAUi4mpBvoUUlnqxxy1TnQ20adB76kC5CwI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-EnQzN2uDvwcTZIpkMyCQU9Ap0AV2YjdXbq8iSY4bDYI=";
+    hash = "sha256-eD35KVa4glv3mLJieO30ZRQCC3EXgPPvuSL0huUhTas=";
   };
 
   postPatch = ''
