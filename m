From: "leo248" <leonhardabt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add leo248
Date: Fri, 19 Jan 2024 12:27:11 +0000
Message-ID: <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
In-Reply-To: <282044@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044/commits/790bdc27c7b9d94904ff8b858b3f5965c5ff87ed
X-GitHub-Login: leo248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/de/deskreen/package.nix

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>

	modified:   maintainers/maintainer-list.nix
---
 maintainers/maintainer-list.nix      | 8 ++++++++
 pkgs/by-name/de/deskreen/package.nix | 9 +++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ab9e817ada6..79100a87d55d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10451,6 +10451,14 @@
     githubId = 31388299;
     name = "Leonardo Eugênio";
   };
+  leo248 = {
+    github ="leo248";
+    githubId = 95365184;
+    keys = [{
+      fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2";
+    }];
+    name = "leo248";
+  };
   leo60228 = {
     email = "leo@60228.dev";
     matrix = "@leo60228:matrix.org";
diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
index 7cff6ded560d..746f813f2ea0 100644
--- a/pkgs/by-name/de/deskreen/package.nix
+++ b/pkgs/by-name/de/deskreen/package.nix
@@ -1,7 +1,8 @@
-{ lib,
-  fetchurl,
-  appimageTools,
-  stdenvNoCC }:
+{ lib
+, stdenvNoCC
+, fetchurl
+, appimageTools
+}:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deskreen";
