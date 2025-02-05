From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flexit-bacnet: 2.2.1 -> 2.2.2
Date: Wed, 05 Feb 2025 05:03:36 +0000
Message-ID: <379492.patch.63a2254a2e6a@nixpkgs.nixlore.dev>
In-Reply-To: <379492@nixpkgs.nixlore.dev>
References: <379492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379492/commits/63a2254a2e6a49f05cf16a4a8f33d6a8ce894579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/piotrbulinski/flexit_bacnet/compare/refs/tags/2.2.1...2.2.2

Changelog: https://github.com/piotrbulinski/flexit_bacnet/releases/tag/2.2.2
---
 pkgs/development/python-modules/flexit-bacnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexit-bacnet/default.nix b/pkgs/development/python-modules/flexit-bacnet/default.nix
index 264bce517b8b..7bdba2f731ab 100644
--- a/pkgs/development/python-modules/flexit-bacnet/default.nix
+++ b/pkgs/development/python-modules/flexit-bacnet/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "flexit-bacnet";
-  version = "2.2.1";
+  version = "2.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piotrbulinski";
     repo = "flexit_bacnet";
     tag = version;
-    hash = "sha256-Cy/WHKtJoZWSFOs+9rBYSLqZTF/68WRM1HiYXDyb9KM=";
+    hash = "sha256-c5561ewnAybYcdqesWYEgfT7Y+TetOjxLZeMTJ1ToUk=";
   };
 
   build-system = [ setuptools ];
