From: "Merleur l'enchantin" <le.neko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwig-studio: 5.3.2 -> 5.3.5
Date: Wed, 09 Apr 2025 20:57:22 +0000
Message-ID: <397486.patch.3dc06198d99e@nixpkgs.nixlore.dev>
In-Reply-To: <397486@nixpkgs.nixlore.dev>
References: <397486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397486/commits/3dc06198d99e1bfab336f59f2bebbe737554b677
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index a66f916a9667..38f8f1cac98c 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -31,12 +31,12 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio-unwrapped";
-  version = "5.3.2";
+  version = "5.3.5";
 
   src = fetchurl {
     name = "bitwig-studio-${version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
-    hash = "sha256-QKt/myqmoVVffNwkfGcAoknAiZu3D+s7d2lJgtWpvk4=";
+    hash = "sha256-dfEWOQTZVMUb6v+u2wQlFgTXupokFTjWgKKA6W/Rrzc=";
   };
 
   nativeBuildInputs = [
