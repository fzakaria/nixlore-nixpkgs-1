From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] robotframework-tidy: 4.15.0 -> 4.16.0
Date: Sun, 19 Jan 2025 11:05:56 +0000
Message-ID: <375022.patch.53c86af2d3d9@nixpkgs.nixlore.dev>
In-Reply-To: <375022@nixpkgs.nixlore.dev>
References: <375022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375022/commits/53c86af2d3d968518de2841dec789d3cf4ad7cbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MarketSquare/robotframework-tidy/compare/refs/tags/4.15.0...4.16.0

Changelog: https://github.com/MarketSquare/robotframework-tidy/blob/main/docs/releasenotes/4.16.0.rst
---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index 405c41fcb087..c129758de6af 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "robotframework-tidy";
-  version = "4.15.0";
+  version = "4.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarketSquare";
     repo = "robotframework-tidy";
     tag = version;
-    hash = "sha256-PNf0K1+kjijvJ53UCKkC2LyjBJOroDPdtYjcXbRU1VI=";
+    hash = "sha256-QTDbxq78p5O5jORyHThUcNx0/VWm0ZRBS8S//Ya9Oig=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
