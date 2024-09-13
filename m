From: "satler" <119724672+satler-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: 2.0.2 -> 2.0.3
Date: Fri, 13 Sep 2024 09:51:21 +0000
Message-ID: <341545.patch.e2c6cd349d84@nixpkgs.nixlore.dev>
In-Reply-To: <341545@nixpkgs.nixlore.dev>
References: <341545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341545/commits/e2c6cd349d8417c0da36ad38b2519869686f46fd
X-GitHub-Login: satler-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pureref/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/pureref/default.nix b/pkgs/applications/graphics/pureref/default.nix
index 2e355ee37614..3d54b41290f7 100644
--- a/pkgs/applications/graphics/pureref/default.nix
+++ b/pkgs/applications/graphics/pureref/default.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType1 rec {
   pname = "pureref";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = runCommand "PureRef-${version}_x64.Appimage" {
     nativeBuildInputs = [ curl gnugrep cacert ];
-    outputHash = "sha256-dCiQlYtjIkh/3x3Rt3Yzbn1KN7ip37Rxv1u8D9y+EMA=";
+    outputHash = "sha256-0iR1cP2sZvWWqKwRAwq6L/bmIBSYHKrlI8u8V2hANfM=";
   } ''
     key="$(curl "https://www.pureref.com/download.php" --silent | grep '%3D%3D' | cut -d '"' -f2)"
     curl -L "https://www.pureref.com/files/build.php?build=LINUX64.Appimage&version=${version}&downloadKey=$key" --output $out
