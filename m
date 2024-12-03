From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] vectorscan: unpin Boost
Date: Tue, 03 Dec 2024 12:15:57 +0000
Message-ID: <361434.patch.3462b97dbc09@nixpkgs.nixlore.dev>
In-Reply-To: <361434@nixpkgs.nixlore.dev>
References: <361434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361434/commits/3462b97dbc093916db657081a69ea281a48eff75
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 8525a66e4092..860ea03f7a2d 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -6,7 +6,7 @@
 , ragel
 , util-linux
 , python3
-, boost184
+, boost
 , sqlite
 , pcre
 , enableShared ? !stdenv.hostPlatform.isStatic
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional stdenv.hostPlatform.isLinux util-linux;
 
   buildInputs = [
-    boost184
+    boost
     sqlite
     pcre
   ];
