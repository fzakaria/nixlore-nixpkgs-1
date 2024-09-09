From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-whiskers: 2.4.0 -> 2.5.0
Date: Mon, 09 Sep 2024 01:41:13 +0000
Message-ID: <340645.patch.06c015335245@nixpkgs.nixlore.dev>
In-Reply-To: <340645@nixpkgs.nixlore.dev>
References: <340645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340645/commits/06c01533524500bd0591cf07e87ff2a2b9d5f84b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index 6ab0b4aaff79..4d578abdd941 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -1,5 +1,5 @@
 { lib, fetchFromGitHub, rustPlatform }:
-let version = "2.4.0";
+let version = "2.5.0";
 in rustPlatform.buildRustPackage {
   pname = "catppuccin-whiskers";
   inherit version;
@@ -8,10 +8,10 @@ in rustPlatform.buildRustPackage {
     owner = "catppuccin";
     repo = "whiskers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-rbPr5eSs99nS70J785SWO7tVBdiX/S7XUNHuo3aOQU4=";
+    hash = "sha256-HsHBMJPSoDhSNwjAR7LbFG4Za4H2H+7itqgiKRdb4M8=";
   };
 
-  cargoHash = "sha256-T7dreELSHfJizfbJEvvgkOmkMwlOETZVUdLwRFJOJEo=";
+  cargoHash = "sha256-FpBgXP4kXSzrYP+ad+KubUG4NSDpyoaJwyReS86ETy8=";
 
   meta = {
     homepage = "https://github.com/catppuccin/whiskers";
