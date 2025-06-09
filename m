From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandoc-latex-environment: 1.2.0.0 -> 1.2.1.0
Date: Mon, 09 Jun 2025 12:25:30 +0000
Message-ID: <415294.patch.162d97199f51@nixpkgs.nixlore.dev>
In-Reply-To: <415294@nixpkgs.nixlore.dev>
References: <415294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415294/commits/162d97199f5155258fe87dadb6b2326534a5dcec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandoc-latex-environment/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandoc-latex-environment/default.nix b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
index 6ccf7dd09ce6..a34e86148dbf 100644
--- a/pkgs/development/python-modules/pandoc-latex-environment/default.nix
+++ b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pandoc-latex-environment";
-  version = "1.2.0.0";
+  version = "1.2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chdemko";
     repo = "pandoc-latex-environment";
     tag = version;
-    hash = "sha256-DdDCwysTCiDg1rXO3pvI5m6lIcdAXhsnwEEgvG/ErBM=";
+    hash = "sha256-uyOqw8YnTljgXkwZOXTXAsnobVSV65EVicohREBNMCY=";
   };
 
   build-system = [
