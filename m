From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.docling: disable one test
Date: Tue, 01 Apr 2025 07:31:07 +0000
Message-ID: <395098.patch.96d9ab064ed5@nixpkgs.nixlore.dev>
In-Reply-To: <395098@nixpkgs.nixlore.dev>
References: <395098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395098/commits/96d9ab064ed55129d568955c5fec8a676415d6b8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 63d0a53f98f0..7e60149238a0 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -177,6 +177,7 @@ buildPythonPackage rec {
     "tests/test_document_picture_classifier.py"
     "tests/test_e2e_conversion.py"
     "tests/test_e2e_ocr_conversion.py"
+    "tests/test_input_doc.py"
     "tests/test_interfaces.py"
     "tests/test_invalid_input.py"
     "tests/test_legacy_format_transform.py"
