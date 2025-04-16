From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libchamplain: default to libsoup_3
Date: Wed, 16 Apr 2025 06:08:27 +0000
Message-ID: <399078.patch.7c1e59dd9998@nixpkgs.nixlore.dev>
In-Reply-To: <399078@nixpkgs.nixlore.dev>
References: <399078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399078/commits/7c1e59dd99987c3f29e0abd70c4d32dbdf49c9d7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchamplain/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchamplain/package.nix b/pkgs/by-name/li/libchamplain/package.nix
index fee33071d439..731ccff09d7d 100644
--- a/pkgs/by-name/li/libchamplain/package.nix
+++ b/pkgs/by-name/li/libchamplain/package.nix
@@ -18,7 +18,7 @@
   libsoup_2_4,
   libsoup_3,
   gobject-introspection, # , libmemphis
-  withLibsoup3 ? false,
+  withLibsoup3 ? true,
 }:
 
 stdenv.mkDerivation rec {
