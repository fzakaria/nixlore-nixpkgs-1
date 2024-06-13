From: "Brandon Lotero" <blotero@fluidattacks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: 13.2.0 -> 13.11.0
Date: Thu, 13 Jun 2024 23:22:33 +0000
Message-ID: <319676.patch.c27cab79f15b@nixpkgs.nixlore.dev>
In-Reply-To: <319676@nixpkgs.nixlore.dev>
References: <319676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319676/commits/c27cab79f15be9390d754332336ae174733f6001
X-GitHub-Login: blotero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index 8ce3c5aef739..3a3392300d95 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -18,11 +18,11 @@ let
   availableBinaries = {
     x86_64-linux = {
       platform = "linux-x64";
-      checksum = "sha256-9o0nprGcJhudS1LNm+T7Vf0Dwd1RBauYKI+w1FBQ3ZM=";
+      checksum = "sha256-nimnr5JYlgdudbXGV+b0Hit8bZjZw+MY2C2qSlyx2cg=";
     };
     aarch64-linux = {
       platform = "linux-arm64";
-      checksum = "sha256-aW3cUZqAdiOLzOC9BQM/bTkDVyw24Dx9nBSXgbiKe4c=";
+      checksum = "sha256-QTDpVs4Fv+CsLxhrUxY1cYHyOqW7bXbAo3Nn4axV55c=";
     };
   };
   inherit (stdenv.hostPlatform) system;
@@ -30,7 +30,7 @@ let
   inherit (binary) platform checksum;
 in stdenv.mkDerivation rec {
   pname = "cypress";
-  version = "13.2.0";
+  version = "13.11.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${version}/${platform}/cypress.zip";
