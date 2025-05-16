From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] screen: remove unused configureFlags
Date: Fri, 16 May 2025 13:46:51 +0000
Message-ID: <407632.patch.4c5482e1fb53@nixpkgs.nixlore.dev>
In-Reply-To: <407632@nixpkgs.nixlore.dev>
References: <407632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407632/commits/4c5482e1fb53bc3f3354e15b114fadb40dd2f70e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0ae116eafef7444cd826bc92a57c1e4f9ac2805)
---
 pkgs/tools/misc/screen/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index ccfe19bbfde7..3c50af1fe6bf 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -21,9 +21,6 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-telnet"
     "--enable-pam"
-    "--with-sys-screenrc=/etc/screenrc"
-    "--enable-colors256"
-    "--enable-rxvt_osc"
   ];
 
   # We need _GNU_SOURCE so that mallocmock_reset() is defined: https://savannah.gnu.org/bugs/?66416
