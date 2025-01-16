From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: Add yet another batch of missing wivrn deps
Date: Thu, 16 Jan 2025 20:23:33 +0000
Message-ID: <374373.patch.d1aedcf81e1d@nixpkgs.nixlore.dev>
In-Reply-To: <374373@nixpkgs.nixlore.dev>
References: <374373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374373/commits/d1aedcf81e1d7d57d3165e797051a2ed52fbec6b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 88a004b7e76c..40b06fe28f96 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -81,8 +81,20 @@ buildFHSEnv {
         ninja
         glslang
         gst_all_1.gstreamer
+        gdk-pixbuf
+        lerc
+        libsysprof-capture
+        libbsd
+        libdeflate
         libdrm
+        libGL
         libnotify
+        libpng
+        libselinux
+        libsepol
+        libtiff
+        libuuid
+        libwebp
         openssl
         openxr-loader
         vulkan-loader
