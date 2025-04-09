From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyheos: 1.0.4 -> 1.0.5
Date: Wed, 09 Apr 2025 23:42:31 +0000
Message-ID: <397525.patch.43f7661a7ca7@nixpkgs.nixlore.dev>
In-Reply-To: <397525@nixpkgs.nixlore.dev>
References: <397525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397525/commits/43f7661a7ca785436f3968f3c7eabd21382ea457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrewsayre/pyheos/compare/refs/tags/1.0.4...1.0.5

Changelog: https://github.com/andrewsayre/pyheos/releases/tag/1.0.5
---
 pkgs/development/python-modules/pyheos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
index b1511a9ced1c..269a963f6f3b 100644
--- a/pkgs/development/python-modules/pyheos/default.nix
+++ b/pkgs/development/python-modules/pyheos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyheos";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
     repo = "pyheos";
     tag = version;
-    hash = "sha256-sVh0mxhC0v1xtov4UNPMXGgYgMMTLZJaai11AOCMdiU=";
+    hash = "sha256-waOeUAvQtx8klFVGnMHi6/OI2s6fxgVjB8aBlaKtklQ=";
   };
 
   build-system = [ setuptools ];
