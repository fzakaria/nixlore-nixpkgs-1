From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] testers.testEqualArrayOrMap: remove old comment
Date: Thu, 20 Feb 2025 00:10:25 +0000
Message-ID: <383516.patch.ecc1aaedb3f4@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/ecc1aaedb3f413c7a189e2e242705ae3cba9ddcf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/testEqualArrayOrMap/tester.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
index fed20a48f625..ce67f930cc6a 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
@@ -1,6 +1,4 @@
 # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-# NOTE: We must use `pkgs.runCommand` instead of `testers.runCommand` to build `testers.testEqualArrayOrMap`, or else
-# our negative tests will not work. See ./tests.nix for more information.
 {
   lib,
   stdenvNoCC,
