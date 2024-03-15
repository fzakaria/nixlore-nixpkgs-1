From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixfmt-rfc-style: 0.5.0 -> 0.6.0
Date: Fri, 15 Mar 2024 22:02:51 +0000
Message-ID: <296268.patch.1f3f5f2d6225@nixpkgs.nixlore.dev>
In-Reply-To: <296268@nixpkgs.nixlore.dev>
References: <296268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296268/commits/1f3f5f2d62258f00b23fb1db0775f67969a7f668
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixfmt-rfc-style/generated-package.nix        | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
index 738b3e53c872..25522dbc46c3 100644
--- a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
+++ b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
@@ -1,15 +1,17 @@
 # This file has been autogenerate with cabal2nix.
 # Update via ./update.sh
-{ mkDerivation, base, cmdargs, directory, fetchzip, filepath, lib
+{ mkDerivation, base, cmdargs, directory, fetchFromGitHub, filepath, lib
 , megaparsec, mtl, parser-combinators, safe-exceptions, scientific
 , text, transformers, unix
 }:
 mkDerivation {
   pname = "nixfmt";
-  version = "0.5.0";
-  src = fetchzip {
-    url = "https://github.com/piegamesde/nixfmt/archive/2b5ee820690bae64cb4003e46917ae43541e3e0b.tar.gz";
-    sha256 = "1i1jbc1q4gd7fpilwy6s3a583yl5l8d8rlmipygj61mpclg9ihqg";
+  version = "0.6.0";
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nixfmt";
+    rev = "136005fc3dd34ff0d6af9f8c57cd1d3d7d342537";
+    sha256 = "sha256-g0MTMQZeRlKFQiKdEVc1IQ73nNeRwu0+GtUIvcm2NV4=";
   };
   isLibrary = true;
   isExecutable = true;
