From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: 10.1.1 -> 10.1.3
Date: Mon, 06 Nov 2023 03:02:20 +0000
Message-ID: <265769.patch.4063c2a862b4@nixpkgs.nixlore.dev>
In-Reply-To: <265769@nixpkgs.nixlore.dev>
References: <265769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265769/commits/4063c2a862b4e87eb2131df2cb9ccc7392cc33cb
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mitmproxy/mitmproxy/blob/main/CHANGELOG.md
Diff: https://github.com/mitmproxy/mitmproxy/compare/10.1.1...10.1.3
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/development/python-modules/mitmproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 1c57361a6406..2dc2d48060ec 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "10.1.1";
+  version = "10.1.3";
   disabled = pythonOlder "3.9";
   pyproject = true;
 
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     owner = "mitmproxy";
     repo = "mitmproxy";
     rev = "refs/tags/${version}";
-    hash = "sha256-/ouMj7UVowvzwjOuusgVfXjvjNPKpuJUuoJf6Sl9P44=";
+    hash = "sha256-f3uO4ATZMvN4dTQXA7lgT4uCEOlaMnkzcjsCyUmGEPo=";
   };
 
   propagatedBuildInputs = [
