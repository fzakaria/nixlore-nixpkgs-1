From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.experiment-utilities: fix build
Date: Fri, 07 Feb 2025 16:38:46 +0000
Message-ID: <380133.patch.a55ff0c1edac@nixpkgs.nixlore.dev>
In-Reply-To: <380133@nixpkgs.nixlore.dev>
References: <380133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380133/commits/a55ff0c1edac7f7cfc2a352e3b8505cc157da42f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/experiment-utilities/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/experiment-utilities/default.nix b/pkgs/development/python-modules/experiment-utilities/default.nix
index 08c72cb88c3e..f2f40fccad27 100644
--- a/pkgs/development/python-modules/experiment-utilities/default.nix
+++ b/pkgs/development/python-modules/experiment-utilities/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   pythonRemoveDeps = [
     # Not available anymore in nixpkgs
-    "jupyter-contrib-nbextensions"
+    "jupyter_contrib_nbextensions"
   ];
 
   dependencies = [
