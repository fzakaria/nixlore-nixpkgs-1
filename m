From: "RoyDubnium" <72664566+RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qdiskinfo: suffix smartmontools
Date: Tue, 13 Aug 2024 13:20:54 +0000
Message-ID: <334388.patch.745c7c016504@nixpkgs.nixlore.dev>
In-Reply-To: <334388@nixpkgs.nixlore.dev>
References: <334388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334388/commits/745c7c0165048f8108543f619ce46b160754503c
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <github@mail.atemu.net>
---
 pkgs/by-name/qd/qdiskinfo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index bc51e1880b74..7c66fbd0a78a 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/QDiskInfo \
-      --prefix PATH : ${smartmontools}/bin
+      --suffix PATH : ${smartmontools}/bin
   '';
 
   meta = {
