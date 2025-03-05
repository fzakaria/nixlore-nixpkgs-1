From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ratman.dashboard: pin to nodejs 20.x
Date: Wed, 05 Mar 2025 15:31:42 +0000
Message-ID: <387317.patch.731322dbf0f7@nixpkgs.nixlore.dev>
In-Reply-To: <387317@nixpkgs.nixlore.dev>
References: <387317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387317/commits/731322dbf0f7361614872215d863fed525e16a90
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
index a32edc2c195b..af18458d95f6 100644
--- a/pkgs/by-name/ra/ratman/package.nix
+++ b/pkgs/by-name/ra/ratman/package.nix
@@ -10,7 +10,7 @@
   fixup-yarn-lock,
   stdenv,
   yarn,
-  nodejs,
+  nodejs_20,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage rec {
 
     nativeBuildInputs = [
       yarn
-      nodejs
+      nodejs_20
       fixup-yarn-lock
     ];
 
