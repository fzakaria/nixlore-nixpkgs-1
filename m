From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.life360: 6.0.1 -> 7.0.0
Date: Wed, 22 May 2024 22:27:17 +0000
Message-ID: <313813.patch.5a8e22e8b37d@nixpkgs.nixlore.dev>
In-Reply-To: <313813@nixpkgs.nixlore.dev>
References: <313813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313813/commits/5a8e22e8b37d20bb9c4a6764dfd26a50fcf8b01a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pnbruckner/life360/compare/refs/tags/v6.0.1...v7.0.0

Changelog: https://github.com/pnbruckner/life360/releases/tag/v7.0.0
---
 pkgs/development/python-modules/life360/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/life360/default.nix b/pkgs/development/python-modules/life360/default.nix
index 89a097d6e565..353eceb64dd0 100644
--- a/pkgs/development/python-modules/life360/default.nix
+++ b/pkgs/development/python-modules/life360/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "life360";
-  version = "6.0.1";
+  version = "7.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "pnbruckner";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-USqSkjOHlH0K/RlRYpn/gz6dHW8/uEVpsc4HeUZ3Emg=";
+    hash = "sha256-+fvzZ1IsPsXLTcfR7vrE4n1nF7CdvoL4BzDJMsDBZVY=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
