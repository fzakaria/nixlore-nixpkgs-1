From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "warp-terminal: set meta.position to fix maintainers pings"
Date: Mon, 05 May 2025 22:40:43 +0000
Message-ID: <404505.patch.efe6598f5fb2@nixpkgs.nixlore.dev>
In-Reply-To: <404505@nixpkgs.nixlore.dev>
References: <404505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404505/commits/efe6598f5fb28ca9bade3f9cf14ddca33f569789
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e3ec9b29dfa0f41daccf9d87194dbe2d6a528275.

It does not work as seen in https://github.com/NixOS/nixpkgs/pull/404505#issuecomment-2865036314.
Will switch to a ci/OWNERS setup

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 3fdeb6d1de88..7aebef84c432 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -121,7 +121,6 @@ let
       "x86_64-linux"
       "aarch64-linux"
     ];
-    position = "pkgs/by-name/wa/warp-terminal/versions.json";
   };
 
 in
