From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sectxt: drop pythonRelaxDeps
Date: Fri, 23 May 2025 13:58:13 +0000
Message-ID: <410174.patch.39800e5b8283@nixpkgs.nixlore.dev>
In-Reply-To: <410174@nixpkgs.nixlore.dev>
References: <410174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410174/commits/39800e5b828329e709abc4f75578484913942b3c
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were properly marked as or later upstream in the latest
release.

Follow up to 0d060710c14275704ab48c6ed1ab68236a47184f.
---
 pkgs/development/python-modules/sectxt/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
index 32c41fd0d026..0af04c0eadbd 100644
--- a/pkgs/development/python-modules/sectxt/default.nix
+++ b/pkgs/development/python-modules/sectxt/default.nix
@@ -37,13 +37,6 @@ buildPythonPackage rec {
     validators
   ];
 
-  pythonRelaxDeps = [
-    "requests"
-    "langcodes"
-    "pgpy-dtc"
-    "validators"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
