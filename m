From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/90] rcu: 2025.001r -> 2025.001s
Date: Thu, 13 Mar 2025 03:11:08 +0000
Message-ID: <389419.patch.fe8be7372516@nixpkgs.nixlore.dev>
In-Reply-To: <389419@nixpkgs.nixlore.dev>
References: <389419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389419/commits/fe8be73725161b4719a56cad0cf1c5781999636f
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aca6eaec1087a2f61a01d65dbc855501fa9e90f2)
---
 pkgs/by-name/rc/rcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 7722b1c8344f..a34559c31e47 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -20,7 +20,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "2025.001r";
+  version = "2025.001s";
 
   format = "other";
 
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-d${version}-source.tar.gz";
-        hash = "sha256-3pTfe0ytcvLnO65S0Uqrv/IBoidpEIQXqkcIG354hUU=";
+        hash = "sha256-QC9ieulYAmE9pwt1/eZmyI5MZfRV0f24Pe5oKtuXNok=";
         url = "https://www.davisr.me/projects/rcu/";
       };
     in
