From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-mit: 5.14.3 -> 5.14.4
Date: Sat, 10 May 2025 13:57:46 +0000
Message-ID: <405898.patch.daf712f5b830@nixpkgs.nixlore.dev>
In-Reply-To: <405898@nixpkgs.nixlore.dev>
References: <405898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405898/commits/daf712f5b830a879cbc90f8ceb5beed1dabdb3c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-mit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-mit/package.nix b/pkgs/by-name/gi/git-mit/package.nix
index 67243bc79901..26cf93af31c2 100644
--- a/pkgs/by-name/gi/git-mit/package.nix
+++ b/pkgs/by-name/gi/git-mit/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "5.14.3";
+  version = "5.14.4";
 in
 rustPlatform.buildRustPackage {
   pname = "git-mit";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
     owner = "PurpleBooth";
     repo = "git-mit";
     rev = "v${version}";
-    hash = "sha256-+7rl4wxVQq4bLBsnLSeJD+1kkRuf7FCi81pXGrNNOPI=";
+    hash = "sha256-8XWwzR9TiSCU6fKbrulKpCDFDEyzQpaT2nrahF8iac8=";
   };
 
   useFetchCargoVendor = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage {
     ./libgit2-update.patch
   ];
 
-  cargoHash = "sha256-uoS6vmHmOVkHS81mrsbbXqP/dAC/FNHAlpTDHSa632k=";
+  cargoHash = "sha256-B2XRdcwcFxMwnDl5ndIw72OEsn6D2Y8rIoeO4tclJkk=";
 
   nativeBuildInputs = [ pkg-config ];
 
