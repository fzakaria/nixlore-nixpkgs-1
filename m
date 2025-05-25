From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wrangler: add ezrizhu to maintainers
Date: Sun, 25 May 2025 07:33:40 +0000
Message-ID: <410722.patch.2f17cdedb17b@nixpkgs.nixlore.dev>
In-Reply-To: <410722@nixpkgs.nixlore.dev>
References: <410722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410722/commits/2f17cdedb17b990d8cb42d219591fa8867b7539e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c332cf3d2935fd8bedae280158e2ce742c8596d1)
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
