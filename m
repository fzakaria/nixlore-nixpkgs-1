From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocthrust: 6.0.2 -> 6.1.0
Date: Sat, 20 Apr 2024 19:55:13 +0000
Message-ID: <305613.patch.a6e291934ae6@nixpkgs.nixlore.dev>
In-Reply-To: <305613@nixpkgs.nixlore.dev>
References: <305613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305613/commits/a6e291934ae623cb3b2fcc82b6a99558735e5d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocthrust/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocthrust/default.nix b/pkgs/development/rocm-modules/6/rocthrust/default.nix
index e34e3ada6b99..c4ca2da5c456 100644
--- a/pkgs/development/rocm-modules/6/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/6/rocthrust/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
-  version = "6.0.2";
+  version = "6.1.0";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocThrust";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-Zk7FxcedaDUbx9RCX8aWN0xZO/B5cOs/l5MDqZKQpJo=";
+    hash = "sha256-DU8ne62t3WLGnT6z95uAAGC7Lsf93ci4dO8JyNeVOSY=";
   };
 
   nativeBuildInputs = [
