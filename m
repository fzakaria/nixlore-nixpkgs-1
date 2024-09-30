From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mktestdocs: 0.2.1 -> 0.2.3
Date: Mon, 30 Sep 2024 16:03:46 +0000
Message-ID: <345538.patch.f51c991c4e4f@nixpkgs.nixlore.dev>
In-Reply-To: <345538@nixpkgs.nixlore.dev>
References: <345538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345538/commits/f51c991c4e4fff5b4e235fe275daee02dc809b11
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/koaning/mktestdocs/compare/refs/tags/0.2.1...0.2.3

Changelog: https://github.com/koaning/mktestdocs/releases/tag/0.2.3
---
 pkgs/development/python-modules/mktestdocs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mktestdocs/default.nix b/pkgs/development/python-modules/mktestdocs/default.nix
index 94ecadee5fcb..f1a1b654bf12 100644
--- a/pkgs/development/python-modules/mktestdocs/default.nix
+++ b/pkgs/development/python-modules/mktestdocs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "mktestdocs";
-  version = "0.2.1";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koaning";
     repo = "mktestdocs";
     rev = "refs/tags/${version}";
-    hash = "sha256-snlt6SDiDYr04b2b2NgBC/1IBffpei034vFx3fnYUOc=";
+    hash = "sha256-egLlgq0lQOk0cPBly01zQ0rkl7D7Rf/bZ4en5oG+wlE=";
   };
 
   build-system = [ setuptools ];
