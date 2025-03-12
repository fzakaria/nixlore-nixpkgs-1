From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvtk: 0.32.0 -> 0.33.0
Date: Wed, 12 Mar 2025 12:55:55 +0000
Message-ID: <389210.patch.ad19eac4deec@nixpkgs.nixlore.dev>
In-Reply-To: <389210@nixpkgs.nixlore.dev>
References: <389210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389210/commits/ad19eac4deec594d22f8a1923c18564a1090ab1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csvtk/package.nix b/pkgs/by-name/cs/csvtk/package.nix
index 327f4bc3ea56..8798fb96b7de 100644
--- a/pkgs/by-name/cs/csvtk/package.nix
+++ b/pkgs/by-name/cs/csvtk/package.nix
@@ -7,7 +7,7 @@
   buildPackages,
 }:
 let
-  version = "0.32.0";
+  version = "0.33.0";
 in
 buildGoModule {
   pname = "csvtk";
@@ -17,7 +17,7 @@ buildGoModule {
     owner = "shenwei356";
     repo = "csvtk";
     tag = "v${version}";
-    hash = "sha256-t1juidSPCOEFsApvMWW8F/gF2F6JwK0Ds7O/GSZRg30=";
+    hash = "sha256-Zacs1hw4pryVNxnrkLIoBNWo0jcKjtYdx6kW2LTFEIs=";
   };
 
   vendorHash = "sha256-T9flXxly3i8SKQlhp4AF2FNCqgcnGAHxv5b7nqzM3DI=";
