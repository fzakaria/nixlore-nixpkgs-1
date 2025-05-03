From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ebooklib: 0.18 -> 0.19
Date: Sat, 03 May 2025 20:43:40 +0000
Message-ID: <404001.patch.6549e6865207@nixpkgs.nixlore.dev>
In-Reply-To: <404001@nixpkgs.nixlore.dev>
References: <404001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404001/commits/6549e6865207e7175c6055f9b36bee3ea146e04f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ebooklib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
index 67e00275f3b9..a253169235be 100644
--- a/pkgs/development/python-modules/ebooklib/default.nix
+++ b/pkgs/development/python-modules/ebooklib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ebooklib";
-  version = "0.18";
+  version = "0.19";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aerkalov";
     repo = "ebooklib";
-    rev = "v${version}";
-    hash = "sha256-Ciks/eeRpkqkWnyLgyHC+x/dSOcj/ZT45KUElKqv1F8=";
+    tag = "v${version}";
+    hash = "sha256-al5iSw3sIIjIYRZPrYgbBQ7V324f6OTxmtrnoOHafSQ=";
   };
 
   propagatedBuildInputs = [
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python E-book library for handling books in EPUB2/EPUB3  format";
     homepage = "https://github.com/aerkalov/ebooklib";
-    changelog = "https://github.com/aerkalov/ebooklib/blob/${src.rev}/CHANGES.txt";
+    changelog = "https://github.com/aerkalov/ebooklib/blob/${src.tag}/CHANGES.txt";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ Scrumplex ];
   };
