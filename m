From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.22.8 -> 0.23.0
Date: Fri, 11 Dec 2026 21:57:23 +0000
Message-ID: <601049.patch.000ddce587e2@nixpkgs.nixlore.dev>
In-Reply-To: <601049@nixpkgs.nixlore.dev>
References: <601049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601049/commits/000ddce587e20d3ff820a7256ce574111328ced3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.8...0.23.0

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.23.0/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 530ea5bf6239..51a2e984df1c 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.8";
+  version = "0.23.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-yZqILhe/6ii+4zENilFrAISOy4cPCsYoXHoVQhgJndI=";
+    hash = "sha256-NGnF8IrqKAuWALHi35mVadU7zE+mk/cvF21ryzzLGUo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YE5+Eqt8bHUfinScPJtjzwOMZ3W2ddeFEnFA0MFH4nY=";
+    hash = "sha256-JFU+AW0Ava/d4I+Sa3AaU2GQYXiShMDBmFnboHD2pRU=";
   };
 
   nativeBuildInputs = [
