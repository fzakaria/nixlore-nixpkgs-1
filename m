From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.icalevents: 0.1.28 -> 0.1.29
Date: Thu, 12 Sep 2024 01:50:10 +0000
Message-ID: <341281.patch.915112a684f9@nixpkgs.nixlore.dev>
In-Reply-To: <341281@nixpkgs.nixlore.dev>
References: <341281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341281/commits/915112a684f90c1a551f743e64805ab073638358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/icalevents/compare/refs/tags/v0.1.28...0.1.29

Changelog: https://github.com/jazzband/icalevents/releases/tag/v0.1.29
---
 pkgs/development/python-modules/icalevents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
index bf89ca6938db..8c0839590676 100644
--- a/pkgs/development/python-modules/icalevents/default.nix
+++ b/pkgs/development/python-modules/icalevents/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "icalevents";
-  version = "0.1.28";
+  version = "0.1.29";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "jazzband";
     repo = "icalevents";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JX4j2CsEY/bHrD7Rb9ru3C4T2e94mpC369nDN6Cv/I0=";
+    hash = "sha256-Bp+Wz88q65Gem8LyRz0A4xE5hIgOD+iZ7E1UlnfFiD4=";
   };
 
   build-system = [
