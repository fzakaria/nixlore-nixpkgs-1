From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] koboldcpp: enable `vulkanSupport` for darwin
Date: Thu, 24 Apr 2025 11:58:36 +0000
Message-ID: <401421.patch.bc15e0e18954@nixpkgs.nixlore.dev>
In-Reply-To: <401421@nixpkgs.nixlore.dev>
References: <401421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401421/commits/bc15e0e189549e9897ecd2220fac296bddb1706a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
