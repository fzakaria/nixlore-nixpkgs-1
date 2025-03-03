From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sydbox: 3.30.0 -> 3.30.1
Date: Mon, 03 Mar 2025 13:03:38 +0000
Message-ID: <386720.patch.eac2c1c47eaf@nixpkgs.nixlore.dev>
In-Reply-To: <386720@nixpkgs.nixlore.dev>
References: <386720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386720/commits/eac2c1c47eafc091f5cdcf9bb64d8e304917477b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.exherbo.org/Sydbox/sydbox/-/compare/refs/tags/v3.30.0...3.30.1

Changelog: https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v3.30.1/ChangeLog.md
(cherry picked from commit c9974b78fe3fcc54d61b8e318e7c49ceb1779a65)
---
 pkgs/by-name/sy/sydbox/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 495554b1d03d..0f247a1c50b8 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sydbox";
-  version = "3.30.0";
+  version = "3.30.1";
 
   outputs = [
     "out"
@@ -25,10 +25,11 @@ rustPlatform.buildRustPackage rec {
     owner = "Sydbox";
     repo = "sydbox";
     tag = "v${version}";
-    hash = "sha256-EbdJuJefFQaL6e+2AcsPF4eXin3ky+jlt4s68mSusoc=";
+    hash = "sha256-Vby+2uSosp5yHc99lB2nMozMfsLowPunXuS30evKiZk=";
   };
 
-  cargoHash = "sha256-HFrt8Hf8aSEybTf/k98OLcZmGeHnug9R/V7SRxk7vI8=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-1Em6ibjYXWnCIF1r7qS2uKvBAhb1klGjwrv9E6PTQCU=";
 
   nativeBuildInputs = [
     mandoc
