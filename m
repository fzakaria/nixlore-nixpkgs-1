From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.menhirLib: 20231231 -> 20240715
Date: Wed, 24 Jul 2024 01:54:09 +0000
Message-ID: <329555.patch.206c79c84e39@nixpkgs.nixlore.dev>
In-Reply-To: <329555@nixpkgs.nixlore.dev>
References: <329555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329555/commits/206c79c84e39f7d5e7a62b0a7ba5ea7cb1ba3b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index a694c7a54c3c..c2f86a249a56 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "menhirLib";
-  version = "20231231";
+  version = "20240715";
   minimalOCamlVersion = "4.03";
 
   src = fetchFromGitLab {
@@ -10,7 +10,7 @@ buildDunePackage rec {
     owner = "fpottier";
     repo = "menhir";
     rev = version;
-    hash = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
+    hash = "sha256-9CSxAIm0aEXkwF+aj8u/bqLG30y5eDNz65EnohJPjzI=";
   };
 
   meta = with lib; {
