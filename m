From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgs/top-level/release-attrpaths-superset.nix: enable pkgsLLVM
Date: Sun, 28 Jul 2024 03:36:13 +0000
Message-ID: <330567.patch.18ca929590dd@nixpkgs.nixlore.dev>
In-Reply-To: <330567@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567/commits/18ca929590dda19a097b3723af7ae55cb06369f5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 9a89062bd174..5f07bd3a83ef 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -49,7 +49,6 @@ let
     targetPackages = true;
 
     # cross packagesets
-    pkgsLLVM = true;
     pkgsMusl = true;
     pkgsStatic = true;
     pkgsCross = true;
@@ -186,10 +185,6 @@ let
     # I am not entirely sure why these three packages end up in
     # the Hydra jobset.  But they do, and they don't meet the
     # criteria above, so at the moment they are special-cased.
-    [
-      "pkgsLLVM"
-      "stdenv"
-    ]
     [
       "pkgsStatic"
       "stdenv"
