From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] twitch-dl: 2.3.1 -> 2.5.0
Date: Sun, 01 Sep 2024 14:18:47 +0000
Message-ID: <338817.patch.e6c5bccff53e@nixpkgs.nixlore.dev>
In-Reply-To: <338817@nixpkgs.nixlore.dev>
References: <338817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338817/commits/e6c5bccff53e28fb8c6a916ada0339565e456af9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ihabunek/twitch-dl/blob/refs/tags/2.5.0/CHANGELOG.md
---
 pkgs/by-name/tw/twitch-dl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index b98f88d30060..0447a7219839 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "twitch-dl";
-  version = "2.3.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "twitch-dl";
     rev = "refs/tags/${version}";
-    hash = "sha256-ixkIDJbysa3TOJiNmAG2SuJwCv5MaX6nCtUnS4901rg=";
+    hash = "sha256-JCBXoqtewl4WZsAGMhmbvbdXQnLKOP43VYOqH2bs30k=";
   };
 
   pythonRelaxDeps = [
@@ -47,7 +47,7 @@ python3Packages.buildPythonApplication rec {
   pythonImportsCheck = [
     "twitchdl"
     "twitchdl.cli"
-    "twitchdl.download"
+    "twitchdl.naming"
     "twitchdl.entities"
     "twitchdl.http"
     "twitchdl.output"
