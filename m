From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-headers: 1.3.283.0 -> 1.3.289
Date: Sat, 06 Jul 2024 13:09:15 +0000
Message-ID: <325038.patch.959a4b1440d3@nixpkgs.nixlore.dev>
In-Reply-To: <325038@nixpkgs.nixlore.dev>
References: <325038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325038/commits/959a4b1440d3d6fc20b4b08ce43c0f77a0373fd2
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vulkan-headers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-headers/default.nix b/pkgs/development/libraries/vulkan-headers/default.nix
index cd9dbec03208..dc93f5225bff 100644
--- a/pkgs/development/libraries/vulkan-headers/default.nix
+++ b/pkgs/development/libraries/vulkan-headers/default.nix
@@ -1,15 +1,15 @@
 { lib, stdenv, fetchFromGitHub, cmake }:
 stdenv.mkDerivation rec {
   pname = "vulkan-headers";
-  version = "1.3.283.0";
+  version = "1.3.289";
 
   nativeBuildInputs = [ cmake ];
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Headers";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-DpbTYlEJPtyf/m9QEI8fdAm1Hw8MpFd+iCd7WB2gp/M=";
+    rev = "v${version}";
+    hash = "sha256-pcsTzdSTMwGZ4daEIS24s5COim4C6edIBcrUTbXIEBw=";
   };
 
   passthru.updateScript = ./update.sh;
