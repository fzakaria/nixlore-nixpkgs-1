From: "Victor Duarte" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] claude-usage-monitor: init at 1.0.19-unstable-2024-06-30
Date: Wed, 02 Jul 2025 15:15:04 +0000
Message-ID: <421816.patch.219b0b424b38@nixpkgs.nixlore.dev>
In-Reply-To: <421816@nixpkgs.nixlore.dev>
References: <421816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421816/commits/219b0b424b387f63739050084491b46aeeff509f
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Real-time terminal monitoring tool for Claude AI token usage.
Reads local usage data files for privacy-preserving monitoring.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b6c29a8eaee..e29d96d12fd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -364,7 +364,7 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  claude-usage-monitor = callPackage ../by-name/cl/claude-usage-monitor { };
+  claude-usage-monitor = callPackage ../by-name/cl/claude-usage-monitor/package.nix { };
 
   cope = callPackage ../by-name/co/cope/package.nix {
     perl = perl538;
