From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tcolorpy: 0.1.6 -> 0.1.7
Date: Sun, 05 Jan 2025 22:33:21 +0000
Message-ID: <371280.patch.94ee96f0edc4@nixpkgs.nixlore.dev>
In-Reply-To: <371280@nixpkgs.nixlore.dev>
References: <371280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371280/commits/94ee96f0edc4f26b2c172443ab68afd901d15e5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcolorpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tcolorpy/default.nix b/pkgs/development/python-modules/tcolorpy/default.nix
index bfbf2305841c..9c98865b38aa 100644
--- a/pkgs/development/python-modules/tcolorpy/default.nix
+++ b/pkgs/development/python-modules/tcolorpy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tcolorpy";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-esucU+So1YKzkuMt6ICCrQ5SzQVv24lh12SE1Jl5Y/w=";
+    hash = "sha256-0AXpwRQgBisO4360J+Xd4+EWzDtDJ64UpSUmDnSYjKE=";
   };
 
   build-system = [
