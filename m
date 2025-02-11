From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.drf-ujson2: 1.7.2 -> 1.8.0
Date: Tue, 11 Feb 2025 23:37:02 +0000
Message-ID: <381308.patch.ce4f35c14654@nixpkgs.nixlore.dev>
In-Reply-To: <381308@nixpkgs.nixlore.dev>
References: <381308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381308/commits/ce4f35c1465469430deb7967d047055dc3ef3f0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-ujson2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/drf-ujson2/default.nix b/pkgs/development/python-modules/drf-ujson2/default.nix
index e0a04ac41669..f0e352c3a439 100644
--- a/pkgs/development/python-modules/drf-ujson2/default.nix
+++ b/pkgs/development/python-modules/drf-ujson2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "drf-ujson2";
-  version = "1.7.2";
+  version = "1.8.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Amertz08";
     repo = "drf_ujson2";
     tag = "v${version}";
-    hash = "sha256-kbpZN1zOXHvRPcn+Sjbelq74cWgvCUeMXZy1eFSa6rA=";
+    hash = "sha256-NtloZWsEmRbPl7pdxPQqpzIzTyyOEFO9KtZ60F7VuUQ=";
   };
 
   postPatch = ''
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/Amertz08/drf_ujson2/releases/tag/v${version}";
+    changelog = "https://github.com/Amertz08/drf_ujson2/releases/tag/${src.tag}";
     description = "JSON parser and renderer using ujson for Django Rest Framework";
     homepage = "https://github.com/Amertz08/drf_ujson2";
     maintainers = with maintainers; [ hexa ];
