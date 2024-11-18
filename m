From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] fizz: remove unnecessary `NIX_LDFLAGS`
Date: Mon, 18 Nov 2024 08:24:57 +0000
Message-ID: <356895.patch.0fc901f234cb@nixpkgs.nixlore.dev>
In-Reply-To: <356895@nixpkgs.nixlore.dev>
References: <356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356895/commits/0fc901f234cb213c8902dc1fa2ad5f44e57c6550
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb829657b8992dee9d0781462718bd5a6498245b)
---
 pkgs/by-name/fi/fizz/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index c6711fe77d3e..976a8194a414 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  NIX_LDFLAGS = "-lz";
-
   doCheck = true;
 
   preCheck =
