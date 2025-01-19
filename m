From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunshine: pin to boost186
Date: Sun, 19 Jan 2025 14:50:45 +0000
Message-ID: <375077.patch.de37c7cabafd@nixpkgs.nixlore.dev>
In-Reply-To: <375077@nixpkgs.nixlore.dev>
References: <375077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375077/commits/de37c7cabafdb113b40cd3c4998d3d1975c784b0
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 0ee8b47422e8..25e524692a12 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -15,7 +15,7 @@
   libxcb,
   openssl,
   libopus,
-  boost,
+  boost186,
   pkg-config,
   libdrm,
   wayland,
@@ -118,7 +118,7 @@ stdenv'.mkDerivation rec {
       xorg.libXi
       openssl
       libopus
-      boost
+      boost186 # does not build with 1.87 -- remove when upgrading to next stable release
       libdrm
       wayland
       libffi
