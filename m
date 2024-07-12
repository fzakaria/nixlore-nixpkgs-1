From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] twitch-dl: 2.3.1 -> 2.5.0
Date: Fri, 12 Jul 2024 19:31:49 +0000
Message-ID: <326636.patch.d9a563368141@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/d9a563368141b8cc15ae4f5f2722b8e42e28745f
X-GitHub-Login: name-snrl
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
