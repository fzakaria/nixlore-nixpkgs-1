From: "Eduwardo Horibe" <eduhoribe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Fri, 21 Mar 2025 01:04:05 +0000
Message-ID: <391710.patch.42b6fd19a711@nixpkgs.nixlore.dev>
In-Reply-To: <391710@nixpkgs.nixlore.dev>
References: <391710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391710/commits/42b6fd19a71186e66532f7588c28fd3c48187f64
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SoftFever/OrcaSlicer/releases/tag/v2.3.0
---
 pkgs/by-name/or/orca-slicer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 337f314302b1..223064576721 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
-  version = "v2.3.0-rc";
+  version = "v2.3.0";
 
   src = fetchFromGitHub {
     owner = "SoftFever";
     repo = "OrcaSlicer";
     tag = finalAttrs.version;
-    hash = "sha256-obQUn5vG+6g8PYK9Xatt3QiBPNWskoTs2Byi+1xabBk=";
+    hash = "sha256-MEa57jFBJkqwoAkqI7wXOn1X1zxgLQt3SNeanfD88kU=";
   };
 
   nativeBuildInputs = [
