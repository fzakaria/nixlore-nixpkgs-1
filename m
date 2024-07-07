From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] toml11: Support windows
Date: Sun, 07 Jul 2024 05:23:44 +0000
Message-ID: <325180.patch.1ea8a3737907@nixpkgs.nixlore.dev>
In-Reply-To: <325180@nixpkgs.nixlore.dev>
References: <325180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325180/commits/1ea8a37379072ef739d1152ada693488dbaf971a
X-GitHub-Login: goproslowyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nix

https://www.github.com/NixOS/nix/commit/b87e048b3baeafd7c4d612674e6b02b9202d8272
---
 pkgs/development/libraries/toml11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/toml11/default.nix b/pkgs/development/libraries/toml11/default.nix
index 641b72aa1e8c..2747dd4ee399 100644
--- a/pkgs/development/libraries/toml11/default.nix
+++ b/pkgs/development/libraries/toml11/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
+    platforms = platforms.unix ++ platforms.windows;
   };
 })
 # TODO [ AndersonTorres ]: tests
