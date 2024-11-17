From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermodel: 0-unstable-2024-04-05 -> 0-unstable-2024-11-07
Date: Sun, 17 Nov 2024 19:32:08 +0000
Message-ID: <356789.patch.0447221af100@nixpkgs.nixlore.dev>
In-Reply-To: <356789@nixpkgs.nixlore.dev>
References: <356789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356789/commits/0447221af1005cddec962896604e2b26990936cb
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermodel/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/supermodel/package.nix b/pkgs/by-name/su/supermodel/package.nix
index cbaf5b41cf72..031f1ffa05d4 100644
--- a/pkgs/by-name/su/supermodel/package.nix
+++ b/pkgs/by-name/su/supermodel/package.nix
@@ -7,15 +7,15 @@
 , zlib
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "supermodel";
-  version = "0-unstable-2024-04-05";
+  version = "0-unstable-2024-11-07";
 
   src = fetchFromGitHub {
     owner = "trzy";
     repo = "supermodel";
-    rev = "250f84e78eba381adf8cd731ce20b1b9be43c8c8";
-    hash = "sha256-3sDtNMW5R5Eq9GXJzKs0mQdiLUIWl6+4+rzKg8xpqEY=";
+    rev = "4e7356ab2c077aa3bc3d75fb6e164a1c943fe4c1";
+    hash = "sha256-ajRbgs6oMFF+dYHPsKM7FU16vuZcSovaNk2thdsUWtk=";
   };
 
   buildInputs = [
