From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.seekpath: 2.0.1 -> 2.1.0
Date: Sun, 03 Nov 2024 03:06:01 +0000
Message-ID: <353268.patch.ce691f536f5d@nixpkgs.nixlore.dev>
In-Reply-To: <353268@nixpkgs.nixlore.dev>
References: <353268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353268/commits/ce691f536f5db321c972cd58218d17fa60708398
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/giovannipizzi/seekpath/compare/v2.0.1...v2.1.0
---
 pkgs/development/python-modules/seekpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 356a4d2b4274..80df63a1bd42 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "seekpath";
-  version = "2.0.1";
+  version = "2.1.0";
   format = "setuptools";
   disabled = pythonOlder "3.5";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "giovannipizzi";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0x592650ynacmx5n5bilj5lja4iw0gf1nfypy82cmy5z363qhqxn";
+    sha256 = "sha256-8Nm8SKHda2qt1kncXZxC4T3cpicXpDZhxPzs78JICzE=";
   };
 
   LC_ALL = "en_US.utf-8";
