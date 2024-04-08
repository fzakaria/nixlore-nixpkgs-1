From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] local-ai: remove unused inputs and comments
Date: Mon, 08 Apr 2024 05:59:52 +0000
Message-ID: <302500.patch.951f4a1abeaf@nixpkgs.nixlore.dev>
In-Reply-To: <302500@nixpkgs.nixlore.dev>
References: <302500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302500/commits/951f4a1abeafc797de06c54f16725451ad141373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 373c6df6a10e..8c5715e8841b 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -55,7 +55,6 @@
 , fetchzip
 , fetchurl
 , writeText
-, writeTextFile
 , symlinkJoin
 , linkFarmFromDrvs
 , jq
@@ -167,7 +166,6 @@ let
     patches = [ ];
     nativeBuildInputs = [ cmake ];
     cmakeFlags = (self.cmakeFlags or [ ]) ++ [
-      # -DCMAKE_C_FLAGS="-D_FILE_OFFSET_BITS=64"
       (lib.cmakeBool "BUILD_SHARED_LIBS" true)
       (lib.cmakeBool "USE_ASYNC" false)
       (lib.cmakeBool "USE_MBROLA" false)
