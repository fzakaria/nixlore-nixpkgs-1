From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.9.2 -> 3.9.3
Date: Thu, 27 Feb 2025 18:32:29 +0000
Message-ID: <385615.patch.0e2d0d0b7f42@nixpkgs.nixlore.dev>
In-Reply-To: <385615@nixpkgs.nixlore.dev>
References: <385615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385615/commits/0e2d0d0b7f42ba1110fc4e52e83f6ac4e2e2d7cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.postfix.org/announcements/postfix-3.10.1.html
(cherry picked from commit 93d1f698b04b8affa1456f9bec120410e0f6274d)
---
 pkgs/servers/mail/postfix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index b08891ec4984..e224c1d417c8 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -67,11 +67,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "postfix";
-  version = "3.9.2";
+  version = "3.9.3";
 
   src = fetchurl {
     url = "https://de.postfix.org/ftpmirror/official/postfix-${version}.tar.gz";
-    hash = "sha256-ApB+N9OpZz81eaMmMaimkCWCfqQnnm7gIk2E0fRNhl4=";
+    hash = "sha256-Psn6zZPBi1azAY9sIUicRIdRDZiw1m/vJovaSsevPwg=";
   };
 
   nativeBuildInputs = [
