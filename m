From: "Bot_wxt1221" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cantata: mark darwin as badPlatform
Date: Wed, 06 Nov 2024 10:17:26 +0000
Message-ID: <353982.patch.beef1f179faa@nixpkgs.nixlore.dev>
In-Reply-To: <353982@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982/commits/beef1f179faacfdc9c49bf7095bf5a2c7e6c35f9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ca/cantata/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index 012e10641e9d..7bb809dae7ee 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -197,5 +197,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Technically, Cantata should run on Darwin/Windows so if someone wants to
     # bother figuring that one out, be my guest.
     platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
   };
 })
