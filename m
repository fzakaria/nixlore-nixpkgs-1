From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libepc: Unmaintain
Date: Tue, 21 Jan 2025 00:58:05 +0000
Message-ID: <375415.patch.3bdc3e6d7410@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/3bdc3e6d7410996c7cdeb75a3b59f2e4f2a014e7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is archived upstream.
---
 pkgs/by-name/li/libepc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libepc/package.nix b/pkgs/by-name/li/libepc/package.nix
index b9a94a544cab..67c0ee269e87 100644
--- a/pkgs/by-name/li/libepc/package.nix
+++ b/pkgs/by-name/li/libepc/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Easy Publish and Consume Library";
     homepage = "https://gitlab.gnome.org/Archive/libepc";
     license = licenses.lgpl21Plus;
-    maintainers = teams.gnome.members;
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 })
