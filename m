From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastgron: 0.6.5 -> 0.7.0
Date: Mon, 04 Dec 2023 10:05:47 +0000
Message-ID: <272003.patch.e60dcbf2f4e7@nixpkgs.nixlore.dev>
In-Reply-To: <272003@nixpkgs.nixlore.dev>
References: <272003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272003/commits/e60dcbf2f4e736e57edec1254a39b0e7ffb14fc6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adamritter/fastgron/compare/v0.6.5...v0.7.0

Changelog: https://github.com/adamritter/fastgron/releases/tag/v0.7.0
---
 pkgs/development/tools/fastgron/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/fastgron/default.nix b/pkgs/development/tools/fastgron/default.nix
index d92c72e04d8f..77c09fef99f3 100644
--- a/pkgs/development/tools/fastgron/default.nix
+++ b/pkgs/development/tools/fastgron/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastgron";
-  version = "0.6.5";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "adamritter";
     repo = "fastgron";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-R4s41p7pnYFrjM2CTY1TAYNZCCcKqBS4sPe54CTRFyY=";
+    hash = "sha256-IBs6oC+dbssAkUGk84vXteSlO6j88LZlmlmcV77M2YM=";
   };
 
   nativeBuildInputs = [ cmake ];
