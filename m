From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: add libnotify dependency to wivrn
Date: Thu, 09 Jan 2025 03:30:55 +0000
Message-ID: <372276.patch.0e5f06c6af75@nixpkgs.nixlore.dev>
In-Reply-To: <372276@nixpkgs.nixlore.dev>
References: <372276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372276/commits/0e5f06c6af75f464d924c31126059d9081787355
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index ca1b45ebc3b3..88a004b7e76c 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -82,6 +82,7 @@ buildFHSEnv {
         glslang
         gst_all_1.gstreamer
         libdrm
+        libnotify
         openssl
         openxr-loader
         vulkan-loader
