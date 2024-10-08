From: "Dingyi Zhao" <dingyizhao.zdy@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.86.0 -> 1.87.0
Date: Tue, 08 Oct 2024 04:22:53 +0000
Message-ID: <347225.patch.c520b622beaf@nixpkgs.nixlore.dev>
In-Reply-To: <347225@nixpkgs.nixlore.dev>
References: <347225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347225/commits/c520b622beafb23e44d3bc68396f92462c7c57df
X-GitHub-Login: owlxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/circt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index 493a42613584..c3f16b447e2f 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -18,12 +18,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.86.0";
+  version = "1.87.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-xV7vu3zdWBXgnCCUN9ge1GZemo0prmpQrZ1np86i3jI=";
+    hash = "sha256-buWpoym57YxyHJySYaektAUmuSRXMS+YBwtjWpoV1Vg=";
     fetchSubmodules = true;
   };
 
