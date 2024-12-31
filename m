From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifold: platforms.linux -> platforms.unix
Date: Tue, 31 Dec 2024 07:42:27 +0000
Message-ID: <369590.patch.dd18086a20c9@nixpkgs.nixlore.dev>
In-Reply-To: <369590@nixpkgs.nixlore.dev>
References: <369590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369590/commits/dd18086a20c98a6afe1b8b75aee6ba53c9e596c0
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine on darwin
---
 pkgs/by-name/ma/manifold/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index e4c0a608a05a..0b185bc3b041 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       hzeller
       pca006132
     ];
-    platforms = lib.platforms.linux; # currently issues with Darwin
+    platforms = lib.platforms.unix;
   };
 })
