From: "Niklas Gude" <niklas.gude@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero_7: beta 65 -> beta 76
Date: Tue, 23 Apr 2024 18:55:27 +0000
Message-ID: <306353.patch.0f2238f3ebaa@nixpkgs.nixlore.dev>
In-Reply-To: <306353@nixpkgs.nixlore.dev>
References: <306353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306353/commits/0f2238f3ebaacdc84d1e4b0bb9a1c0c592849f53
X-GitHub-Login: OddNikk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zotero/zotero_7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zotero/zotero_7.nix b/pkgs/applications/office/zotero/zotero_7.nix
index 4d4ea36c5acf..2df046d274a5 100644
--- a/pkgs/applications/office/zotero/zotero_7.nix
+++ b/pkgs/applications/office/zotero/zotero_7.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation rec {
   version = "7.0.0-beta";
 
   src = fetchurl {
-    url = "https://download.zotero.org/client/beta/${version}.65%2Bb047f3d90/Zotero-${version}.65%2Bb047f3d90_linux-x86_64.tar.bz2";
-    hash = "sha256-e7T/hvb8bFb4hkouihBkgqUu4ugYoUMHNVKxh0r/WUM=";
+    url = "https://download.zotero.org/client/beta/${version}.76%2B91054acfe/Zotero-${version}.76%2B91054acfe_linux-x86_64.tar.bz2";
+    hash = "sha256-z4jKT4bGDR3rWCcexxyWxb6ruJIFvzoKmltrgfFMHTg=";
   };
 
   nativeBuildInputs = [
