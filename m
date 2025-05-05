From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wrapio: allow check phase
Date: Mon, 05 May 2025 10:28:14 +0000
Message-ID: <404333.patch.921a47b8c6e1@nixpkgs.nixlore.dev>
In-Reply-To: <404333@nixpkgs.nixlore.dev>
References: <404333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404333/commits/921a47b8c6e102aa25322272c2d91c72426401b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wrapio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/wrapio/default.nix b/pkgs/development/python-modules/wrapio/default.nix
index 5eda21b85253..000aa8030400 100644
--- a/pkgs/development/python-modules/wrapio/default.nix
+++ b/pkgs/development/python-modules/wrapio/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  doCheck = false;
   pythonImportsCheck = [ "wrapio" ];
 
   meta = with lib; {
