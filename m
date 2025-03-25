From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firejail: remove update of the regression reference
Date: Tue, 25 Mar 2025 19:55:44 +0000
Message-ID: <393185.patch.e3dc1bfaac54@nixpkgs.nixlore.dev>
In-Reply-To: <393185@nixpkgs.nixlore.dev>
References: <393185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393185/commits/e3dc1bfaac54336091bd7d0612533e799d36699d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firejail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firejail/package.nix b/pkgs/by-name/fi/firejail/package.nix
index 46fc95b501c6..dcf9348383c4 100644
--- a/pkgs/by-name/fi/firejail/package.nix
+++ b/pkgs/by-name/fi/firejail/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     substituteInPlace src/include/common.h \
       --replace '/usr/bin/xdg-dbus-proxy' '${xdg-dbus-proxy}/bin/xdg-dbus-proxy'
 
-    # Workaround for regression introduced in 0.9.74 preventing usage of
+    # Workaround for regression introduced in 0.9.72 preventing usage of
     # end-of-options indicator "--"
     # See https://github.com/netblue30/firejail/issues/5659
     substituteInPlace src/firejail/sandbox.c \
