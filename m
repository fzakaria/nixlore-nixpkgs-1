From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] iscc: 6.2.2 -> 6.4.1
Date: Sat, 15 Mar 2025 11:46:26 +0000
Message-ID: <390108.patch.8ad15bf85bce@nixpkgs.nixlore.dev>
In-Reply-To: <390108@nixpkgs.nixlore.dev>
References: <390108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390108/commits/8ad15bf85bce80e5e973416066b0d7a63b17022a
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest 6.4.2 is not supported by the innoextract.
---
 pkgs/by-name/is/iscc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index d424a8b637b3..043727e8edcd 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "6.2.2";
+  version = "6.4.1";
   majorVersion = builtins.substring 0 1 version;
 in
 stdenvNoCC.mkDerivation rec {
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
   inherit version;
   src = fetchurl {
     url = "https://files.jrsoftware.org/is/${majorVersion}/innosetup-${version}.exe";
-    hash = "sha256-gRfRDQCirTOhOQl46jhyhhwzDgh5FEEKY3eyLExbhWM=";
+    hash = "sha256-9Bdg4fGuFdIIm7arFi4hcguSrnUG7XBmezkgAGPWjjQ=";
   };
   nativeBuildInputs = [
     innoextract
