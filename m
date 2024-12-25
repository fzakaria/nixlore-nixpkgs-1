From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastrlock: 0.8.2 -> 0.8.3
Date: Wed, 25 Dec 2024 20:53:42 +0000
Message-ID: <368188.patch.4f0de47b2b26@nixpkgs.nixlore.dev>
In-Reply-To: <368188@nixpkgs.nixlore.dev>
References: <368188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368188/commits/4f0de47b2b26e64b6f49f346df345df9a569ec88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastrlock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastrlock/default.nix b/pkgs/development/python-modules/fastrlock/default.nix
index 547ab78b759e..27e505a24641 100644
--- a/pkgs/development/python-modules/fastrlock/default.nix
+++ b/pkgs/development/python-modules/fastrlock/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastrlock";
-  version = "0.8.2";
+  version = "0.8.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,8 +17,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "scoder";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-2h+rhP/EVMG3IkJVkE74p4GeBTwV3BS7fUkKpwedr2k=";
+    tag = "v${version}";
+    hash = "sha256-NB/AR6g1ZP5Atc0zwZNuXLsxg8BM67rWnx3Q6Pb0k5k=";
   };
 
   nativeBuildInputs = [ cython ];
