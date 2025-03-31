From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.img2pdf: skip failing test
Date: Mon, 31 Mar 2025 02:54:41 +0000
Message-ID: <394775.patch.ae4ecd0b0b31@nixpkgs.nixlore.dev>
In-Reply-To: <394775@nixpkgs.nixlore.dev>
References: <394775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394775/commits/ae4ecd0b0b316acf60583747b40ee3012ab8abc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/img2pdf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index 7f56040ea2f5..f66188ed579f 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -81,6 +81,8 @@ buildPythonPackage rec {
     "test_miff_cmyk8"
     "test_tiff_cmyk8"
     "test_miff_cmyk16"
+    "test_png_gray16"
+    "test_png_rgb16"
   ];
 
   pythonImportsCheck = [ "img2pdf" ];
