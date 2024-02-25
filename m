From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcef: 121.3.13 -> 135.0.21
Date: Sun, 25 Feb 2024 16:04:17 +0000
Message-ID: <291379.patch.93448428a02d@nixpkgs.nixlore.dev>
In-Reply-To: <291379@nixpkgs.nixlore.dev>
References: <291379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291379/commits/93448428a02dcb38b74588a5b46a1a645c284a77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index 06a3993758f2..93d60624dba3 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -71,8 +71,8 @@ let
       projectArch = "x86_64";
     };
   };
-  platforms."aarch64-linux".sha256 = "16sbfk599h96wcsmpbxlwsvq0n1pssmm8dpwmjsqfrn1464dvs68";
-  platforms."x86_64-linux".sha256 = "1wa4nv28saz96kar9svdarfz6c4rnbcqz0rqxzl9zclnhfzhqdiw";
+  platforms."aarch64-linux".sha256 = "1h8a5qrixwwn4dxa2vj38gfzb7y1sdmyyrzc1rj6fi75siy0md7s";
+  platforms."x86_64-linux".sha256 = "0fp9f1jaf1wajnvzhhswlnag16kd9900kw7r76jgk1rs1iz9jz3f";
 
   platformInfo =
     platforms.${stdenv.hostPlatform.system}
@@ -80,9 +80,9 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "cef-binary";
-  version = "121.3.13";
-  gitRevision = "5c4a81b";
-  chromiumVersion = "121.0.6167.184";
+  version = "135.0.21";
+  gitRevision = "d008a99";
+  chromiumVersion = "135.0.7049.96";
 
   src = fetchurl {
     url = "https://cef-builds.spotifycdn.com/cef_binary_${version}+g${gitRevision}+chromium-${chromiumVersion}_${platformInfo.platformStr}_minimal.tar.bz2";
