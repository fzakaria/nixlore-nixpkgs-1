From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] teams-for-linux: add khaneliman maintainer
Date: Wed, 28 Aug 2024 04:46:38 +0000
Message-ID: <337868.patch.8802c04d25a5@nixpkgs.nixlore.dev>
In-Reply-To: <337868@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868/commits/8802c04d25a543e2609499fa472fdefae267a81d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams-for-linux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 792b25b11562..4bff55c0e3bd 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -126,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
       muscaln
       qjoly
       chvp
+      khaneliman
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.isDarwin;
