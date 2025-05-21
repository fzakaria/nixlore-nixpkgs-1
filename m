From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrangler: add ezrizhu to maintainers
Date: Wed, 21 May 2025 22:56:29 +0000
Message-ID: <409572.patch.c332cf3d2935@nixpkgs.nixlore.dev>
In-Reply-To: <409572@nixpkgs.nixlore.dev>
References: <409572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409572/commits/c332cf3d2935fd8bedae280158e2ce742c8596d1
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 721ab85f68c7..17dc8f28a85e 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       seanrmurphy
       dezren39
       ryand56
+      ezrizhu
     ];
     mainProgram = "wrangler";
     # Tunneling and other parts of wrangler, which require workerd won't run on
