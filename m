From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaom: 3.11.0 -> 3.12.0
Date: Thu, 13 Feb 2025 07:29:56 +0000
Message-ID: <381667.patch.f4745d961189@nixpkgs.nixlore.dev>
In-Reply-To: <381667@nixpkgs.nixlore.dev>
References: <381667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381667/commits/f4745d961189d7fab753d3f82a4d35c84e373138
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/li/libaom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 1c1a321f2506..ed124919f588 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libaom";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchzip {
     url = "https://aomedia.googlesource.com/aom/+archive/v${version}.tar.gz";
-    hash = "sha256-SqXDeIApj7XEK2cChenN9pun5eNm4Q+Smpp76xHwMMU=";
+    hash = "sha256-PeYvpE3NlcMIsJXuthBLAejZGiJshe6L30Kg8pvx/rc=";
     stripRoot = false;
   };
 
