From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-cts: 1.3.9.0 -> 1.3.9.1
Date: Mon, 05 Aug 2024 12:29:28 +0000
Message-ID: <332469.patch.df8ca10031e7@nixpkgs.nixlore.dev>
In-Reply-To: <332469@nixpkgs.nixlore.dev>
References: <332469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332469/commits/df8ca10031e794474fbd2a223f089466f061ef45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-cts/default.nix |  4 ++--
 pkgs/tools/graphics/vulkan-cts/sources.nix | 16 ++++++++--------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
index b4e6db869a34..c9aea1e4db78 100644
--- a/pkgs/tools/graphics/vulkan-cts/default.nix
+++ b/pkgs/tools/graphics/vulkan-cts/default.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.3.9.0";
+  version = "1.3.9.1";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "vulkan-cts-${finalAttrs.version}";
-    hash = "sha256-JCepNBVHaN4KXRcLOZ2z7toBMri90tV7kjNWHRXRESE=";
+    hash = "sha256-ivXjD+8+DyG4WJUGhdzBDCsNlb7IJuEOgtCyLdND8GM=";
   };
 
   prePatch = ''
diff --git a/pkgs/tools/graphics/vulkan-cts/sources.nix b/pkgs/tools/graphics/vulkan-cts/sources.nix
index 9e0ed7502ce7..8abced657fd9 100644
--- a/pkgs/tools/graphics/vulkan-cts/sources.nix
+++ b/pkgs/tools/graphics/vulkan-cts/sources.nix
@@ -11,8 +11,8 @@ rec {
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "b9b8fd917b195f680a1ce3f3f663c03e1c82579d";
-    hash = "sha256-85kHk1KqhhOqLodRVVpQMhE44IQnzLoFXf/YPNY8aUI=";
+    rev = "2b19bf7e1bc0b60cf2fe9d33e5ba6b37dfc1cc83";
+    hash = "sha256-/rDgVkem40aiL3YRSCIMGiJiIE/K6UZhMzGYZsV6mws=";
   };
 
   jsoncpp = fetchFromGitHub {
@@ -32,22 +32,22 @@ rec {
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "4f7b471f1a66b6d06462cd4ba57628cc0cd087d7";
-    hash = "sha256-CAmDDqeMVKNdV/91VQYAKyCc+e+H99PRYZzt5WjswBI=";
+    rev = "db5a00f8cebe81146cafabf89019674a3c4bf03d";
+    hash = "sha256-5lRPxsfXGWimJ7jNtM6kJembcAz357ER8PwFXnh6o4E=";
   };
 
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "dd4b663e13c07fea4fbb3f70c1c91c86731099f7";
-    hash = "sha256-at3krE0torhjg7G+NkX0/ewc26Sg/1t2xW7wghAAuZo=";
+    rev = "4c7e1fa5c3d988cca0e626d359d30b117b9c2822";
+    hash = "sha256-us9jX4WU5Dkpkeq6sBmNM7GMyqPjA7QyVUJDVdMttoI=";
   };
 
   vulkan-docs = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Docs";
-    rev = "dedb71a7edc6d5af3f9bfd5e2ef53814de999ef7";
-    hash = "sha256-A61qx7sdcRipX4mHpGJVhd9Qlcv1xcjeGGnfyblMxUg=";
+    rev = "7bb606eb87cde1d34f65f36f4d4c6f2c78f072c8";
+    hash = "sha256-T2Vgcj6/Yg7GtYQmS1I1YBfPsb3KqL+5horsTtR+z2I=";
   };
 
   vulkan-validationlayers = fetchFromGitHub {
