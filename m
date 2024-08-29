From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] teams-for-linux: add khaneliman maintainer
Date: Thu, 29 Aug 2024 03:24:34 +0000
Message-ID: <338089.patch.889ce5b2c82e@nixpkgs.nixlore.dev>
In-Reply-To: <338089@nixpkgs.nixlore.dev>
References: <338089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338089/commits/889ce5b2c82e72ab1d720076295a343fa345d3dc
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
