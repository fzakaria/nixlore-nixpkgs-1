From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.weasyprint: fix broken tests due to last update
Date: Sun, 02 Feb 2025 21:56:34 +0000
Message-ID: <378945.patch.70955d8038af@nixpkgs.nixlore.dev>
In-Reply-To: <378945@nixpkgs.nixlore.dev>
References: <378945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378945/commits/70955d8038afe5a1760b9e75ab83cc9b3ba8976b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weasyprint/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 871ccc7c48de..e50d4f3d921a 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -78,6 +78,18 @@ buildPythonPackage rec {
     "test_tabulation_character"
     "test_linear_gradients_5"
     "test_linear_gradients_12"
+    # rounding issues in sandbox
+    "test_images_transparent_text"
+    "test_visibility_1"
+    "test_visibility_3"
+    "test_visibility_4"
+    "test_empty_inline_auto_margins"
+    "test_vertical_align_4"
+    "test_margin_boxes_element"
+    "test_running_elements"
+    "test_layout_table_auto_44"
+    "test_layout_table_auto_45"
+    "test_woff_simple"
   ];
 
   FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
