From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-osc: 1.9.0 -> 1.9.3
Date: Wed, 25 Dec 2024 16:07:42 +0000
Message-ID: <368151.patch.7e119192304c@nixpkgs.nixlore.dev>
In-Reply-To: <368151@nixpkgs.nixlore.dev>
References: <368151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368151/commits/7e119192304c528e8a283701eae8cd6b029abbf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-osc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-osc/default.nix b/pkgs/development/python-modules/python-osc/default.nix
index bb388ab450db..d96fa71747b2 100644
--- a/pkgs/development/python-modules/python-osc/default.nix
+++ b/pkgs/development/python-modules/python-osc/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "python-osc";
-  version = "1.9.0";
+  version = "1.9.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_osc";
     inherit version;
-    hash = "sha256-q1D2axoZ79W/9yLyarZFDfGc3YS6ho8IyaM+fHhRRFY=";
+    hash = "sha256-vQ+kDe9DzlCYlHCf6w4Y8CGSrKGSxebI/iumnljyF5Q=";
   };
 
   build-system = [ setuptools ];
