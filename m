From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.eth-accoun: 0.9.0 -> 0.13.3
Date: Wed, 11 Sep 2024 15:35:03 +0000
Message-ID: <341210.patch.6501ead2ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <341210@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210/commits/6501ead2ac7a86eb5aede1c4552a7f272b741cc2
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-account/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 7be6722f233b..22732c8c3869 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -9,6 +9,7 @@
   eth-rlp,
   eth-utils,
   websockets,
+  setuptools,
   hexbytes,
   pythonOlder,
   rlp,
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "eth-account";
-  version = "0.9.0";
+  version = "0.13.3";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -37,6 +38,7 @@ buildPythonPackage rec {
     hexbytes
     rlp
     websockets
+    setuptools
   ];
 
   # require buildinga npm project
