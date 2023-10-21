From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] electron_27-bin: 27.0.0 -> 27.0.2
Date: Sat, 21 Oct 2023 14:51:57 +0000
Message-ID: <262557.patch.bbaa54739cbc@nixpkgs.nixlore.dev>
In-Reply-To: <262557@nixpkgs.nixlore.dev>
References: <262557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262557/commits/bbaa54739cbc761562c1cd2ca7f4a0c19a111a43
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v27.0.2
---
 pkgs/development/tools/electron/binary/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/default.nix b/pkgs/development/tools/electron/binary/default.nix
index 745186188175..7b542eaa8d19 100644
--- a/pkgs/development/tools/electron/binary/default.nix
+++ b/pkgs/development/tools/electron/binary/default.nix
@@ -167,12 +167,12 @@ rec {
     headers = "02zs6qx77y6vvvbqp0017wy92mi7agng9mm3z8ninhg9b4z1vx44";
   };
 
-  electron_27-bin = mkElectron "27.0.0" {
-    armv7l-linux = "81070012b0abbd763c59301044585be7a0f0092d80f9a8507744720e267dae2e";
-    aarch64-linux = "202c5c6817081739e7bf15127c17c84ce2e553457c69a17557dec0928d40f354";
-    x86_64-linux = "6c31e5733513c86eb5bb30169800bba5de8a055baadd9e0a5d153ea8fd2324ae";
-    x86_64-darwin = "8c2b944f3949265526410704ecd925c85ebb20d61f5c739081336bd1d29bd083";
-    aarch64-darwin = "2fc319c53f6dc61e2e424d46712caead7022b5124c9674f3b15b45c556dd0623";
-    headers = "1pb8xhaarkmgss00ap4jbf693i03z4mwh5ilpkz6dsg1b9fka84q";
+  electron_27-bin = mkElectron "27.0.1" {
+    armv7l-linux = "d984fd567b7fca61149982ca42aac16eb53f42fa9b49e44b50674fa77cae0108";
+    aarch64-linux = "7e4a93c5dd8db54e1ba9a6af54e83d3c22be2d95adb4bf20c561927877fcdfa1";
+    x86_64-linux = "a289a35a022577b4ed19e871754eab2b7267b977e1d756ec1976c95d5275d826";
+    x86_64-darwin = "2509c623097c16e57dfd498043cd9253b6195ee5c98faef0b7654fbce78b667b";
+    aarch64-darwin = "e79d3b397a456cab6b3f7b33578d23616df8501577e7321c1e71b87f5999ea55";
+    headers = "1schdzsq8z0n1f1qlj435bv8k34q54bj23f9cm3gipawb7fr1h8z";
   };
 }
