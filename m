From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] facetimehd-firmware: fix strictDeps build
Date: Fri, 03 Jan 2025 13:31:22 +0000
Message-ID: <370599.patch.e8929f52396d@nixpkgs.nixlore.dev>
In-Reply-To: <370599@nixpkgs.nixlore.dev>
References: <370599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370599/commits/e8929f52396d3797171be625edbf1315ffecc800
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/facetimehd-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/facetimehd-firmware/package.nix b/pkgs/by-name/fa/facetimehd-firmware/package.nix
index 9e0a9e04e69f..386195a35121 100644
--- a/pkgs/by-name/fa/facetimehd-firmware/package.nix
+++ b/pkgs/by-name/fa/facetimehd-firmware/package.nix
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation {
   dontUnpack = true;
   dontInstall = true;
 
-  buildInputs = [
+  nativeBuildInputs = [
     cpio
     xz
   ];
