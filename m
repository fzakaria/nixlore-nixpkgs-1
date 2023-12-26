From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legendary-gl: unstable-2023-10-14 -> 0.20.34
Date: Tue, 26 Dec 2023 18:25:27 +0000
Message-ID: <276952.patch.3bfb4c34e962@nixpkgs.nixlore.dev>
In-Reply-To: <276952@nixpkgs.nixlore.dev>
References: <276952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276952/commits/3bfb4c34e962326cd74af9391f0c846eefbfd9ac
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/derrod/legendary/compare/450784283dd49152dda6322db2fb2ef33e7c382e...0.20.34
---
 pkgs/games/legendary-gl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index 5fce31eaa837..355002d716f1 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonApplication rec {
   pname = "legendary-gl"; # Name in pypi
-  version = "unstable-2023-10-14";
+  version = "0.20.34";
 
   src = fetchFromGitHub {
     owner = "derrod";
     repo = "legendary";
-    rev = "450784283dd49152dda6322db2fb2ef33e7c382e";
-    sha256 = "sha256-iwIaxD35tkOX6NX1SVNmN2OQACwaX/C4xnfgT5YcUvg=";
+    rev = "56d439ed2d3d9f34e2b08fa23e627c23a487b8d6";
+    sha256 = "sha256-yCHeeEGw+9gtRMGyIhbStxJhmSM/1Fqly7HSRDkZILQ=";
   };
 
   propagatedBuildInputs = [
