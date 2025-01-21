From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] libepc: Add bot-wxt1221 as a maintainer
Date: Tue, 21 Jan 2025 00:58:06 +0000
Message-ID: <375415.patch.361e72d67fa4@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/361e72d67fa4902ed2b13e30af3a44b7f252890f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glom package is the only reverse dependency.
---
 pkgs/by-name/li/libepc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libepc/package.nix b/pkgs/by-name/li/libepc/package.nix
index 67c0ee269e87..a6c8912184a2 100644
--- a/pkgs/by-name/li/libepc/package.nix
+++ b/pkgs/by-name/li/libepc/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Easy Publish and Consume Library";
     homepage = "https://gitlab.gnome.org/Archive/libepc";
     license = licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = [ maintainers.bot-wxt1221 ];
     platforms = platforms.linux;
   };
 })
