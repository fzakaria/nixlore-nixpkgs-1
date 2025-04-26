From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warp-terminal: set meta.position to fix maintainers pings
Date: Sat, 26 Apr 2025 18:53:13 +0000
Message-ID: <402101.patch.02a26ae1d41d@nixpkgs.nixlore.dev>
In-Reply-To: <402101@nixpkgs.nixlore.dev>
References: <402101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402101/commits/02a26ae1d41d6ad583feb5c8c991f82a1beb3a45
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2727348475

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 7aebef84c432..3fdeb6d1de88 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -121,6 +121,7 @@ let
       "x86_64-linux"
       "aarch64-linux"
     ];
+    position = "pkgs/by-name/wa/warp-terminal/versions.json";
   };
 
 in
