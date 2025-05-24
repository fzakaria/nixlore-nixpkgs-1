From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mos: 3.4.1 -> 3.5.0
Date: Sat, 24 May 2025 13:29:31 +0000
Message-ID: <410520.patch.08b81caca313@nixpkgs.nixlore.dev>
In-Reply-To: <410520@nixpkgs.nixlore.dev>
References: <410520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410520/commits/08b81caca313301095bf0c6367bed533b8b31c4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c5848fd920467ebaa56f858afee3ef72a76c5ad)
---
 pkgs/by-name/mo/mos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mos/package.nix b/pkgs/by-name/mo/mos/package.nix
index 5d0f6cc1f75b..39d33d2b8497 100644
--- a/pkgs/by-name/mo/mos/package.nix
+++ b/pkgs/by-name/mo/mos/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mos";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "https://github.com/Caldis/Mos/releases/download/${finalAttrs.version}/Mos.Versions.${finalAttrs.version}.dmg";
-    hash = "sha256-OOoz6GeBVQZBQyNIQUe4grbZffSvl1m8oKZNmMlQKbM=";
+    hash = "sha256-o2H4cfMudjoQHfKeV4ORiO9/szoomFP0IP6D6ecMAI4=";
   };
   sourceRoot = ".";
 
