From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchlinesl: remove nix-update-script
Date: Fri, 23 Aug 2024 18:56:36 +0000
Message-ID: <336838.patch.6abcae971c19@nixpkgs.nixlore.dev>
In-Reply-To: <336838@nixpkgs.nixlore.dev>
References: <336838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336838/commits/6abcae971c19a8edd7f8ed49c2339a1b3ebbf341
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytouchlinesl/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchlinesl/default.nix b/pkgs/development/python-modules/pytouchlinesl/default.nix
index 5e77a4dd17e3..a6cfc6599d08 100644
--- a/pkgs/development/python-modules/pytouchlinesl/default.nix
+++ b/pkgs/development/python-modules/pytouchlinesl/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  nix-update-script,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
@@ -39,8 +38,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytouchlinesl" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "A Python API client for Roth's TouchlineSL API";
     homepage = "https://github.com/jnsgruk/pytouchlinesl";
