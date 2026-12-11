From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.4.11 -> 19.5.0
Date: Fri, 11 Dec 2026 14:18:49 +0000
Message-ID: <600833.patch.8852a4843133@nixpkgs.nixlore.dev>
In-Reply-To: <600833@nixpkgs.nixlore.dev>
References: <600833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600833/commits/8852a48431330e8acb970fe973134778c52baec3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.11...v19.5.0

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.5.0
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 6bc0faa08204..7e6b1949c357 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.11";
+  version = "19.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DURWF6BTd60fxkcN963qKvMK4PL97qTgUAslVUo1dHs=";
+    hash = "sha256-BmBC2cxnRwC5hbKMzKnGx4o7Eh01MlzOUgsCeOuuONA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-xzZgw5xY92NKecE7rbLJ0XNearLzfEnLuPLbkP/Q+CI=";
+    hash = "sha256-EnQzN2uDvwcTZIpkMyCQU9Ap0AV2YjdXbq8iSY4bDYI=";
   };
 
   postPatch = ''
