From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bork: Drop obsolete dependency on click
Date: Mon, 30 Oct 2023 23:10:15 +0000
Message-ID: <264473.patch.7db91077d3d5@nixpkgs.nixlore.dev>
In-Reply-To: <264473@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473/commits/7db91077d3d5f1e758159f4910c128d9df219ac9
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @duckinator for confirming it is not used anymore.
---
 pkgs/development/python-modules/bork/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 14372fc79abf..1cb55e925a4f 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -4,7 +4,6 @@
 , pythonOlder
 
 , build
-, click
 , coloredlogs
 , packaging
 , toml
@@ -27,7 +26,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     build
-    click
     coloredlogs
     packaging
     toml
