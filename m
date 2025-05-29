From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] koboldcpp: enable `vulkanSupport` for darwin
Date: Thu, 29 May 2025 15:03:04 +0000
Message-ID: <412105.patch.bd7d95216a6e@nixpkgs.nixlore.dev>
In-Reply-To: <412105@nixpkgs.nixlore.dev>
References: <412105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412105/commits/bd7d95216a6e90c6a23bc3087030dd4d2c040802
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63ae011fe705786348198de1245a14d9e29ac87f)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index c794db976700..69170ecc2d58 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -23,7 +23,7 @@
   clblast,
   ocl-icd,
 
-  vulkanSupport ? (!stdenv.hostPlatform.isDarwin),
+  vulkanSupport ? true,
   vulkan-loader,
   shaderc,
   metalSupport ? stdenv.hostPlatform.isDarwin,
