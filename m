From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pysqueezebox: 0.8.1 -> 0.9.2
Date: Sat, 21 Sep 2024 09:10:47 +0000
Message-ID: <343464.patch.67830228e3ed@nixpkgs.nixlore.dev>
In-Reply-To: <343464@nixpkgs.nixlore.dev>
References: <343464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343464/commits/67830228e3edad48eeb43174dd913908a5d03e15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rajlaud/pysqueezebox/compare/refs/tags/v0.8.1...v0.9.2
---
 pkgs/development/python-modules/pysqueezebox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index 9c485b2c0de5..7e518109291d 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pysqueezebox";
-  version = "0.8.1";
+  version = "0.9.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "rajlaud";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-d+8/YyA6tTBxZpiR9pu/5K1v0FOiSrR7RZ7MMBwOzdA=";
+    hash = "sha256-gHv1dSWU0erzesneodMhCR1LQYutpDVithZ5M1lgk3I=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
