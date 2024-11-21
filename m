From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tuxguitar: format
Date: Thu, 21 Nov 2024 12:55:04 +0000
Message-ID: <357890.patch.fa49135a2c67@nixpkgs.nixlore.dev>
In-Reply-To: <357890@nixpkgs.nixlore.dev>
References: <357890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357890/commits/fa49135a2c67649a5cc76f29bb51e92fba761fc5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
(cherry picked from commit 9660fc3945d178b435a45d5efbd69e0b93df5794)
---
 pkgs/by-name/tu/tuxguitar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 2a6fe2d955cc..abbc7dfd9662 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/tuxguitar \
       "''${gappsWrapperArgs[@]}" \
-      --prefix PATH : ${lib.makeBinPath[ jre which ]} \
+      --prefix PATH : ${lib.makeBinPath [ jre which ]} \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${
         lib.makeLibraryPath [
           swt
