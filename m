From: "Victor Duarte" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] claude-usage-monitor: init at 1.0.19-unstable-2024-06-30
Date: Wed, 02 Jul 2025 15:15:05 +0000
Message-ID: <421816.patch.e311eed9a952@nixpkgs.nixlore.dev>
In-Reply-To: <421816@nixpkgs.nixlore.dev>
References: <421816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421816/commits/e311eed9a95238a05400083b4912c05fa9d93f31
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e29d96d12fd4..aaad152d625b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -364,8 +364,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  claude-usage-monitor = callPackage ../by-name/cl/claude-usage-monitor/package.nix { };
-
   cope = callPackage ../by-name/co/cope/package.nix {
     perl = perl538;
     perlPackages = perl538Packages;
