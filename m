From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] electron_26-bin: 26.3.0 -> 26.4.2
Date: Sat, 21 Oct 2023 14:51:56 +0000
Message-ID: <262557.patch.9f5e33a00c99@nixpkgs.nixlore.dev>
In-Reply-To: <262557@nixpkgs.nixlore.dev>
References: <262557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262557/commits/9f5e33a00c99e3df94d270bff16c5fb486c0491a
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v26.4.2
---
 pkgs/development/tools/electron/binary/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/default.nix b/pkgs/development/tools/electron/binary/default.nix
index 87b7dba632ec..745186188175 100644
--- a/pkgs/development/tools/electron/binary/default.nix
+++ b/pkgs/development/tools/electron/binary/default.nix
@@ -158,13 +158,13 @@ rec {
     headers = "0z918k6bz7kgp7xf9d1kpkgg9jv2s37h8fckymgcwvbsz0ir7sxd";
   };
 
-  electron_26-bin = mkElectron "26.3.0" {
-    armv7l-linux = "c444d805381a8125eb16f24369bbc370751c1f6bfaa0d4613a7a94ad797f5059";
-    aarch64-linux = "740b779bf3a2032fedb6c1902e537f61e88c5e245a4e8815ec8cf471ff38aceb";
-    x86_64-linux = "38e2a68361566faa2e7f2a4639cfedee3a5889d5f64018b2ad055c8f40516312";
-    x86_64-darwin = "ea9434ad717f12771f8c508b664ed8d18179b397910ce81f4b6e21efce90b754";
-    aarch64-darwin = "97cb2d00d06f331b4c028fa96373abdd7b5a71c2aa31b56cdf67d391f889f384";
-    headers = "00r11n0i0j7brkjbb8b0b4df6kgkwdplic4l50y9l4a7sbg6i43m";
+  electron_26-bin = mkElectron "26.4.2" {
+    armv7l-linux = "98a5c350dd3d6bf941ad61400480c807bc8a8ca999c31021f2b2408fd90ac45b";
+    aarch64-linux = "94293d50e835221d4c80c132e569eee399e57ee198b9082cf846f16057453d08";
+    x86_64-linux = "546f9ecad6d5bf538af7290ed6bc4e5d32ef23ffde856a1c6beeb613239db039";
+    x86_64-darwin = "3de83b935b6934de799d4d29e6144665df5569241f941156a0813b4fdf6bb5da";
+    aarch64-darwin = "a6f426f17a1528de8a603eaab3411d873c0b4a3e50effe4567e9336dc8c189e1";
+    headers = "02zs6qx77y6vvvbqp0017wy92mi7agng9mm3z8ninhg9b4z1vx44";
   };
 
   electron_27-bin = mkElectron "27.0.0" {
