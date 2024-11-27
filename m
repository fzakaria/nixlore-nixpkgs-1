From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sp800-90b-entropyassessment: 1.1.6 -> 1.1.8
Date: Wed, 27 Nov 2024 13:22:41 +0000
Message-ID: <359576.patch.665019c80e78@nixpkgs.nixlore.dev>
In-Reply-To: <359576@nixpkgs.nixlore.dev>
References: <359576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359576/commits/665019c80e7874a3f486ed848298a9c6cecc98df
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The tool can handle files larger than 2GB now.
* Improves error messages for various use cases in the application
* IID tests run all 90B Section 5 tests rather than stopping at the first failure

Upstream: https://github.com/usnistgov/SP800-90B_EntropyAssessment/releases/tag/v1.1.8

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/sp/sp800-90b-entropyassessment/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/sp800-90b-entropyassessment/package.nix b/pkgs/by-name/sp/sp800-90b-entropyassessment/package.nix
index 0619fe183fed..fd15b68e9d41 100644
--- a/pkgs/by-name/sp/sp800-90b-entropyassessment/package.nix
+++ b/pkgs/by-name/sp/sp800-90b-entropyassessment/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sp800-90b-entropyassessment";
-  version = "1.1.6";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "SP800-90B_EntropyAssessment";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";
+    hash = "sha256-qGJqL77IOuVx8jKDdOk4YkLPbggfn+TQtpdcYEu4hC8=";
   };
 
   buildInputs = [ bzip2 libdivsufsort jsoncpp openssl mpfr ];
