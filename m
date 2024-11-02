From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libsnark: unstable-2018-01-15 -> 20140603-unstable-2024-02-23
Date: Sat, 02 Nov 2024 17:26:52 +0000
Message-ID: <353177.patch.44b6270df6ed@nixpkgs.nixlore.dev>
In-Reply-To: <353177@nixpkgs.nixlore.dev>
References: <353177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353177/commits/44b6270df6ede9b6e1d17c0c41223566f0c3e9ca
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libsnark/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libsnark/package.nix b/pkgs/by-name/li/libsnark/package.nix
index 5a3b36989f7e..2c070639b055 100644
--- a/pkgs/by-name/li/libsnark/package.nix
+++ b/pkgs/by-name/li/libsnark/package.nix
@@ -10,9 +10,9 @@
   procps,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libsnark";
-  version = "unstable-2018-01-15";
+  version = "20140603-unstable-2024-02-23";
 
   nativeBuildInputs = [
     cmake
@@ -32,10 +32,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (!stdenv.hostPlatform.isx86) [ "-DCURVE=ALT_BN128" ];
 
   src = fetchFromGitHub {
-    rev = "9e6b19ff15bc19fba5da1707ba18e7f160e5ed07";
     owner = "scipr-lab";
     repo = "libsnark";
-    sha256 = "13f02qp2fmfhvxlp4xi69m0l8r5nq913l2f0zwdk7hl46lprfdca";
+    rev = "6c705e3135f585c222813654caedc86520fda1f6";
+    hash = "sha256-5Gk24fwVaXBWEFmhTsN9Qm8x/Qpr1KjavI3staJidxQ=";
     fetchSubmodules = true;
   };
 
