From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vulkan-loader: 1.3.268.0 -> 1.3.274
Date: Wed, 20 Dec 2023 15:40:39 +0000
Message-ID: <275668.patch.d5fd2b5825cc@nixpkgs.nixlore.dev>
In-Reply-To: <275668@nixpkgs.nixlore.dev>
References: <275668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275668/commits/d5fd2b5825cc7348914b07f5a9834faad148cce4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/Vulkan-Loader/compare/v1.3.268.0...v1.3.274
---
 pkgs/development/libraries/vulkan-loader/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 068c1d3d2c2a..88507a8f8eb8 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-loader";
-  version = "1.3.268.0";
+  version = "1.3.274";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Loader";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-TDn8eVz1fhGfvUiGcxqOk2BN9tuIF5+ssIXtOo3weS0=";
+    rev = "v${version}";
+    hash = "sha256-QXDcJBNryOAxs2w0TV31sT3w0vTDp1k4j9e1jDM662U=";
   };
 
   patches = [ ./fix-pkgconfig.patch ];
