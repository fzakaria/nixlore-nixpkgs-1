From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copybara: 20261123 -> 20261207
Date: Fri, 11 Dec 2026 13:37:23 +0000
Message-ID: <600804.patch.3a454813b640@nixpkgs.nixlore.dev>
In-Reply-To: <600804@nixpkgs.nixlore.dev>
References: <600804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600804/commits/3a454813b6400c31de8172ff0133de995a4c6077
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copybara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
index 300577d3ad6c..887b787cba06 100644
--- a/pkgs/by-name/co/copybara/package.nix
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -14,14 +14,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "copybara";
-  version = "20261123";
+  version = "20261207";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/google/copybara/releases/download/v${finalAttrs.version}/copybara_deploy.jar";
-    hash = "sha256-EZUpn848uhWafJhd+wibVZmV16pv0hgg+Grpaw57CQQ=";
+    hash = "sha256-GPqsXxlZJ856aqe4MANuVEDS7ypHhT+JDBnqd11lryM=";
   };
 
   nativeBuildInputs = [
