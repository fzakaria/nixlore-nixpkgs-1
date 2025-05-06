From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] vulkan-tools-lunarg: 1.4.309.0 -> 1.4.313.0
Date: Tue, 06 May 2025 17:48:18 +0000
Message-ID: <404696.patch.6f3fbb3ec1c6@nixpkgs.nixlore.dev>
In-Reply-To: <404696@nixpkgs.nixlore.dev>
References: <404696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404696/commits/6f3fbb3ec1c6bafb057399e3f44c00f357934d9f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LunarG/VulkanTools/compare/vulkan-sdk-1.4.309.0...vulkan-sdk-1.4.313.0
---
 pkgs/by-name/vu/vulkan-tools-lunarg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
index aba64ca15338..88791c0cd774 100644
--- a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools-lunarg";
-  version = "1.4.309.0";
+  version = "1.4.313.0";
 
   src = fetchFromGitHub {
     owner = "LunarG";
     repo = "VulkanTools";
     rev = "vulkan-sdk-${version}";
-    hash = "sha256-M4DM9gUJXB+4npbtxPdVaxsh4AqKQ9J6nexa9y1an9w=";
+    hash = "sha256-VJxomhzHEIbQ8CUzlUN2fvBF+M9854FlIR0fE2RgppM=";
   };
 
   nativeBuildInputs = [
