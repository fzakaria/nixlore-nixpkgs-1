From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiosonic: 0.21.0 -> 0.22.0
Date: Thu, 21 Nov 2024 10:17:09 +0000
Message-ID: <357854.patch.0f51db0c72a4@nixpkgs.nixlore.dev>
In-Reply-To: <357854@nixpkgs.nixlore.dev>
References: <357854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357854/commits/0f51db0c72a4aad1bc2a71e17614d2af55eead61
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sonic182/aiosonic/compare/refs/tags/0.21.0...0.22.0

Changelog: https://github.com/sonic182/aiosonic/blob/0.22.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiosonic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
index b5f4e5406b8b..ec52ae7cbea4 100644
--- a/pkgs/development/python-modules/aiosonic/default.nix
+++ b/pkgs/development/python-modules/aiosonic/default.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage rec {
   pname = "aiosonic";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     owner = "sonic182";
     repo = "aiosonic";
     rev = "refs/tags/${version}";
-    hash = "sha256-YvqRuxl+Dgnsla/iotvWREdh93jwnXaq+F9py9MGP0o=";
+    hash = "sha256-wBYGiSTSRhi11uqTyGgF1YpnBVoDraCr2GKC8VkQEWc=";
   };
 
   postPatch = ''
