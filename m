From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioshutil: 1.4 -> 1.5
Date: Sun, 21 Jul 2024 21:32:35 +0000
Message-ID: <328993.patch.d68a1fe7614f@nixpkgs.nixlore.dev>
In-Reply-To: <328993@nixpkgs.nixlore.dev>
References: <328993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328993/commits/d68a1fe7614f50dfe97d53f7503d3b07d996d56f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kumaraditya303/aioshutil/compare/refs/tags/v1.4...v1.5
---
 pkgs/development/python-modules/aioshutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshutil/default.nix b/pkgs/development/python-modules/aioshutil/default.nix
index 1aeccdce9fe9..aae881ce671d 100644
--- a/pkgs/development/python-modules/aioshutil/default.nix
+++ b/pkgs/development/python-modules/aioshutil/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aioshutil";
-  version = "1.4";
+  version = "1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "kumaraditya303";
     repo = "aioshutil";
     rev = "refs/tags/v${version}";
-    hash = "sha256-OGxD7GusRcHpz7FdUpa/dJ6/jIAVexbTvXfouVw0C+I=";
+    hash = "sha256-hSUNx43sIUPs4YfQ+H39FXTpj3oCMUqRzDdHX2OdRdE=";
   };
 
   postPatch = ''
