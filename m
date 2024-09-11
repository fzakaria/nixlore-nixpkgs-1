From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup: did not update hash
Date: Wed, 11 Sep 2024 15:35:04 +0000
Message-ID: <341210.patch.073bb345fcf3@nixpkgs.nixlore.dev>
In-Reply-To: <341210@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210/commits/073bb345fcf36a74029e95cf055a474cb969f353
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-account/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 22732c8c3869..c238c994a8ed 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -9,7 +9,6 @@
   eth-rlp,
   eth-utils,
   websockets,
-  setuptools,
   hexbytes,
   pythonOlder,
   rlp,
@@ -25,7 +24,7 @@ buildPythonPackage rec {
     owner = "ethereum";
     repo = "eth-account";
     rev = "v${version}";
-    hash = "sha256-Ps/vzJv0W1+wy1mSJaqRNNU6CoCMchReHIocB9kPrGs=";
+    hash = "sha256-657l7M7euUGXXKTrQyB/kVA4miyePr310enhkaSBJss=";
   };
 
   propagatedBuildInputs = [
@@ -38,7 +37,6 @@ buildPythonPackage rec {
     hexbytes
     rlp
     websockets
-    setuptools
   ];
 
   # require buildinga npm project
