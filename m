From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymupdf: remove teto from maintainers
Date: Sat, 03 May 2025 18:50:53 +0000
Message-ID: <403982.patch.57f21339369f@nixpkgs.nixlore.dev>
In-Reply-To: <403982@nixpkgs.nixlore.dev>
References: <403982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403982/commits/57f21339369fe9f6cc4413aabd7d32506e998749
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has become a popular package and several more active/better
maintainers have come up to fix it everytime. This lets them have control.
---
 pkgs/development/python-modules/pymupdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 027c4ebe55e4..8db2acf59a3c 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -146,7 +146,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/pymupdf/PyMuPDF";
     changelog = "https://github.com/pymupdf/PyMuPDF/releases/tag/${src.tag}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ teto ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
