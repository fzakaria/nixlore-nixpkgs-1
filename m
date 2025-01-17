From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: remove insecure and redundant dependency "archiver"
Date: Fri, 17 Jan 2025 15:03:18 +0000
Message-ID: <374566.patch.bb327861ef7e@nixpkgs.nixlore.dev>
In-Reply-To: <374566@nixpkgs.nixlore.dev>
References: <374566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374566/commits/bb327861ef7ed0e75a7c00c64e30818ccafab52b
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index c93f33dfa45b..47f05c27788f 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -8,7 +8,6 @@
   xorg,
   runCommand,
   _7zz,
-  archiver,
   brotli,
   upx,
   zpaq,
@@ -72,7 +71,6 @@ stdenv.mkDerivation rec {
     wrapProgram $out/lib/peazip/peazip --prefix PATH : ${
       lib.makeBinPath [
         _7z
-        archiver
         brotli
         upx
         zpaq
