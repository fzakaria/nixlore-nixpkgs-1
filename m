From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint: 1.94.6 -> 1.94.8
Date: Tue, 20 Feb 2024 19:21:08 +0000
Message-ID: <290242.patch.56b011f4ae8e@nixpkgs.nixlore.dev>
In-Reply-To: <290242@nixpkgs.nixlore.dev>
References: <290242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290242/commits/56b011f4ae8e022e284fd0ff5d198c5cc1fc0c03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfprint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
index 3c1b14eaf909..733ec519fcd8 100644
--- a/pkgs/development/libraries/libfprint/default.nix
+++ b/pkgs/development/libraries/libfprint/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libfprint";
-  version = "1.94.6";
+  version = "1.94.8";
   outputs = [ "out" "devdoc" ];
 
   src = fetchFromGitLab {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "libfprint";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-lDnAXWukBZSo8X6UEVR2nOMeVUi/ahnJgx2cP+vykZ8=";
+    hash = "sha256-PZr4ZeVnuCKYfI8CKvRqBwalxsz9Ka17kSuLflwl7mE=";
   };
 
   postPatch = ''
