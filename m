From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: 11.0.1 -> 11.0.2, change sha256 -> hash
Date: Sun, 20 Oct 2024 17:14:06 +0000
Message-ID: <350061.patch.585e85438de2@nixpkgs.nixlore.dev>
In-Reply-To: <350061@nixpkgs.nixlore.dev>
References: <350061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350061/commits/585e85438de22dded709cb60645043ef2e47aba6
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fmtlib/fmt/releases/tag/11.0.2
---
 pkgs/development/libraries/fmt/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index f42e12f03bec..e2dcaadf5206 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -16,7 +16,7 @@ let
   generic =
     {
       version,
-      sha256,
+      hash,
       patches ? [ ],
     }:
     stdenv.mkDerivation {
@@ -32,7 +32,7 @@ let
         owner = "fmtlib";
         repo = "fmt";
         rev = version;
-        inherit sha256;
+        inherit hash;
       };
 
       inherit patches;
@@ -70,21 +70,21 @@ in
 {
   fmt_8 = generic {
     version = "8.1.1";
-    sha256 = "sha256-leb2800CwdZMJRWF5b1Y9ocK0jXpOX/nwo95icDf308=";
+    hash = "sha256-leb2800CwdZMJRWF5b1Y9ocK0jXpOX/nwo95icDf308=";
   };
 
   fmt_9 = generic {
     version = "9.1.0";
-    sha256 = "sha256-rP6ymyRc7LnKxUXwPpzhHOQvpJkpnRFOt2ctvUNlYI0=";
+    hash = "sha256-rP6ymyRc7LnKxUXwPpzhHOQvpJkpnRFOt2ctvUNlYI0=";
   };
 
   fmt_10 = generic {
     version = "10.2.1";
-    sha256 = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
+    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
   };
 
   fmt_11 = generic {
-    version = "11.0.1";
-    sha256 = "sha256-EPidbZxCvysrL64AzbpJDowiNxqy4ii+qwSWAFwf/Ps=";
+    version = "11.0.2";
+    hash = "sha256-IKNt4xUoVi750zBti5iJJcCk3zivTt7nU12RIf8pM+0=";
   };
 }
