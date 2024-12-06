From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collector: 0-unstable-2024-08-02 -> 0-unstable-2024-11-11
Date: Fri, 06 Dec 2024 23:44:04 +0000
Message-ID: <362618.patch.cd580da23a41@nixpkgs.nixlore.dev>
In-Reply-To: <362618@nixpkgs.nixlore.dev>
References: <362618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362618/commits/cd580da23a41788d0ad2ab1dd302fa9e6fcadd4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/collector/package.nix b/pkgs/by-name/co/collector/package.nix
index 61f6f2e07a8b..51efca694fa3 100644
--- a/pkgs/by-name/co/collector/package.nix
+++ b/pkgs/by-name/co/collector/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collector";
-  version = "0-unstable-2024-08-02";
+  version = "0-unstable-2024-11-11";
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "collector";
-    rev = "7c83ef15ec6189005e63a036f00699adf1cb7132";
-    hash = "sha256-WTNisQuwtyjZ73cVPhuCQkf7FkpAvNx3BrxjpzKc1/s=";
+    rev = "54cf58e79066284e6c62fdabca2a4b444131ee09";
+    hash = "sha256-V+FMpmI4vcqfBwgxnSxRm1RJ8If19yvSKAqrf+mI604=";
   };
 
   nativeBuildInputs = [
