From: "Rafael Alexander Muijsert" <rafael@muijsert.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{1,2}Packages.pysubs2: 1.7.3 -> 1.8.0
Date: Tue, 24 Dec 2024 15:06:58 +0000
Message-ID: <367935.patch.ac3cdad5391d@nixpkgs.nixlore.dev>
In-Reply-To: <367935@nixpkgs.nixlore.dev>
References: <367935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367935/commits/ac3cdad5391daa56a6030bede7b7cde8b791a145
X-GitHub-Login: RafaelMuijsert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysubs2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
index e03a87fffda0..03f7077afd42 100644
--- a/pkgs/development/python-modules/pysubs2/default.nix
+++ b/pkgs/development/python-modules/pysubs2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pysubs2";
-  version = "1.7.3";
+  version = "1.8.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "tkarabela";
     repo = pname;
     rev = version;
-    hash = "sha256-PrpN+w/gCi7S9OmD6kbbvL9VlZEfy1DbehFTwjxsibA=";
+    hash = "sha256-fKSb7MfBHGft8Tp6excjfkVXKnHRER11X0QxbR1zD4I=";
   };
 
   nativeBuildInputs = [ setuptools ];
