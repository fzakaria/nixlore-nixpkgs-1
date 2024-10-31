From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.60.1 -> 2.60.2
Date: Thu, 31 Oct 2024 05:21:05 +0000
Message-ID: <352537.patch.c783f44b5c2a@nixpkgs.nixlore.dev>
In-Reply-To: <352537@nixpkgs.nixlore.dev>
References: <352537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352537/commits/c783f44b5c2a1bcdd721850c6e1b0f1482305f62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index f056ee9e99a0..bf9785d49468 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 let
-  version = "2.60.1";
+  version = "2.60.2";
 in
 appimageTools.wrapType2 {
   inherit version;
@@ -13,7 +13,7 @@ appimageTools.wrapType2 {
   src = fetchurl {
     name = "pyfa-appimage-${version}";
     url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
-    hash = "sha256-+nyIG6pweIgC6ZiWJaO4E2Fp0/zP+DhQrUWzHnIBQXk=";
+    hash = "sha256-6doetQ6E1Occ/SqewfxRqPEX1MnUuFomm+8VmetIz4Y=";
   };
 
   meta = {
