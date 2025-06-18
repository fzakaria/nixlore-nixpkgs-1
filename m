From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dtschema: 2024.02 -> 2025.06.1
Date: Wed, 18 Jun 2025 05:55:14 +0000
Message-ID: <417747.patch.8c699dcfb2fe@nixpkgs.nixlore.dev>
In-Reply-To: <417747@nixpkgs.nixlore.dev>
References: <417747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417747/commits/8c699dcfb2feac6a449d0afe15593cf236eb7575
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index bed6d0887eb3..60d45abe2560 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "dtschema";
-  version = "2024.02";
+  version = "2025.06.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "devicetree-org";
     repo = "dt-schema";
     tag = "v${version}";
-    sha256 = "sha256-UJU8b9BzuuUSHRjnA6hOd1bMPNOlk4LNtrQV5aZmGhI=";
+    hash = "sha256-OWpMBXwEX7QHA7ahM6m1NN/aY17lA0pANPaekJjRv1c=";
   };
 
   patches = [
