From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] aws-crt-cpp: 0.20.3 -> 0.24.3
Date: Thu, 19 Oct 2023 13:14:25 +0000
Message-ID: <262060.patch.f5dd539effc3@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/f5dd539effc395b50deb3201452f580578501bee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-crt-cpp/compare/refs/tags/v0.20.3...v0.24.3

Changelog: https://github.com/awslabs/aws-crt-cpp/releases/tag/v0.24.3
---
 pkgs/development/libraries/aws-crt-cpp/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aws-crt-cpp/default.nix b/pkgs/development/libraries/aws-crt-cpp/default.nix
index 0f44dab59db4..208395f126b9 100644
--- a/pkgs/development/libraries/aws-crt-cpp/default.nix
+++ b/pkgs/development/libraries/aws-crt-cpp/default.nix
@@ -17,15 +17,15 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-crt-cpp";
-  version = "0.20.3";
+  version = "0.24.3";
 
   outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-crt-cpp";
-    rev = "v${version}";
-    sha256 = "sha256-70AchkuhuyumwpBYaj9mOVPJ8+6VSLTLtr3ghwqG3wM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WbmesItKaOisOCP6bWGSrEz7OvmofgXTti2XyjYe2yM=";
   };
 
   patches = [
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C++ wrapper around the aws-c-* libraries";
     homepage = "https://github.com/awslabs/aws-crt-cpp";
+    changelog = "https://github.com/awslabs/aws-crt-cpp/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ r-burns ];
