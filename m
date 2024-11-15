From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pydanfossair: 0.2.0 -> 0.3.0
Date: Fri, 15 Nov 2024 10:02:18 +0000
Message-ID: <356124.patch.46bb97de2bc6@nixpkgs.nixlore.dev>
In-Reply-To: <356124@nixpkgs.nixlore.dev>
References: <356124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356124/commits/46bb97de2bc6102a0e449ae1d3a3c9fff59285dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JonasPed/pydanfoss-air/compare/v0.2.0...v0.3.0
---
 pkgs/development/python-modules/pydanfossair/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydanfossair/default.nix b/pkgs/development/python-modules/pydanfossair/default.nix
index dd8a8d9c71af..6afcbeac8ed4 100644
--- a/pkgs/development/python-modules/pydanfossair/default.nix
+++ b/pkgs/development/python-modules/pydanfossair/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "pydanfossair";
-  version = "0.2.0";
+  version = "0.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "JonasPed";
     repo = "pydanfoss-air";
     rev = "v${version}";
-    hash = "sha256-WTRiEQbd3wwNAz1gk0rS3khy6lg61rcGZQTMlBc0uO8=";
+    hash = "sha256-ZTairxQbvijNiSomDoeZtmL/Hn3ce1Z5TEOf+0C8cYg=";
   };
 
   # Project has no tests
