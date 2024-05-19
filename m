From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gmic-qt: fix hash
Date: Sun, 19 May 2024 23:37:56 +0000
Message-ID: <313008.patch.c6a1320ed6e3@nixpkgs.nixlore.dev>
In-Reply-To: <313008@nixpkgs.nixlore.dev>
References: <313008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313008/commits/c6a1320ed6e3c483bf7ec668081645e0f7944a92
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index cae45005c57f..6883fdf4c618 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://gmic.eu/files/source/gmic_${finalAttrs.version}.tar.gz";
-    hash = "sha256-LZwAMLvQ+X6xkvnL+7LA/UmwDBGgapUtFHNJuV04F+Y=";
+    hash = "sha256-Vl/m9W2zJBnM9FJgCp7oIG8cj0eHQ2PXjh8aVRbEnDY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/gmic-qt";
