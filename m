From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libgdamm: Add bot-wxt1221 as a maintainer
Date: Tue, 21 Jan 2025 00:58:07 +0000
Message-ID: <375415.patch.8b408aafc223@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/8b408aafc22312707a71a8f1a887100d130fd0d4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glom package is the only reverse dependency.
---
 pkgs/by-name/li/libgdamm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgdamm/package.nix b/pkgs/by-name/li/libgdamm/package.nix
index 1a69f4b98883..2f81ac0fe49f 100644
--- a/pkgs/by-name/li/libgdamm/package.nix
+++ b/pkgs/by-name/li/libgdamm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "C++ bindings for libgda";
     homepage = "https://www.gnome-db.org/";
     license = licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = [ maintainers.bot-wxt1221 ];
     platforms = platforms.linux;
   };
 }
