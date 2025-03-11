From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python313Packages.python-roborock: 2.12.1 -> 2.12.2
Date: Tue, 11 Mar 2025 17:24:18 +0000
Message-ID: <389025.patch.227ac514cc0f@nixpkgs.nixlore.dev>
In-Reply-To: <389025@nixpkgs.nixlore.dev>
References: <389025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389025/commits/227ac514cc0f8a9a6f6c5f998c669a072492bdd8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v2.12.1...v2.12.2

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v2.12.2/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 4761fc15c20f..92aa4936b982 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -22,16 +22,16 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "2.12.1";
+  version = "2.12.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "humbertogontijo";
     repo = "python-roborock";
     tag = "v${version}";
-    hash = "sha256-oUsnjvrPq4VcYwafZqzZkA2I9Hs75j03nOcIIO7abpk=";
+    hash = "sha256-QAv4R4Nnn+BcPp0ktf7riKt+ZvaZTF5KI9sjjtDH3SY=";
   };
 
   postPatch = ''
