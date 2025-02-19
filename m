From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.spotifyaio: 0.9.0 -> 1.0.0
Date: Wed, 19 Feb 2025 10:38:02 +0000
Message-ID: <383338.patch.82e370b7d7a7@nixpkgs.nixlore.dev>
In-Reply-To: <383338@nixpkgs.nixlore.dev>
References: <383338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383338/commits/82e370b7d7a71ab271b67abb4105ab8116f50549
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-spotify/compare/refs/tags/v0.9.0...refs/tags/v1.0.0

Changelog: https://github.com/joostlek/python-spotify/releases/tag/v1.0.0
---
 pkgs/development/python-modules/spotifyaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index baf8c6013eb8..26ba7d75029f 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "spotifyaio";
-  version = "0.9.0";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-spotify";
     tag = "v${version}";
-    hash = "sha256-wVYcOP5ctuJkoraRNLIFi17DoAi4cLQAlTsJDSeJEu0=";
+    hash = "sha256-wl8THtmdJ2l6XNDtmmnk/MF+qTZL0UsbL8o6i/Vwf5k=";
   };
 
   build-system = [ poetry-core ];
