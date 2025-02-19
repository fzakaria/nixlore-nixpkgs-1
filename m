From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.spotifyaio: 0.8.11 -> 0.9.0
Date: Wed, 19 Feb 2025 10:38:01 +0000
Message-ID: <383338.patch.f67a863861fb@nixpkgs.nixlore.dev>
In-Reply-To: <383338@nixpkgs.nixlore.dev>
References: <383338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383338/commits/f67a863861fb0c3e7a75a378de93dde490d31ecc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-spotify/compare/refs/tags/v0.8.11...v0.9.0

Changelog: https://github.com/joostlek/python-spotify/releases/tag/v0.9.0
---
 pkgs/development/python-modules/spotifyaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index b08260bf1494..baf8c6013eb8 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "spotifyaio";
-  version = "0.8.11";
+  version = "0.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-spotify";
     tag = "v${version}";
-    hash = "sha256-mRv/bsMER+rn4JOSe2EK0ykP5oEydl8QNhtn7yN+ykE=";
+    hash = "sha256-wVYcOP5ctuJkoraRNLIFi17DoAi4cLQAlTsJDSeJEu0=";
   };
 
   build-system = [ poetry-core ];
