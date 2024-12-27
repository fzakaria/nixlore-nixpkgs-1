From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdwg: add pandapip1 to maintainers list
Date: Fri, 27 Dec 2024 23:14:30 +0000
Message-ID: <368670.patch.b201aef0b37c@nixpkgs.nixlore.dev>
In-Reply-To: <368670@nixpkgs.nixlore.dev>
References: <368670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368670/commits/b201aef0b37cff824c31ffb17846594b0c8418bb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdwg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdwg/package.nix b/pkgs/by-name/li/libdwg/package.nix
index 2010dd985301..0668c6ba1422 100644
--- a/pkgs/by-name/li/libdwg/package.nix
+++ b/pkgs/by-name/li/libdwg/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to read DWG files";
     homepage = "http://libdwg.sourceforge.net/en/";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = with lib.maintainers; [
+      marcweber
+      pandapip1
+    ];
     platforms = lib.platforms.linux;
   };
 })
