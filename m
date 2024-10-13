From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_xlockmore:_5.78_=E2=86=92_5.80?=
Date: Sun, 13 Oct 2024 12:07:54 +0000
Message-ID: <348248.patch.fc25b66dce7b@nixpkgs.nixlore.dev>
In-Reply-To: <348248@nixpkgs.nixlore.dev>
References: <348248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348248/commits/fc25b66dce7b4e5d0d7f28ea30ddf52d82b1c892
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/xlockmore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/screensavers/xlockmore/default.nix b/pkgs/misc/screensavers/xlockmore/default.nix
index d99c9fd7fcff..f51dbdffbf92 100644
--- a/pkgs/misc/screensavers/xlockmore/default.nix
+++ b/pkgs/misc/screensavers/xlockmore/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xlockmore";
-  version = "5.78";
+  version = "5.80";
 
   src = fetchurl {
     url = "http://sillycycle.com/xlock/xlockmore-${version}.tar.xz";
-    sha256 = "sha256-wMlnQiF4ejMFWJSOWe9EN91IPMgbAoXNReHgaovr+pE=";
+    sha256 = "sha256-UC12U2jTbYFOy3d/1DnHWXkLPdNNXuNfdIB/cbqkdiE=";
     curlOpts = "--user-agent 'Mozilla/5.0'";
   };
 
