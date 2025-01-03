From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] [Backport release-24.11] tuba: 0.9.0 -> 0.9.1 (#368090)
Date: Fri, 03 Jan 2025 13:49:51 +0000
Message-ID: <370606.patch.a2ce4ebab7a8@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/a2ce4ebab7a8bf4e8cba25f86676de6ba0f45f94
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuba: 0.9.0 -> 0.9.1

Changelog: https://github.com/GeopJr/Tuba/releases/tag/v0.9.1
Diff: https://github.com/GeopJr/Tuba/compare/v0.9.0...v0.9.1
(cherry picked from commit 749f0858bf46c9b6f304600c3316eab53bc7a5e2)

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/tu/tuba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index 0713c2b1022c..35cacc8c3c86 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tuba";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Tuba";
     rev = "v${version}";
-    hash = "sha256-+Xw5mf1iLXvHMZsdpcANglsMOsebvHNOTuVRrXCqBOk=";
+    hash = "sha256-ouS/aGfjTLd88nWc5lJwYJ20ukzuXE+b7uZ4eMEsdSk=";
   };
 
   nativeBuildInputs = [
