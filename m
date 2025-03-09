From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.matplotlib-venn: 1.1.1 -> 1.1.2
Date: Sun, 09 Mar 2025 02:18:10 +0000
Message-ID: <388348.patch.2f0384c7f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <388348@nixpkgs.nixlore.dev>
References: <388348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388348/commits/2f0384c7f7b8c4451b9b2e746f9f42d1b73223bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib-venn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib-venn/default.nix b/pkgs/development/python-modules/matplotlib-venn/default.nix
index f4fbb44863f5..6f00a69f3196 100644
--- a/pkgs/development/python-modules/matplotlib-venn/default.nix
+++ b/pkgs/development/python-modules/matplotlib-venn/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "matplotlib-venn";
-  version = "1.1.1";
+  version = "1.1.2";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2IW8AV9QkaS4qBOP8gp+0WbDO1w228BIn5Wly8dqKuU=";
+    hash = "sha256-bysHoD6btaYt4vMvllIWc54XUXb51lTdGeevLCLsNuM=";
   };
 
   build-system = [ setuptools ];
