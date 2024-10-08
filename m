From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] spirv-cross: 1.3.290.0 -> 1.3.296.0
Date: Tue, 08 Oct 2024 17:20:35 +0000
Message-ID: <347317.patch.90a6594eba8a@nixpkgs.nixlore.dev>
In-Reply-To: <347317@nixpkgs.nixlore.dev>
References: <347317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347317/commits/90a6594eba8ad04fd6d781809e78d067425c3bb3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Cross/compare/vulkan-sdk-1.3.290.0...vulkan-sdk-1.3.296.0

Changelog: https://github.com/KhronosGroup/SPIRV-Cross/releases/tag/1.3.296.0
---
 pkgs/tools/graphics/spirv-cross/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
index ee211e6c0318..7115a09bd8e9 100644
--- a/pkgs/tools/graphics/spirv-cross/default.nix
+++ b/pkgs/tools/graphics/spirv-cross/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spirv-cross";
-  version = "1.3.290.0";
+  version = "1.3.296.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Cross";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-h5My9PbPq1l03xpXQQFolNy7G1RhExtTH6qPg7vVF/8=";
+    hash = "sha256-HKEh/UQzDQEOvJGHQlM6kEYVZrMaUBOcOGjjHWXSPoo=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
