From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.ppscore: unstable-2021-11-25 -> 1.3.0
Date: Tue, 17 Oct 2023 06:34:23 +0000
Message-ID: <261577.patch.5fdd7d77d1c2@nixpkgs.nixlore.dev>
In-Reply-To: <261577@nixpkgs.nixlore.dev>
References: <261577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261577/commits/5fdd7d77d1c2f140e36170268634fa269174cbcf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/8080labs/ppscore/compare/c9268c16b6305c5c38e2fe2fd84f43d97ec1aaca...1.3.0

Changelog: https://github.com/8080labs/ppscore/blob/1.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/ppscore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ppscore/default.nix b/pkgs/development/python-modules/ppscore/default.nix
index c817fc390ead..23d2cdddbd08 100644
--- a/pkgs/development/python-modules/ppscore/default.nix
+++ b/pkgs/development/python-modules/ppscore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "ppscore";
-  version = "unstable-2021-11-25";
+  version = "1.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,8 +17,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "8080labs";
     repo = pname;
-    rev = "c9268c16b6305c5c38e2fe2fd84f43d97ec1aaca";
-    hash = "sha256-qiogjUgcLFauAMpVf2CKNC27c9xR9q7nY69n8/go1ms=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-gJStsL8fN17kvXO8EH/NHGIBelPknJzYw5WEvHsFooU=";
   };
 
   propagatedBuildInputs = [
