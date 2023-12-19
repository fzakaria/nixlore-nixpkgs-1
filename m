From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.python-didl-lite: 1.3.2 -> 1.4.0
Date: Tue, 19 Dec 2023 08:34:32 +0000
Message-ID: <275355.patch.3df514a5c588@nixpkgs.nixlore.dev>
In-Reply-To: <275355@nixpkgs.nixlore.dev>
References: <275355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275355/commits/3df514a5c588e20fdc0f5eae4b4450475ffa3680
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StevenLooman/python-didl-lite/compare/1.3.2...1.4.0
---
 pkgs/development/python-modules/python-didl-lite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-didl-lite/default.nix b/pkgs/development/python-modules/python-didl-lite/default.nix
index bd19b5f827c6..0368f46198ba 100644
--- a/pkgs/development/python-modules/python-didl-lite/default.nix
+++ b/pkgs/development/python-modules/python-didl-lite/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "python-didl-lite";
-  version = "1.3.2";
+  version = "1.4.0";
   format = "setuptools";
   disabled = pythonOlder "3.5.3";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "StevenLooman";
     repo = pname;
     rev = version;
-    hash = "sha256-laKmWGDEzlBVJCUSKxekjPEXVlAz4MIzM7dNJfta/ek=";
+    hash = "sha256-A+G97T/udyL/yRqykq1sEGDEI6ZwtDBc5xUNFiJp0UQ=";
   };
 
   propagatedBuildInputs = [
