From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] testers.testEqualArrayOrMap: remove old comment
Date: Wed, 19 Feb 2025 00:46:14 +0000
Message-ID: <383214.patch.1a47f317c22f@nixpkgs.nixlore.dev>
In-Reply-To: <383214@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214/commits/1a47f317c22fc2a0bb1a8d0a38d40b4d9770f319
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/testEqualArrayOrMap/tester.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
index 34373b01db3c..3a3a008eb82f 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
@@ -1,6 +1,4 @@
 # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-# NOTE: We must use `pkgs.runCommand` instead of `testers.runCommand` to build `testers.testEqualArrayOrMap`, or else
-# our negative tests will not work. See ./tests.nix for more information.
 {
   lib,
   stdenvNoCC,
