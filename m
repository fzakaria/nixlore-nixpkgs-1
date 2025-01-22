From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.snitun: 0.39.1 -> 0.40.0
Date: Wed, 22 Jan 2025 11:44:22 +0000
Message-ID: <375797.patch.305c32e08ed9@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/305c32e08ed9062c4fefc1dedc045221ff74273c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NabuCasa/snitun/releases/tag/0.40.0
---
 pkgs/development/python-modules/snitun/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 8909ef30fd4b..d451e38ee8bd 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "snitun";
-  version = "0.39.1";
+  version = "0.40.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "NabuCasa";
     repo = "snitun";
     tag = version;
-    hash = "sha256-jewDQqvLUh/066BSEADXkCvjLFRnodKtUPKfvi0KUpI=";
+    hash = "sha256-wit0GVuWFMl1u+VC7Aw+dPcvqLGyviSz/DVUKXvSvAs=";
   };
 
   build-system = [ setuptools ];
@@ -78,7 +78,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "SNI proxy with TCP multiplexer";
-    changelog = "https://github.com/NabuCasa/snitun/releases/tag/${version}";
+    changelog = "https://github.com/NabuCasa/snitun/releases/tag/${src.tag}";
     homepage = "https://github.com/nabucasa/snitun";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ Scriptkiddi ];
