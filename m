From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gol: update 0.1.9 -> 0.2.0
Date: Wed, 24 Jan 2024 16:30:58 +0000
Message-ID: <283537.patch.a369e8a54d1c@nixpkgs.nixlore.dev>
In-Reply-To: <283537@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537/commits/a369e8a54d1c329f61139bc8b7d3b94dd486f6dd
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index bb0a407ad6af..050fee242f6c 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -2,16 +2,16 @@
 
 maven.buildMavenPackage rec {
   pname = "gol";
-  version = "0.1.9";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "clarisma";
     repo = "gol-tool";
     rev = version;
-    hash = "sha256-UeuLXYGTmoAlrDm8c/Ibgi2q7G5MZJV3gGS+o5W3iOI=";
+    hash = "sha256-F/tMRD+nWn/fRPX7cTan371zlOTxh7oR98wREmokULo=";
   };
 
-  mvnHash = "sha256-GWGhx0pbojQhYshmrJ2sXMJJt4mhd3XBwAfzy9dCSMs=";
+  mvnHash = "sha256-b0nkp23gv4kejac/xrvm3xWo3Z8if7zveNUHBg7ZBm4=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
