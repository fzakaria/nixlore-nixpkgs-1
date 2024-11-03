From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pydsdl: 1.18.0 -> 1.22.0
Date: Sun, 03 Nov 2024 04:20:54 +0000
Message-ID: <353278.patch.f7db07068e77@nixpkgs.nixlore.dev>
In-Reply-To: <353278@nixpkgs.nixlore.dev>
References: <353278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353278/commits/f7db07068e77b8c6fe1094b11fa31d8d5880105d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenCyphal/pydsdl/compare/refs/tags/1.18.0...1.22.0
---
 pkgs/development/python-modules/pydsdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
index d74657c16784..ac444df89012 100644
--- a/pkgs/development/python-modules/pydsdl/default.nix
+++ b/pkgs/development/python-modules/pydsdl/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "pydsdl";
-  version = "1.18.0";
+  version = "1.22.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "OpenCyphal";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-sn7KoJmJbr7Y+N9PAXyhJnts/hW+Gi06nrHj5VIDZMU=";
+    hash = "sha256-Q6Zt7qiFZvTK2pF4nWfHbjwQHZffzKOad6X/HQ94EUo=";
   };
 
   # allow for writable directory for darwin
