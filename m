From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-llms-txt: 0.7.1 -> 0.8.0
Date: Sat, 12 Dec 2026 17:53:14 +0000
Message-ID: <601442.patch.a25120cf91a7@nixpkgs.nixlore.dev>
In-Reply-To: <601442@nixpkgs.nixlore.dev>
References: <601442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601442/commits/a25120cf91a72acabe69e57017b88fd9307fea0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-llms-txt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-llms-txt/default.nix b/pkgs/development/python-modules/sphinx-llms-txt/default.nix
index 11c9ed1270a6..00cd8a1f7048 100644
--- a/pkgs/development/python-modules/sphinx-llms-txt/default.nix
+++ b/pkgs/development/python-modules/sphinx-llms-txt/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-llms-txt";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdillard";
     repo = "sphinx-llms-txt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9uj5UYl6/TppGd3zuGUpxiY9U6/65ffWDPKaX7ut4zg=";
+    hash = "sha256-/DJYWj7JsilvA2AG2t/wPGdlZ5zlZ+7ej3SxQ1qtdfM=";
   };
 
   build-system = [
