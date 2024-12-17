From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maizzle: 1.5.9 -> 2.0.0
Date: Tue, 17 Dec 2024 01:42:47 +0000
Message-ID: <365755.patch.9623e83836f0@nixpkgs.nixlore.dev>
In-Reply-To: <365755@nixpkgs.nixlore.dev>
References: <365755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365755/commits/9623e83836f01f11ab0600a6be74bad8da259d0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maizzle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maizzle/package.nix b/pkgs/by-name/ma/maizzle/package.nix
index 13b23f7ab24f..4ba98e8d436f 100644
--- a/pkgs/by-name/ma/maizzle/package.nix
+++ b/pkgs/by-name/ma/maizzle/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "maizzle";
-  version = "1.5.9";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "maizzle";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-r3HWqfm/BdOfENi5cGdau7ockvNLxnWufWcQepI/RFM=";
+    hash = "sha256-Nzl4Pp1jY+LaQgLDJHjEdDA8b6MOfMXZNpvazPdmrTA=";
   };
 
-  npmDepsHash = "sha256-WlqWOGwmSab+cJWPUFIBWuFwMK4lFQm80PoUfEIIIH8=";
+  npmDepsHash = "sha256-ZPZALeuerHXAJuoCcqIwxsChuhBJ/zABYjb7+pcs4pU=";
 
   dontNpmBuild = true;
 
