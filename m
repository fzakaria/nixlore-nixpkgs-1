From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-amber: unstable-2024-08-21 -> unstable-2025-02-03
Date: Tue, 11 Feb 2025 11:42:22 +0000
Message-ID: <381140.patch.9107131d4625@nixpkgs.nixlore.dev>
In-Reply-To: <381140@nixpkgs.nixlore.dev>
References: <381140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381140/commits/9107131d462547993ac54e2aa111208cc98a6390
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest commit. Adds Vulkan 1.4 support.
---
 pkgs/by-name/go/google-amber/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/go/google-amber/package.nix b/pkgs/by-name/go/google-amber/package.nix
index 9cc066bb09c3..187ba46ab539 100644
--- a/pkgs/by-name/go/google-amber/package.nix
+++ b/pkgs/by-name/go/google-amber/package.nix
@@ -18,8 +18,8 @@ let
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "e8dd0b6903b34f1879520b444634c75ea2deedf5";
-    hash = "sha256-B6jVCeoFjd2H6+7tIses+Kj8DgHS6E2dkVzQAIzDHEc=";
+    rev = "340bf88f3fdb4f4a25b7071cd2c1205035fc6eaa";
+    hash = "sha256-3h27yE6k4BgUAugQCkpUYO5aIHpK6Anyh90y3q+aYpM=";
   };
 
   lodepng = fetchFromGitHub {
@@ -32,34 +32,34 @@ let
   shaderc = fetchFromGitHub {
     owner = "google";
     repo = "shaderc";
-    rev = "f59f0d11b80fd622383199c867137ededf89d43b";
-    hash = "sha256-kHz8Io5GZDWv1FjPyBWRpnKhGygKhSU4L9zl/AKXZlU=";
+    rev = "690d259384193c90c01b52288e280b05a8481121";
+    hash = "sha256-p4tP/8lRy0tpdDHIuh2/tWPIBBr2ludFRSr+Q2TbUic=";
   };
 
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "5e3ad389ee56fca27c9705d093ae5387ce404df4";
-    hash = "sha256-gjF5mVTXqU/GZzr2S6oKGChgvqqHcQSrEq/ePP2yJys=";
+    rev = "3f17b2af6784bfa2c5aa5dbb8e0e74a607dd8b3b";
+    hash = "sha256-MCQ+i9ymjnxRZP/Agk7rOGdHcB4p67jT4J4athWUlcI=";
   };
 
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "9241a58a8028c49510bc174b6c970e3c2b4b8e51";
-    hash = "sha256-0qHUpwNDJI2jV4h68QaTNPIwTPxwTt0iAUnMXqFCiJE=";
+    rev = "13b59bf1d84054b8ccd29cdc6b1303f69e8f9e77";
+    hash = "sha256-k/mTHiLbZdnslC24fjcrzqsZYMyVaAADGEqngqJcC2c=";
   };
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amber";
-  version = "unstable-2024-08-21";
+  version = "unstable-2025-02-03";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "amber";
-    rev = "66399a35927606a435bf7a59756e87e6cb5a0013";
-    hash = "sha256-PCO64zI/vzp4HyGz5WpeYpCBeaWjTvz1punWsTz1yiM=";
+    rev = "3f078e41d86ca1a5881560f00e26198f59bb8ac0";
+    hash = "sha256-pAotVFmtEGp9GKmDD0vrbfbO+Xt2URmM8gYCjl0LEnk=";
   };
 
   buildInputs = [
