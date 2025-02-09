From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aria2p: Changed mkDerivation input arguments into buildPythonPackage inputs
Date: Sun, 09 Feb 2025 22:44:20 +0000
Message-ID: <380746.patch.13e2f381d522@nixpkgs.nixlore.dev>
In-Reply-To: <380746@nixpkgs.nixlore.dev>
References: <380746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380746/commits/13e2f381d522430f019db2a02bc0de77a1576d40
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aria2p/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
index 8802e5f189ed..74ffe5b6b8ba 100644
--- a/pkgs/development/python-modules/aria2p/default.nix
+++ b/pkgs/development/python-modules/aria2p/default.nix
@@ -34,9 +34,9 @@ buildPythonPackage rec {
     hash = "sha256-JEXTCDfFjxI1hooiEQq0KIGGoS2F7fyzOM0GMl+Jr7w=";
   };
 
-  nativeBuildInputs = [ pdm-backend ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     appdirs
     loguru
     requests
