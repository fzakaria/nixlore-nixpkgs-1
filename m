From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! pkgs/os-specific/freebsd: Default `meta.platforms` to `freebsd`
Date: Mon, 30 Dec 2024 15:17:11 +0000
Message-ID: <369421.patch.581bdd80adff@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421/commits/581bdd80adfffb166efe810e5da9c643b2f5364d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index aad7ec347ca5..940c7a000677 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -177,7 +177,5 @@ mkDerivation {
   # not needed when building for FreeBSD.
   meta.platforms = lib.platforms.linux;
 
-  meta.platforms = lib.platforms.unix;
-
   alwaysKeepStatic = true;
 }
