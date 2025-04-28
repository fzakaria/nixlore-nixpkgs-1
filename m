From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svn-all-fast-export: 1.0.18 -> 1.0.19
Date: Mon, 28 Apr 2025 01:04:52 +0000
Message-ID: <402407.patch.bd00203d1a69@nixpkgs.nixlore.dev>
In-Reply-To: <402407@nixpkgs.nixlore.dev>
References: <402407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402407/commits/bd00203d1a69f2916702cbb050f0bdabb2c75b1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/svn-all-fast-export/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/svn-all-fast-export/default.nix b/pkgs/applications/version-management/svn-all-fast-export/default.nix
index 6b2628f3a4f1..2780a6e3398c 100644
--- a/pkgs/applications/version-management/svn-all-fast-export/default.nix
+++ b/pkgs/applications/version-management/svn-all-fast-export/default.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.0.18";
+  version = "1.0.19";
 in
 stdenv.mkDerivation {
   pname = "svn-all-fast-export";
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     owner = "svn-all-fast-export";
     repo = "svn2git";
     rev = version;
-    sha256 = "1b5yx2316hbyvw3v30vn1ljma9yd21nd59wis1gi34g92lgvqcd6";
+    sha256 = "sha256-r8tS1fbpSWp9btC2hkCg304G4lftQZ09QXWwC943miU=";
   };
 
   nativeBuildInputs = [
