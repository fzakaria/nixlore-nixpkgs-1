From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.txtai: 8.0.0 -> 8.1.0
Date: Tue, 10 Dec 2024 17:40:37 +0000
Message-ID: <363991.patch.4d9149f215da@nixpkgs.nixlore.dev>
In-Reply-To: <363991@nixpkgs.nixlore.dev>
References: <363991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363991/commits/4d9149f215da8b102a8a5e142731c92a4121b6a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 2e64c77f1fcb..67b0d6544539 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -87,7 +87,7 @@
   pytestCheckHook,
 }:
 let
-  version = "8.0.0";
+  version = "8.1.0";
   ann = [
     annoy
     hnswlib
@@ -226,8 +226,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "neuml";
     repo = "txtai";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-qhbtKZo0C4OcXdKBGBJhfBMmY0DzbEx6n7d4y4MenN0=";
+    tag = "v${version}";
+    hash = "sha256-12EeYzZEHUS5HVxpKlTnV6mwnnOw1pQVG0f0ID/Ugik=";
   };
 
   build-system = [ setuptools ];
