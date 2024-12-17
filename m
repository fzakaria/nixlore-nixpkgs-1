From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuba: 0.8.4 -> 0.9.0
Date: Tue, 17 Dec 2024 02:45:23 +0000
Message-ID: <365767.patch.3961433dcccf@nixpkgs.nixlore.dev>
In-Reply-To: <365767@nixpkgs.nixlore.dev>
References: <365767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365767/commits/3961433dcccf0b2494712101989d856258b7f3e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GeopJr/Tuba/releases/tag/v0.9.0
Diff: https://github.com/GeopJr/Tuba/compare/v0.8.4...v0.9.0
(cherry picked from commit 69a6eed6aa516322f597c60d8b78fdd6550c5850)
---
 pkgs/by-name/tu/tuba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index 4c2c293b5d6d..0713c2b1022c 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tuba";
-  version = "0.8.4";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Tuba";
     rev = "v${version}";
-    hash = "sha256-PRzLTlq8XfI5dYZhJ8YBtYi4H3883S2olp9jrn1Q5CQ=";
+    hash = "sha256-+Xw5mf1iLXvHMZsdpcANglsMOsebvHNOTuVRrXCqBOk=";
   };
 
   nativeBuildInputs = [
