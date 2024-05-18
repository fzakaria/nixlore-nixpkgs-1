From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2c: 3.1 -> python-experimental
Date: Sat, 18 May 2024 18:20:17 +0000
Message-ID: <312715.patch.c7fec548cde0@nixpkgs.nixlore.dev>
In-Reply-To: <312715@nixpkgs.nixlore.dev>
References: <312715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312715/commits/c7fec548cde0f50b447da76c55a8e716b0b7e25a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/re2c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 311be4ccdc29..9071ef6783e0 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "re2c";
-  version = "3.1";
+  version = "python-experimental";
 
   src = fetchFromGitHub {
     owner  = "skvadrik";
     repo   = "re2c";
     rev    = version;
-    sha256 = "sha256-7zZdLby7HdNoURgdkg+xnlp6VDCACcyGCTtjM43OLd4=";
+    sha256 = "sha256-UMe7kihW8u4fEk8iy5RUTeHoFUlyTR8eudeQp+Zf9Co=";
   };
 
   nativeBuildInputs = [
