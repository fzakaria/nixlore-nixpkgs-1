From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] treefmt
Date: Wed, 21 May 2025 21:58:40 +0000
Message-ID: <409562.patch.0777d2ddd6ad@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/0777d2ddd6ada9f44722c6a558889ffb0d7cb212
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 2 +-
 pkgs/by-name/ni/niimprint/package.nix | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1be69db4e03..c033046d26fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17544,7 +17544,7 @@
     github = "nicodemus26";
     githubId = 58434;
     name = "Nicodemus Paradiso";
-    keys = [ { fingerprint = "5F59 D92C 686F 3812 5510 1040 285E 8D1B D1B5 FC10" ; } ];
+    keys = [ { fingerprint = "5F59 D92C 686F 3812 5510 1040 285E 8D1B D1B5 FC10"; } ];
   };
   nicolas-goudry = {
     email = "goudry.nicolas@gmail.com";
diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index 573ae5fadc8e..f10c6229d378 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, python3
-, fetchFromGitHub
+{
+  lib,
+  python3,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonPackage rec {
