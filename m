From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.materialyoucolor: 2.0.9 -> 2.0.10
Date: Thu, 16 Jan 2025 23:13:34 +0000
Message-ID: <374399.patch.507672592a4b@nixpkgs.nixlore.dev>
In-Reply-To: <374399@nixpkgs.nixlore.dev>
References: <374399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374399/commits/507672592a4b8c6793a1aa8671818cb025cb903c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/materialyoucolor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/materialyoucolor/default.nix b/pkgs/development/python-modules/materialyoucolor/default.nix
index 3cb67e4aefd9..0e2fea505303 100644
--- a/pkgs/development/python-modules/materialyoucolor/default.nix
+++ b/pkgs/development/python-modules/materialyoucolor/default.nix
@@ -19,13 +19,13 @@ let
 in
 buildPythonPackage rec {
   pname = "materialyoucolor";
-  version = "2.0.9";
+  version = "2.0.10";
   pyproject = true;
 
   # PyPI sources contain additional vendored sources
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-J35//h3tWn20f5ej6OXaw4NKnxung9q7m0E4Zf9PUw4=";
+    hash = "sha256-MbTUB7mk/UtUswVZsNAxP21tofnRm3VUbtZdpSZx6nY=";
   };
 
   build-system = [
