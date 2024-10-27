From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.service-identity: 24.1.0 -> 24.2.0
Date: Sun, 27 Oct 2024 17:27:56 +0000
Message-ID: <351711.patch.a483ddffca5c@nixpkgs.nixlore.dev>
In-Reply-To: <351711@nixpkgs.nixlore.dev>
References: <351711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351711/commits/a483ddffca5c5c6f3b249e15686d7703e8b476c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/service-identity/compare/refs/tags/24.1.0...24.2.0

Changelog: https://github.com/pyca/service-identity/releases/tag/24.2.0
---
 pkgs/development/python-modules/service-identity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/service-identity/default.nix b/pkgs/development/python-modules/service-identity/default.nix
index 2a6e22a9a4cf..f25f388fea49 100644
--- a/pkgs/development/python-modules/service-identity/default.nix
+++ b/pkgs/development/python-modules/service-identity/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "service-identity";
-  version = "24.1.0";
+  version = "24.2.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "pyca";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-ibi9hls/VnVePv4fF2CyxI22P1RX6QpCwyeENWVPkx4=";
+    hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
   };
 
   nativeBuildInputs = [
