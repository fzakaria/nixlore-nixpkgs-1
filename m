From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyedflib: 0.1.39 -> 0.1.40
Date: Sat, 08 Mar 2025 01:58:37 +0000
Message-ID: <388110.patch.3aa2d318101f@nixpkgs.nixlore.dev>
In-Reply-To: <388110@nixpkgs.nixlore.dev>
References: <388110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388110/commits/3aa2d318101f4991f2c4f194bfdddb756ae09970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyedflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyedflib/default.nix b/pkgs/development/python-modules/pyedflib/default.nix
index 00552dd9eceb..16609ced5ebe 100644
--- a/pkgs/development/python-modules/pyedflib/default.nix
+++ b/pkgs/development/python-modules/pyedflib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyedflib";
-  version = "0.1.39";
+  version = "0.1.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "pyedflib";
     tag = "v${version}";
-    hash = "sha256-NHjeaNLbOxTPzTbQ9owFkessQY/QnxBSC8G93JahMGg=";
+    hash = "sha256-FWEd1Y883LPsPdzbjR6+emsYBMBrM33/jR8p1aIWmV4=";
   };
 
   build-system = [
