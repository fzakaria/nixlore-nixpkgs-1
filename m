From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.color-operations: add changelog to meta
Date: Thu, 03 Apr 2025 04:26:15 +0000
Message-ID: <395658.patch.cb75788719d1@nixpkgs.nixlore.dev>
In-Reply-To: <395658@nixpkgs.nixlore.dev>
References: <395658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395658/commits/cb75788719d172a1277886de78aace304a4096bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
---
 pkgs/development/python-modules/color-operations/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
index 3d5252ffc44a..770bc2079f4e 100644
--- a/pkgs/development/python-modules/color-operations/default.nix
+++ b/pkgs/development/python-modules/color-operations/default.nix
@@ -21,7 +21,8 @@ buildPythonPackage rec {
   pname = "color-operations";
   version = "0.2.0";
   pyproject = true;
-  disabled = pythonOlder "3.8";
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "vincentsarago";
@@ -52,6 +53,7 @@ buildPythonPackage rec {
   meta = {
     description = "Apply basic color-oriented image operations. Fork of rio-color";
     homepage = "https://github.com/vincentsarago/color-operations";
+    changelog = "https://github.com/vincentsarago/color-operations/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = lib.teams.geospatial.members;
   };
