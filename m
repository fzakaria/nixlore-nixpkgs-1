From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] spirv-tools: 1.3.283.0 -> 1.3.290.0
Date: Sat, 31 Aug 2024 10:52:09 +0000
Message-ID: <338599.patch.4441399c6475@nixpkgs.nixlore.dev>
In-Reply-To: <338599@nixpkgs.nixlore.dev>
References: <338599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338599/commits/4441399c6475e24c34fed6e979d86b00f12c326d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Tools/compare/vulkan-sdk-1.3.283.0...vulkan-sdk-1.3.290.0
---
 pkgs/development/tools/spirv-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
index 50d04ba050c3..40764df42280 100644
--- a/pkgs/development/tools/spirv-tools/default.nix
+++ b/pkgs/development/tools/spirv-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "1.3.283.0";
+  version = "1.3.290.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
     rev = "vulkan-sdk-${version}";
-    hash = "sha256-at3krE0torhjg7G+NkX0/ewc26Sg/1t2xW7wghAAuZo=";
+    hash = "sha256-5swjNHeJpsCDkUVBL1uFqAzOPFzCESsYtDfRkno2bN4=";
   };
 
   # The cmake options are sufficient for turning on static building, but not
