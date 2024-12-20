From: "Luiz Irber" <contact+github@luizirber.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sourmash: 4.8.11 -> 4.8.12
Date: Fri, 20 Dec 2024 16:40:59 +0000
Message-ID: <366866.patch.6f9ae1bb3df2@nixpkgs.nixlore.dev>
In-Reply-To: <366866@nixpkgs.nixlore.dev>
References: <366866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366866/commits/6f9ae1bb3df24021e5240c9f06138bd6b0116fdf
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sourmash-bio/sourmash/compare/v4.8.11...v4.8.12

Changelog: https://github.com/sourmash-bio/sourmash/releases/tag/v4.8.12
---
 pkgs/development/python-modules/sourmash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
index 8e29c2845d12..12174d9862a2 100644
--- a/pkgs/development/python-modules/sourmash/default.nix
+++ b/pkgs/development/python-modules/sourmash/default.nix
@@ -26,7 +26,7 @@ let
 in
 buildPythonPackage rec {
   pname = "sourmash";
-  version = "4.8.11";
+  version = "4.8.12";
   pyproject = true;
   disabled = pythonOlder "3.9";
 
@@ -34,13 +34,13 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GganbfRkuSaFd5qqpu0CpXe91zpKsyly6BNFgQNNNL8=";
+    hash = "sha256-M/0Z+yVwoDxN1wSM0yqurUl2AKAIDNZV5nvRy8bwBSQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-im/TPxnT8c2QbWlzCY60wVwJFRIhSnVW7E4kv6bm0p4=";
+    hash = "sha256-5MCAnWtbs6+UkJLcxyfwwxnSA4wcbDWewgNqKqu42n0=";
   };
 
   nativeBuildInputs = with rustPlatform; [
