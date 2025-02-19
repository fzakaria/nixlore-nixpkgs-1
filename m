From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: update to latest HEAD
Date: Wed, 19 Feb 2025 18:31:37 +0000
Message-ID: <383454.patch.4cebf9c071e1@nixpkgs.nixlore.dev>
In-Reply-To: <383454@nixpkgs.nixlore.dev>
References: <383454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383454/commits/4cebf9c071e1cc4cd0a74657bdf8295c5521a394
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index 7a3ce5677280..ec50399ac3bc 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2024-08-21";
+  version = "0-unstable-2025-02-04";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "40f2ae604f3b94b7f818680ac53d4683c629bcf3";
-    hash = "sha256-Z8hW/GQjnnojoLeetrBlMnAJ9sP9ELv1lSQJjYPxtRc=";
+    rev = "9c1686439f97ae6e1ca8f1fb785b545303adfebc";
+    hash = "sha256-0uABsjAVn+wAN8hMkM38CepSV4gYtIL0WHDq25TohZ0=";
   };
 
   nativeBuildInputs = [
