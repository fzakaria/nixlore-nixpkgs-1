From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toml11: Support windows
Date: Thu, 27 Jun 2024 20:27:22 +0000
Message-ID: <323008.patch.1ea8a3737907@nixpkgs.nixlore.dev>
In-Reply-To: <323008@nixpkgs.nixlore.dev>
References: <323008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323008/commits/1ea8a37379072ef739d1152ada693488dbaf971a
X-GitHub-Login: fricklerhandwerk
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
