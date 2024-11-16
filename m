From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.env-canada: add defusedxml
Date: Sat, 16 Nov 2024 13:19:34 +0000
Message-ID: <356462.patch.0c5a46e26451@nixpkgs.nixlore.dev>
In-Reply-To: <356462@nixpkgs.nixlore.dev>
References: <356462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356462/commits/0c5a46e2645108d551f4062bb2295be0004d45d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/env-canada/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
index d2424a76c004..ce07ef171e1f 100644
--- a/pkgs/development/python-modules/env-canada/default.nix
+++ b/pkgs/development/python-modules/env-canada/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiohttp,
   buildPythonPackage,
+  defusedxml,
   fetchFromGitHub,
   geopy,
   imageio,
@@ -33,6 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    defusedxml
     geopy
     imageio
     lxml
