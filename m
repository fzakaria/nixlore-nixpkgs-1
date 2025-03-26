From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] python313Packages.kicadcliwrapper: 1.1.0 -> 1.1.1
Date: Wed, 26 Mar 2025 01:31:32 +0000
Message-ID: <393261.patch.2bc70e568465@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/2bc70e5684652055c0812106cc492940aee39908
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kicadcliwrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kicadcliwrapper/default.nix b/pkgs/development/python-modules/kicadcliwrapper/default.nix
index b58282ed5ec1..c7f6d5b341e8 100644
--- a/pkgs/development/python-modules/kicadcliwrapper/default.nix
+++ b/pkgs/development/python-modules/kicadcliwrapper/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "kicadcliwrapper";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "kicadcliwrapper";
     tag = "v${version}";
-    hash = "sha256-D9uvNwNLi9zz/TW+uAOXve/JFjeol1IbZSeunFWCEZA=";
+    hash = "sha256-s1j0k6SvZiIHu8PKGTR+GaYUZIlFq5TKYuxoCsvsvUY=";
   };
 
   build-system = [
