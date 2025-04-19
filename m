From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6gtk2: 0.2-unstable-2024-08-14 -> 0.5-unstable-2025-03-04
Date: Sat, 19 Apr 2025 18:14:55 +0000
Message-ID: <400139.patch.b10484666432@nixpkgs.nixlore.dev>
In-Reply-To: <400139@nixpkgs.nixlore.dev>
References: <400139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400139/commits/b10484666432dfa1ef3fa79c6e99612e0f2b5642
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qt6gtk2/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
index 300274bb8252..9090cd33f5dc 100644
--- a/pkgs/tools/misc/qt6gtk2/default.nix
+++ b/pkgs/tools/misc/qt6gtk2/default.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitHub,
+  fetchFromGitLab,
   lib,
   stdenv,
   gtk2,
@@ -11,13 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "qt6gtk2";
-  version = "0.2-unstable-2024-08-14";
+  version = "0.5-unstable-2025-03-04";
 
-  src = fetchFromGitHub {
-    owner = "trialuser02";
+  src = fetchFromGitLab {
+    domain = "opencode.net";
+    owner = "trialuser";
     repo = "qt6gtk2";
-    rev = "b574ba5b59edf5ce220ca304e1d07d75c94d03a2";
-    hash = "sha256-2NzUmcNJBDUJqcBUF4yRO/mDqDf1Up1k9cuMxVUqe60=";
+    rev = "d7c14bec2c7a3d2a37cde60ec059fc0ed4efee67";
+    hash = "sha256-6xD0lBiGWC3PXFyM2JW16/sDwicw4kWSCnjnNwUT4PI=";
   };
 
   buildInputs = [
