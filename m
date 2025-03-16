From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-stdaux: add meta.platform
Date: Sun, 16 Mar 2025 00:16:22 +0000
Message-ID: <390258.patch.15a1b03483a7@nixpkgs.nixlore.dev>
In-Reply-To: <390258@nixpkgs.nixlore.dev>
References: <390258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390258/commits/15a1b03483a76ce5180f47b7137eee9d187b268c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-stdaux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/c-/c-stdaux/package.nix b/pkgs/by-name/c-/c-stdaux/package.nix
index 6f77d3486207..d677c74f4038 100644
--- a/pkgs/by-name/c-/c-stdaux/package.nix
+++ b/pkgs/by-name/c-/c-stdaux/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
       asl20
       lgpl2Plus
     ];
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
   };
 }
