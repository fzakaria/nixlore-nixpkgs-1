From: "Niels Ganser" <niels@ganser.consulting>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Tue, 27 May 2025 08:02:12 +0000
Message-ID: <411325.patch.c0386476f13f@nixpkgs.nixlore.dev>
In-Reply-To: <411325@nixpkgs.nixlore.dev>
References: <411325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411325/commits/c0386476f13f79a6c3fcb3263fd7b2c2627541df
X-GitHub-Login: niels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dlundqvist/xone/releases/tag/v0.3.1
https://github.com/dlundqvist/xone/compare/6b9d59aed71f6de543c481c33df4705d4a590a31...v0.3.1
---
 pkgs/os-specific/linux/xone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index 2d25ba6cdb67..6a483776f1be 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.3-unstable-2024-12-23";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "dlundqvist";
     repo = "xone";
-    rev = "6b9d59aed71f6de543c481c33df4705d4a590a31";
-    hash = "sha256-MpxP2cb0KEPKaarjfX/yCbkxIFTwwEwVpTMhFcis+A4=";
+    rev = "197b160f7806d7d27117b12198cacb7656a07f1f";
+    hash = "sha256-qMZlQgAe5vB5zfuhyK7EBxIwfhnC5MvnF/qr3BGnDms=";
   };
 
   setSourceRoot = ''
