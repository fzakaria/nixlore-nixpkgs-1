From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdelta: remove meta.website
Date: Mon, 08 Jul 2024 09:51:05 +0000
Message-ID: <325490.patch.ecb31a18d6e2@nixpkgs.nixlore.dev>
In-Reply-To: <325490@nixpkgs.nixlore.dev>
References: <325490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325490/commits/ecb31a18d6e26373a7487a857260fdcfe6a998d1
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the website is unavailable and the domain is used by a gambling website at the moment
---
 pkgs/tools/compression/xdelta/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/compression/xdelta/default.nix b/pkgs/tools/compression/xdelta/default.nix
index 27d0141ff75b..fd03036e6ab4 100644
--- a/pkgs/tools/compression/xdelta/default.nix
+++ b/pkgs/tools/compression/xdelta/default.nix
@@ -54,7 +54,6 @@ in stdenv.mkDerivation rec {
       file differences. This is similar to diff and patch, but it is targeted
       for binary files and does not generate human readable output.
     '';
-    homepage = "http://xdelta.org/";
     license = licenses.gpl2Plus;
     mainProgram = "xdelta3";
     platforms = platforms.unix;
