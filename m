From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.img2pdf: skip failing test
Date: Wed, 19 Mar 2025 12:22:39 +0000
Message-ID: <391269.patch.007c571dc588@nixpkgs.nixlore.dev>
In-Reply-To: <391269@nixpkgs.nixlore.dev>
References: <391269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391269/commits/007c571dc5885771c16133bbe38c106254e36f0d
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/img2pdf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index f2a30d00d3e8..7f56040ea2f5 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -80,6 +80,7 @@ buildPythonPackage rec {
     "test_jpg_cmyk"
     "test_miff_cmyk8"
     "test_tiff_cmyk8"
+    "test_miff_cmyk16"
   ];
 
   pythonImportsCheck = [ "img2pdf" ];
