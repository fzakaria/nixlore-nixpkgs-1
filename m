From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] opera: 115.0.5322.119 -> 116.0.5366.71
Date: Sun, 27 Apr 2025 12:57:32 +0000
Message-ID: <402277.patch.5554136642df@nixpkgs.nixlore.dev>
In-Reply-To: <402277@nixpkgs.nixlore.dev>
References: <402277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402277/commits/5554136642dfa9b559e3fa9011be5b9ff77cea41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b803dffb9220820b1aa431c76143d943468d268)
---
 pkgs/by-name/op/opera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
index bb024718503f..7e4a55167759 100644
--- a/pkgs/by-name/op/opera/package.nix
+++ b/pkgs/by-name/op/opera/package.nix
@@ -52,11 +52,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "115.0.5322.119";
+  version = "116.0.5366.71";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-VUy3InKC3jn4FXZfptWqboFuislvFenVm8DeI0mn35Y=";
+    hash = "sha256-EgHr8YWAACXiT/S+zThAbTGoFVbOXVXcJ/MK//TWzL4=";
   };
 
   unpackPhase = "dpkg-deb -x $src .";
