From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: 1.9.10 -> 1.9.20
Date: Thu, 02 Nov 2023 12:01:54 +0000
Message-ID: <264999.patch.d2d4080a5103@nixpkgs.nixlore.dev>
In-Reply-To: <264999@nixpkgs.nixlore.dev>
References: <264999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264999/commits/d2d4080a510341e098fd508d23b8ecbb7ff74c4b
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/native.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
index 4f6dddb3fa13..b7846b57a26e 100644
--- a/pkgs/development/compilers/kotlin/native.nix
+++ b/pkgs/development/compilers/kotlin/native.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "1.9.10";
+  version = "1.9.20";
 
   src = let
     getArch = {
@@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
       "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-${arch}-${version}.tar.gz";
 
     getHash = arch: {
-      "macos-aarch64" = "1pn371hy6hkyji4vkfiw3zw30wy0yyfhkxnkkyr8m0609945mkyj";
-      "macos-x86_64" = "13c28czvja93zaff0kzqf8crzh998l90gznq0cl6k2j3c0jhyrgm";
-      "linux-x86_64" = "0nxaiwn4akfpkibq42y8kfn5hdd7vzkm296qx4a9ai7l36cngcqx";
+      "macos-aarch64" = "0r9g8la6qckahjqsip698l2hajmy50bv5mgw3mbjzl33r8xqh3k3";
+      "macos-x86_64" = "1mfgyh77ngsm4l1zq5irz80p3h3073fdahzpfjn323q2sgqy4w4s";
+      "linux-x86_64" = "0g5j1mc5scr9p94i2gp26m9bg02q3x3y9q4b6zsairh6hl2jx8vx";
     }.${arch};
   in
     fetchurl {
