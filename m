From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.docling: 2.17.0 -> 2.20.0
Date: Wed, 05 Feb 2025 12:45:10 +0000
Message-ID: <379596.patch.2e27e8ded0bf@nixpkgs.nixlore.dev>
In-Reply-To: <379596@nixpkgs.nixlore.dev>
References: <379596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379596/commits/2e27e8ded0bfe40285f58b02742b14cf5e0e6b8c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index fee19768aedf..7dc476f7edf1 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.17.0";
+  version = "2.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-OtUFQRNqyTGT1Z41tHziwM5hqbk+tg/97bxhtPVtmN0=";
+    hash = "sha256-6p6/UwbI4ZB6ro1O5ELg8fENEnpH4ycpCyOk7QPX7cY=";
   };
 
   build-system = [
