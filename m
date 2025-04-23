From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] spirv-llvm-translator: 19.1.0 -> 19.1.6
Date: Wed, 23 Apr 2025 16:23:50 +0000
Message-ID: <401171.patch.468cca660d9e@nixpkgs.nixlore.dev>
In-Reply-To: <401171@nixpkgs.nixlore.dev>
References: <401171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401171/commits/468cca660d9e5be4c1680f4cd9f5057d4e1aa76b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 74355a5d1d48..7dede43010fe 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -18,9 +18,9 @@ let
 
   # ROCm, if actively updated will always be at the latest version
   versions = {
-    "19" = {
-      version = "19.1.0";
-      rev = "dad1f0eaab8047a4f73c50ed5f3d1694b78aae97";
+    "19" = rec {
+      version = "19.1.6";
+      rev = "v${version}";
       hash = "sha256-mUvDF5y+cBnqUaHjyiiE8cJGH5MfQMqGFy6bYv9vCVY=";
     };
     "18" = rec {
