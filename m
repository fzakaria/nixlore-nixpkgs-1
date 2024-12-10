From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-codspeed: 3.0.0 -> 3.1.0
Date: Tue, 10 Dec 2024 15:39:56 +0000
Message-ID: <363960.patch.00383674bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <363960@nixpkgs.nixlore.dev>
References: <363960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363960/commits/00383674bd2b84598436b91c9a35a469f51c77a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CodSpeedHQ/pytest-codspeed/compare/refs/tags/v3.0.0...v3.1.0

Changelog: https://github.com/CodSpeedHQ/pytest-codspeed/releases/tag/v3.1.0
---
 pkgs/development/python-modules/pytest-codspeed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
index edf811929e82..f28ddddbf831 100644
--- a/pkgs/development/python-modules/pytest-codspeed/default.nix
+++ b/pkgs/development/python-modules/pytest-codspeed/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-codspeed";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CodSpeedHQ";
     repo = "pytest-codspeed";
     rev = "refs/tags/v${version}";
-    hash = "sha256-06U7S0hRb0J4hO48DaKMQk8Uzl2rUi1thQ4lGorfqpU=";
+    hash = "sha256-A8H8gx+g2Fcf+aapahnAiVBt5vUzPc1SW4scOmSjI0g=";
   };
 
   build-system = [ hatchling ];
