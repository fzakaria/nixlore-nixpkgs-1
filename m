From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] dsf2flac: unstable-2021-07-31 -> 0-unstable-2025-01-31
Date: Fri, 20 Jun 2025 20:51:09 +0000
Message-ID: <418539.patch.6ffa02e4d1df@nixpkgs.nixlore.dev>
In-Reply-To: <418539@nixpkgs.nixlore.dev>
References: <418539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418539/commits/6ffa02e4d1dfe7220e4e50f12cb318800d8dd2cc
X-GitHub-Login: leeaustinadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4285cec612d16e515d5463e0389ca5ccb45d33cd)
---
 pkgs/by-name/ds/dsf2flac/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ds/dsf2flac/package.nix b/pkgs/by-name/ds/dsf2flac/package.nix
index 1f94ca04820d..f690db195c8b 100644
--- a/pkgs/by-name/ds/dsf2flac/package.nix
+++ b/pkgs/by-name/ds/dsf2flac/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "dsf2flac";
-  version = "unstable-2021-07-31";
+  version = "0-unstable-2025-01-31";
 
   src = fetchFromGitHub {
     owner = "hank";
     repo = "dsf2flac";
-    rev = "6b109cd276ec7c7901f96455c77cf2d2ebfbb181";
-    sha256 = "sha256-VlXfywgYhI2QuGQvpD33BspTTgT0jOKUV3gENq4HiBU=";
+    rev = "39d43901ce27d0cc53b5a4eb277a65082e9906f0";
+    hash = "sha256-I8BupNE49+9oExR/GhoZUVbCHhDJEz3hhvQnbi8ZVGs=";
   };
 
   buildInputs = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   meta = {
     description = "DSD to FLAC transcoding tool";
     homepage = "https://github.com/hank/dsf2flac";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ artemist ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "dsf2flac";
