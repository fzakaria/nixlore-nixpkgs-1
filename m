From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flexit-bacnet: 2.2.2 -> 2.2.3
Date: Sat, 08 Feb 2025 00:03:58 +0000
Message-ID: <380237.patch.e844559f5720@nixpkgs.nixlore.dev>
In-Reply-To: <380237@nixpkgs.nixlore.dev>
References: <380237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380237/commits/e844559f572034ac95892284cc0a481fb49a83b2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/piotrbulinski/flexit_bacnet/compare/refs/tags/2.2.2...2.2.3

Changelog: https://github.com/piotrbulinski/flexit_bacnet/releases/tag/2.2.3
---
 pkgs/development/python-modules/flexit-bacnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexit-bacnet/default.nix b/pkgs/development/python-modules/flexit-bacnet/default.nix
index 7bdba2f731ab..67dfe86ff378 100644
--- a/pkgs/development/python-modules/flexit-bacnet/default.nix
+++ b/pkgs/development/python-modules/flexit-bacnet/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "flexit-bacnet";
-  version = "2.2.2";
+  version = "2.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piotrbulinski";
     repo = "flexit_bacnet";
     tag = version;
-    hash = "sha256-c5561ewnAybYcdqesWYEgfT7Y+TetOjxLZeMTJ1ToUk=";
+    hash = "sha256-MudBn+ki/jqeFK1iz/vAXaXkkddLThO+1T4BXFJ90lk=";
   };
 
   build-system = [ setuptools ];
