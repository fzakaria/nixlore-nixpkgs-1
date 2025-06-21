From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linux_xanmod_latest: 6.14.9 -> 6.14.10
Date: Sat, 21 Jun 2025 16:32:51 +0000
Message-ID: <418790.patch.4faf35288075@nixpkgs.nixlore.dev>
In-Reply-To: <418790@nixpkgs.nixlore.dev>
References: <418790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418790/commits/4faf352880755da31bcd5c89baa6c8f64185cc34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 570251747f9a0acf3f708edf11f609b7818a4603)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d9835776b963..418bb5df928d 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -18,8 +18,8 @@ let
       hash = "sha256-b5hoYHsufqCCgZ11u1MZUVdNQrnkGC8L0h6xRzmZbt8=";
     };
     main = {
-      version = "6.14.9";
-      hash = "sha256-kwMvXdqr1i3UZ3+N/qsQDjU1TvnymS54tCdOLNxL0nc=";
+      version = "6.14.10";
+      hash = "sha256-ogSp3lQ2AnAynj65vrjIcmJ9v577CO1ju9s+OyfB1MM=";
     };
   };
 
