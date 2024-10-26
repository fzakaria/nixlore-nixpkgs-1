From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] avalanchego: nixfmt
Date: Sat, 26 Oct 2024 13:35:22 +0000
Message-ID: <351441.patch.36e71377e0ac@nixpkgs.nixlore.dev>
In-Reply-To: <351441@nixpkgs.nixlore.dev>
References: <351441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351441/commits/36e71377e0ac835277df2ff3ca76a81182dc5773
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 97bf552604d4..8b37a1f1b6b9 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -1,8 +1,9 @@
-{ IOKit
-, buildGoModule
-, fetchFromGitHub
-, lib
-, stdenv
+{
+  IOKit,
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  stdenv,
 }:
 
 buildGoModule rec {
@@ -39,7 +40,10 @@ buildGoModule rec {
     homepage = "https://github.com/ava-labs/avalanchego";
     changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ urandom qjoly ];
+    maintainers = with maintainers; [
+      urandom
+      qjoly
+    ];
     mainProgram = "avalanchego";
   };
 }
