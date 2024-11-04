From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.swagger-spec-validator: 2.7.4 -> 3.0.4
Date: Mon, 04 Nov 2024 13:59:06 +0000
Message-ID: <353648.patch.ba275730dab2@nixpkgs.nixlore.dev>
In-Reply-To: <353648@nixpkgs.nixlore.dev>
References: <353648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353648/commits/ba275730dab23c40b717a9b5474827a7c4d671c4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Yelp/swagger_spec_validator/compare/v2.7.4...v3.0.4
---
 .../python-modules/swagger-spec-validator/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swagger-spec-validator/default.nix b/pkgs/development/python-modules/swagger-spec-validator/default.nix
index c6f41fd03b1c..106444ae1836 100644
--- a/pkgs/development/python-modules/swagger-spec-validator/default.nix
+++ b/pkgs/development/python-modules/swagger-spec-validator/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "swagger-spec-validator";
-  version = "2.7.4";
+  version = "3.0.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Yelp";
     repo = "swagger_spec_validator";
     rev = "v${version}";
-    hash = "sha256-7+kFmtzeze0QlGf6z/M4J4F7z771a5NWewB1S3+bxn4=";
+    hash = "sha256-8T0973g8JZKLCTpYqyScr/JAiFdBexEReUJoMQh4vO4=";
   };
 
   propagatedBuildInputs = [
