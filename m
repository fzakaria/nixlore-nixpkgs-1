From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod: remove shawn8901 as maintainer
Date: Thu, 13 Feb 2025 12:05:51 +0000
Message-ID: <381732.patch.126befcd25c7@nixpkgs.nixlore.dev>
In-Reply-To: <381732@nixpkgs.nixlore.dev>
References: <381732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381732/commits/126befcd25c7069c0b1171a46c9211a0f1673105
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bf8cafc111ca8dfd6be449076927465e5c52b97)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c4557100107b..a95d7024eb02 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -76,7 +76,6 @@ let
             moni
             lovesegfault
             atemu
-            shawn8901
             zzzsy
           ];
           description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
