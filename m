From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pywinctl: 0.4 -> 0.4.01
Date: Thu, 06 Mar 2025 20:37:14 +0000
Message-ID: <387719.patch.984fdf059d7a@nixpkgs.nixlore.dev>
In-Reply-To: <387719@nixpkgs.nixlore.dev>
References: <387719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387719/commits/984fdf059d7a08d8def03785748e88847e4336e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywinctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywinctl/default.nix b/pkgs/development/python-modules/pywinctl/default.nix
index e5e1726e5522..fa3bc56b0f59 100644
--- a/pkgs/development/python-modules/pywinctl/default.nix
+++ b/pkgs/development/python-modules/pywinctl/default.nix
@@ -11,15 +11,15 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.4";
+  version = "0.4.01";
   pname = "pywinctl";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kalmat";
     repo = "pywinctl";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-n7P12+8e1pPnJQrsYnRiYlzsKJTIYPH+iF1FuRx8A7M=";
+    tag = "v${version}";
+    hash = "sha256-l9wUnEjOpKrjulruUX+AqQIjduDfX+iMmSv/V32jpdc=";
   };
 
   build-system = [ setuptools ];
