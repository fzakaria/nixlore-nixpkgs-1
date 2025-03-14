From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rtslib-fb: remove meta.mainProgram
Date: Fri, 14 Mar 2025 19:22:22 +0000
Message-ID: <389906.patch.ad9c056c2dbc@nixpkgs.nixlore.dev>
In-Reply-To: <389906@nixpkgs.nixlore.dev>
References: <389906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389906/commits/ad9c056c2dbc309a371969253af90cec218864f8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package doesn't contain any binaries.
---
 pkgs/development/python-modules/rtslib-fb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
index d9cc71899bc1..cbe13f82d7ba 100644
--- a/pkgs/development/python-modules/rtslib-fb/default.nix
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -34,7 +34,6 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python object API for managing the Linux LIO kernel target";
-    mainProgram = "targetctl";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
     changelog = "https://github.com/open-iscsi/rtslib-fb/releases/tag/v${version}";
     license = lib.licenses.asl20;
