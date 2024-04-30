From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] robotframework-tidy: 4.11.0 -> 4.13.0
Date: Tue, 30 Apr 2024 08:19:34 +0000
Message-ID: <307946.patch.7317c5779e3f@nixpkgs.nixlore.dev>
In-Reply-To: <307946@nixpkgs.nixlore.dev>
References: <307946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307946/commits/7317c5779e3fdc2b7eac9e0e10530fbe46ffeaa1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MarketSquare/robotframework-tidy/compare/4.11.0...4.13.0

Changelog: https://github.com/MarketSquare/robotframework-tidy/blob/main/docs/releasenotes/4.13.0.rst
---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index 7acac862a50f..8296dcaa3313 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "robotframework-tidy";
-  version = "4.11.0";
+  version = "4.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarketSquare";
     repo = "robotframework-tidy";
     rev = version;
-    hash = "sha256-pWW7Ex184WgnPfqHg5qQjfE+9UPvCmE5pwkY8jrp9bI=";
+    hash = "sha256-MCx0J+uZ2LI0K1TrIwJbLVTUTJnLxTvYXUJNtIMsnQU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
