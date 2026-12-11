From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shelfmark: add missing python3Packages.socksio dependency
Date: Fri, 11 Dec 2026 18:21:29 +0000
Message-ID: <600943.patch.cc562dd6fdea@nixpkgs.nixlore.dev>
In-Reply-To: <600943@nixpkgs.nixlore.dev>
References: <600943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600943/commits/cc562dd6fdea3b2e18dcbc64e73d7d100c4e93c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 7a74e8e8daf5..5e083ec839f3 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -39,6 +39,7 @@ let
     httpx
     h2
     publicsuffixlist
+    socksio
   ];
 
   version = "1.8.0";
