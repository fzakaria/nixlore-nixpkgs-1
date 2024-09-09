From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nncp: 8.10.0 -> 8.11.0
Date: Mon, 09 Sep 2024 11:38:21 +0000
Message-ID: <340751.patch.852d7a77a5ce@nixpkgs.nixlore.dev>
In-Reply-To: <340751@nixpkgs.nixlore.dev>
References: <340751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340751/commits/852d7a77a5ce8b07a4e95da0444c2ed82782c534
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- http://www.nncpgo.org/Release-8_005f11_005f0.html
- go ≥ 1.22
---
 pkgs/by-name/nn/nncp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nn/nncp/package.nix b/pkgs/by-name/nn/nncp/package.nix
index 23a85760940b..16f107e6b55c 100644
--- a/pkgs/by-name/nn/nncp/package.nix
+++ b/pkgs/by-name/nn/nncp/package.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , lib
 , genericUpdater
-, go_1_21
+, go
 , perl
 , stdenv
 , writeShellScript
@@ -11,16 +11,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nncp";
-  version = "8.10.0";
+  version = "8.11.0";
   outputs = [ "out" "doc" "info" ];
 
   src = fetchurl {
     url = "http://www.nncpgo.org/download/nncp-${finalAttrs.version}.tar.xz";
-    sha256 = "154e13ba15c0ea93f54525793b0699e496b2db7281e1555f08d785a528f3f7fc";
+    sha256 = "7EEUvNkYSqh4HzjbqjqgQlXfu6nDU2v3WWnma8M0r/I=";
   };
 
   nativeBuildInputs = [
-    go_1_21
+    go
   ];
 
   # Build parameters
