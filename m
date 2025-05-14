From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrcode: 0-unstable-2024-07-18 -> 0-unstable-2025-04-29
Date: Wed, 14 May 2025 15:37:55 +0000
Message-ID: <407059.patch.d25a230f48c4@nixpkgs.nixlore.dev>
In-Reply-To: <407059@nixpkgs.nixlore.dev>
References: <407059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407059/commits/d25a230f48c45de942283070c3772451c225ad66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrcode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qr/qrcode/package.nix b/pkgs/by-name/qr/qrcode/package.nix
index ccb66cc4c539..e15f7ca636cb 100644
--- a/pkgs/by-name/qr/qrcode/package.nix
+++ b/pkgs/by-name/qr/qrcode/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "qrcode";
-  version = "0-unstable-2024-07-18";
+  version = "0-unstable-2025-04-29";
 
   src = fetchFromGitHub {
     owner = "qsantos";
     repo = "qrcode";
-    rev = "6e882a26a30ab9478ba98591ecc547614fb62b69";
-    hash = "sha256-wJL+XyYnI8crKVu+xwCioD5YcFjE5a92qkbOB7juw+s=";
+    rev = "29140c67b69b79e5c8a52911489648853fddf85f";
+    hash = "sha256-WQeZB8G9Nm68mYmLr0ksZdFDcQxF54X0yJxigJZWvMo=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
