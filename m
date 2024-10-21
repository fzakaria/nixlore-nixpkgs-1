From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json_c: 0.17 -> 0.18
Date: Mon, 21 Oct 2024 05:37:31 +0000
Message-ID: <350146.patch.9637c2fe2d8c@nixpkgs.nixlore.dev>
In-Reply-To: <350146@nixpkgs.nixlore.dev>
References: <350146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350146/commits/9637c2fe2d8c0754611c400c1a18babfd91e41a9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/json-c/json-c/blob/json-c-0.18-20240915/ChangeLog
---
 pkgs/by-name/js/json_c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index 943712e2b8db..ca8d7e178336 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "json-c";
-  version = "0.17";
+  version = "0.18";
 
   src = fetchFromGitHub {
     owner = "json-c";
     repo = "json-c";
-    rev = "json-c-0.17-20230812";
-    hash = "sha256-R5KIJ0xVgGqffjzJaZvvvhAneJ+ZBuanyF6KYTTxb58=";
+    rev = "json-c-0.18-20240915";
+    hash = "sha256-UyMXr8Vc6kDOx1/lD2YKPiHdaTotXAF9ak0yQuwrSUA=";
   };
 
   outputs = [ "out" "dev" ];
