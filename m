From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdelta: remove meta.homepage
Date: Mon, 08 Jul 2024 09:53:53 +0000
Message-ID: <325491.patch.7f4213136e36@nixpkgs.nixlore.dev>
In-Reply-To: <325491@nixpkgs.nixlore.dev>
References: <325491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325491/commits/7f4213136e36054cc9dcb1afa7abe879c94634f1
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
