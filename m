From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lizard: 1.17.10 -> 1.17.30
Date: Fri, 23 May 2025 11:51:57 +0000
Message-ID: <410129.patch.01a740705482@nixpkgs.nixlore.dev>
In-Reply-To: <410129@nixpkgs.nixlore.dev>
References: <410129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410129/commits/01a7407054827fc281e16c9eb5e6551c74108bf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assertRegexpMatches was renamed to assertRegex in Python 3.2.
TestCSVOutput and TestHTMLOutput were failing because of this.

https://github.com/terryyin/lizard/releases/tag/1.17.30
(cherry picked from commit d068ba3d163bb52c46a25104677baf88b8da7f99)
---
 pkgs/development/python-modules/lizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
index df6ab5c4b7b3..57f52013eb09 100644
--- a/pkgs/development/python-modules/lizard/default.nix
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "lizard";
-  version = "1.17.10";
+  version = "1.17.30";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "terryyin";
     repo = "lizard";
     rev = version;
-    hash = "sha256-4jq6gXpI1hFtX7ka2c/qQ+S6vZCThKOGhQwJ2FOYItY=";
+    hash = "sha256-yXiRbC85IeeNR8rWSqLTQD9qy2CzAhlDD7YeTm5Vj9c=";
   };
 
   propagatedBuildInputs = [ jinja2 ];
