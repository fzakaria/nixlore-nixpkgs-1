From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycompress: 1.2.11 -> 1.2.13
Date: Mon, 02 Dec 2024 16:39:01 +0000
Message-ID: <361148.patch.62b5e44e1298@nixpkgs.nixlore.dev>
In-Reply-To: <361148@nixpkgs.nixlore.dev>
References: <361148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361148/commits/62b5e44e12982690da2d27fefb6489cb469a1262
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycompress/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinycompress/package.nix b/pkgs/by-name/ti/tinycompress/package.nix
index f49255e552ee..3126b4b51c5d 100644
--- a/pkgs/by-name/ti/tinycompress/package.nix
+++ b/pkgs/by-name/ti/tinycompress/package.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tinycompress";
-  version = "1.2.11";
+  version = "1.2.13";
 
   src = fetchurl {
     url = "mirror://alsa/tinycompress/tinycompress-${version}.tar.bz2";
-    hash = "sha256-6754jCgyjnzKJFqvkZSlrQ3JHp4NyIPCz5/rbULJ8/w=";
+    hash = "sha256-Dv5svXv/MZg+DUFt8ENnZ2ZcxM1w0njAbODoPg7qtds=";
   };
 
   meta = with lib; {
