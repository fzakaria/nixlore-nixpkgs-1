From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscodium: 1.96.0.24347 -> 1.96.0.24352
Date: Tue, 17 Dec 2024 17:50:26 +0000
Message-ID: <365954.patch.1b5533a6371e@nixpkgs.nixlore.dev>
In-Reply-To: <365954@nixpkgs.nixlore.dev>
References: <365954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365954/commits/1b5533a6371eb92db3496c130b668a6670ec7b96
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/VSCodium/vscodium/releases/tag/1.96.0.24352
---
 pkgs/applications/editors/vscode/vscodium.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 6e9333c57731..8127649069fe 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -26,11 +26,11 @@ let
 
   sha256 =
     {
-      x86_64-linux = "18fnrl3f2il4igh9l5c8xahqj3gcirv0xf1g9ww0al8jvkhzaayf";
-      x86_64-darwin = "1a02ax4manmc287gxi94jkkgqmbfb74akn4sgj0456sgpg1p8j04";
-      aarch64-linux = "169635ncv1fmh1yxkg37kgr52qzcl2rna3clcjbk02v1kgvsb5w7";
-      aarch64-darwin = "1zn740d0zav26mgq8kz4m90r0zhi42vmk60lhwbqwjbjjj0fwfvk";
-      armv7l-linux = "0x80qcgava2m85305h2zc48ql6gsrds6f7yarw24r1ly81y3489a";
+      x86_64-linux = "1wacrg97dkjhcg11nzhs1v7fcgbf3mvi2n6h840cqafq50qv3qyv";
+      x86_64-darwin = "0i7skffr3zm709iwvndfsckv00y9zkp19zb2byij1zmqp4nmwl2h";
+      aarch64-linux = "1rrpi0ixgr6brp7hik31f5kjhx423zfkbckbxcqh5h8nfz2av380";
+      aarch64-darwin = "05av2yd5dj7r3pyi6k4v4lh3vrngxnzmkh3y4f9x3rrbmbpfhrfy";
+      armv7l-linux = "0dkib4chdxd01g84bk44ida12axvbri976qi5nind5dmn47lp0p8";
     }
     .${system} or throwSystem;
 
@@ -41,7 +41,7 @@ callPackage ./generic.nix rec {
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.96.0.24347";
+  version = "1.96.0.24352";
   pname = "vscodium";
 
   executableName = "codium";
