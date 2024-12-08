From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.60.2 -> 2.61.3
Date: Sun, 08 Dec 2024 02:04:25 +0000
Message-ID: <363018.patch.862915bf441b@nixpkgs.nixlore.dev>
In-Reply-To: <363018@nixpkgs.nixlore.dev>
References: <363018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363018/commits/862915bf441bcd237bc281fdb26961fe9e88e162
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index bf9785d49468..a6d29e75c722 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 let
-  version = "2.60.2";
+  version = "2.61.3";
 in
 appimageTools.wrapType2 {
   inherit version;
@@ -13,7 +13,7 @@ appimageTools.wrapType2 {
   src = fetchurl {
     name = "pyfa-appimage-${version}";
     url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
-    hash = "sha256-6doetQ6E1Occ/SqewfxRqPEX1MnUuFomm+8VmetIz4Y=";
+    hash = "sha256-RDynnxfRWcHnONlclNOqRincJFlZ+kNpYquSKZB1epg=";
   };
 
   meta = {
