From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] koboldcpp: drop `stdenv.hostPlatform.isAarch64` requirement
Date: Thu, 21 Nov 2024 18:05:52 +0000
Message-ID: <357953.patch.a7da1c2d131e@nixpkgs.nixlore.dev>
In-Reply-To: <357953@nixpkgs.nixlore.dev>
References: <357953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357953/commits/a7da1c2d131ec06d691139d2420a1cd62b923308
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2417739679
(cherry picked from commit 30a3b42239b001ec62ef6f5d97e44304543edb68)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 4a21e9a287d1..75fd893be953 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -29,7 +29,7 @@
 
   vulkanSupport ? true,
   vulkan-loader,
-  metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
+  metalSupport ? stdenv.hostPlatform.isDarwin,
 }:
 
 let
