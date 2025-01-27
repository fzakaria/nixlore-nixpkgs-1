From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyedflib: 0.1.38 -> 0.1.39
Date: Mon, 27 Jan 2025 12:17:39 +0000
Message-ID: <377290.patch.da43c1e3f1ef@nixpkgs.nixlore.dev>
In-Reply-To: <377290@nixpkgs.nixlore.dev>
References: <377290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377290/commits/da43c1e3f1efe9bb9eec68ba8023e950944c4db1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyedflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyedflib/default.nix b/pkgs/development/python-modules/pyedflib/default.nix
index a83fe89795b0..00552dd9eceb 100644
--- a/pkgs/development/python-modules/pyedflib/default.nix
+++ b/pkgs/development/python-modules/pyedflib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyedflib";
-  version = "0.1.38";
+  version = "0.1.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "pyedflib";
     tag = "v${version}";
-    hash = "sha256-sj2O5ISAy12u4GdtucLaRfOeSA6o6FJpZWTyiLq5B3U=";
+    hash = "sha256-NHjeaNLbOxTPzTbQ9owFkessQY/QnxBSC8G93JahMGg=";
   };
 
   build-system = [
