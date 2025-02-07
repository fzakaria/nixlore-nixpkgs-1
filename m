From: "Jean-Francois Labonte" <jefflabonte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 115.0.5322.119 -> 116.0.5366.71
Date: Fri, 07 Feb 2025 04:55:08 +0000
Message-ID: <379988.patch.ff4596d5ca8b@nixpkgs.nixlore.dev>
In-Reply-To: <379988@nixpkgs.nixlore.dev>
References: <379988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379988/commits/ff4596d5ca8b49646395435e1c6b7f5727477e55
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
index af8c014fd21f..6c9a046f3706 100644
--- a/pkgs/by-name/op/opera/package.nix
+++ b/pkgs/by-name/op/opera/package.nix
@@ -51,11 +51,11 @@ let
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
 
   nativeBuildInputs = [
