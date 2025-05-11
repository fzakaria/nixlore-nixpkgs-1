From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncftp: 3.2.7 -> 3.3.0
Date: Sun, 11 May 2025 04:42:39 +0000
Message-ID: <406064.patch.65c3cee0cadf@nixpkgs.nixlore.dev>
In-Reply-To: <406064@nixpkgs.nixlore.dev>
References: <406064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406064/commits/65c3cee0cadf234a284ac19fc385721f5157181f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncftp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncftp/package.nix b/pkgs/by-name/nc/ncftp/package.nix
index b7d7ed2c27ac..85146b1b2527 100644
--- a/pkgs/by-name/nc/ncftp/package.nix
+++ b/pkgs/by-name/nc/ncftp/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncftp";
-  version = "3.2.7";
+  version = "3.3.0";
 
   src = fetchurl {
-    url = "https://www.ncftp.com/public_ftp/ncftp/ncftp-${finalAttrs.version}-src.tar.xz";
-    hash = "sha256-1BxcTWYUqOri7U5NetprbTr8yftlpO2bhxE0S+8k9+g=";
+    url = "https://www.ncftp.com/public_ftp/ncftp/ncftp-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-eSD4hMKtr8gsjkHEbW89ImmHhcez9W9Wd6jVyGY5Y4Y=";
   };
 
   buildInputs = [ ncurses ];
