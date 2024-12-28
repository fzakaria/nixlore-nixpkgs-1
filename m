From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyheos: 0.7.4 -> 0.8.0
Date: Sat, 28 Dec 2024 10:08:49 +0000
Message-ID: <368774.patch.ab7ad0177abc@nixpkgs.nixlore.dev>
In-Reply-To: <368774@nixpkgs.nixlore.dev>
References: <368774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368774/commits/ab7ad0177abc1fea9d8e866014e925510dca88d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrewsayre/pyheos/compare/refs/tags/0.7.4...0.8.0

Changelog: https://github.com/andrewsayre/pyheos/releases/tag/0.8.0
---
 pkgs/development/python-modules/pyheos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
index 15f1f30a1fa3..f939c110a0cf 100644
--- a/pkgs/development/python-modules/pyheos/default.nix
+++ b/pkgs/development/python-modules/pyheos/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyheos";
-  version = "0.7.4";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
     repo = "pyheos";
     rev = "refs/tags/${version}";
-    hash = "sha256-vz81FepXWcCdlY1v7ozp+/l+XpYb91mNmRiLKwjrC4A=";
+    hash = "sha256-YDBdQIxOW2UR5HpdgTzRQ9V/YFN5qap5euy+GTUpn7s=";
   };
 
   build-system = [ setuptools ];
