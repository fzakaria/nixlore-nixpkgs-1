From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: treefmt
Date: Sat, 31 May 2025 15:36:25 +0000
Message-ID: <412695.patch.b0693cee3001@nixpkgs.nixlore.dev>
In-Reply-To: <412695@nixpkgs.nixlore.dev>
References: <412695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412695/commits/b0693cee30012ea0395a713998cdea910d126212
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c18aba70cdd4f8242cd1c04213f6a3b01f6f7996)
---
 pkgs/by-name/ka/kaldi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index 9b9fd0f78874..2aa573fe7e41 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../egs $out/share/kaldi
   '';
 
-  dontCheckForBrokenSymlinks = true;  #TODO: investigate
+  dontCheckForBrokenSymlinks = true; # TODO: investigate
 
   passthru = {
     sources = {
