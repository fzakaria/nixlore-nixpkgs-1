From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.plotly: remove doCheck = false
Date: Wed, 11 Sep 2024 03:42:04 +0000
Message-ID: <341141.patch.78f07e58ce9e@nixpkgs.nixlore.dev>
In-Reply-To: <341141@nixpkgs.nixlore.dev>
References: <341141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341141/commits/78f07e58ce9e5d87c1ae6dd894108827bcdffd11
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotly/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 5b65c4f4839b..deb454e0e59a 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -39,9 +39,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "plotly" ];
 
-  # No tests in archive
-  doCheck = false;
-
   meta = with lib; {
     description = "Python plotting library for collaborative, interactive, publication-quality graphs";
     downloadPage = "https://github.com/plotly/plotly.py";
