From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.zesty: 0.1 -> 0.2
Date: Thu, 10 Jul 2025 07:58:49 +0000
Message-ID: <423977.patch.6b214ab1f534@nixpkgs.nixlore.dev>
In-Reply-To: <423977@nixpkgs.nixlore.dev>
References: <423977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423977/commits/6b214ab1f53495523109c6cf12ecf4029e51a6ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b2a275100a645b5982d331704124583a8a60582)
---
 pkgs/development/tcl-modules/by-name/ze/zesty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
index 05418d6d342c..738eb0709b94 100644
--- a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
@@ -8,13 +8,13 @@
 
 mkTclDerivation rec {
   pname = "zesty";
-  version = "0.1";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "nico-robert";
     repo = "zesty";
     tag = "v${version}";
-    hash = "sha256-XJdgS1Lf5B5VjGq2gztc5p3E7TLiibaYfU9f8r1wKOc=";
+    hash = "sha256-1K3E9rQAXEXegLjp2mZTzwyDXq3lMpDr0DB4I+ACH08=";
   };
 
   propagatedBuildInputs = [
