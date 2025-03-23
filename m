From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.textual-autocomplete: 4.0.0a0 -> 4.0.3
Date: Sun, 23 Mar 2025 21:06:24 +0000
Message-ID: <392513.patch.a6b667b4213c@nixpkgs.nixlore.dev>
In-Reply-To: <392513@nixpkgs.nixlore.dev>
References: <392513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392513/commits/a6b667b4213c083516cc5cb195dcd65e6af73818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-autocomplete/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
index 193154863332..e14d59d6f040 100644
--- a/pkgs/development/python-modules/textual-autocomplete/default.nix
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -9,13 +9,13 @@
 }:
 buildPythonPackage rec {
   pname = "textual-autocomplete";
-  version = "4.0.0a0";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "textual_autocomplete";
     inherit version;
-    hash = "sha256-wsjmgODvFgfbyqxW3jsH88JC8z0TZQOChLgics7wAHY=";
+    hash = "sha256-P8s1P+u/xRBj+ExnOyaw9Cf/e9RX6y+wBuNYRiE/3So=";
   };
 
   build-system = [
