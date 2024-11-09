From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.striprtf: 0.0.26 -> 0.0.28
Date: Sat, 09 Nov 2024 16:03:30 +0000
Message-ID: <354799.patch.274d18d5aafd@nixpkgs.nixlore.dev>
In-Reply-To: <354799@nixpkgs.nixlore.dev>
References: <354799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354799/commits/274d18d5aafd3be0fac7bd2622c58f1229a1c34c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/striprtf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/striprtf/default.nix b/pkgs/development/python-modules/striprtf/default.nix
index 94afa18cf9fa..d43108dcf368 100644
--- a/pkgs/development/python-modules/striprtf/default.nix
+++ b/pkgs/development/python-modules/striprtf/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "striprtf";
-  version = "0.0.26";
+  version = "0.0.28";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/bK7p6xEAHLRxB6rUNjXSuiPYKi2V1xuLHgF3EYgk6o=";
+    hash = "sha256-kCgGouCCH69BITBFC9u4TxXplqcpBhpR/nKGxiC2/uM=";
   };
 
   pythonImportsCheck = [ "striprtf" ];
