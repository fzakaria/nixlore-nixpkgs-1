From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release-small: drop grub (grub1)
Date: Thu, 18 Jan 2024 18:11:36 +0000
Message-ID: <281837.patch.dcd3d2dbeac4@nixpkgs.nixlore.dev>
In-Reply-To: <281837@nixpkgs.nixlore.dev>
References: <281837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281837/commits/dcd3d2dbeac471138b67cf9f1996d4b4df7a5f1c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub1 was removed after not being maintained upstream for a decade

(cherry picked from commit b48ce9aaebbe987316ab5a87eb7d13b1ce157635)
---
 pkgs/top-level/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index a8ef5bc49667..3141c5ebb250 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -54,7 +54,6 @@ with import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
   gnused = all;
   gnutar = all;
   gnutls = linux;
-  grub = linux;
   grub2 = linux;
   guile = linux;  # tests fail on Cygwin
   gzip = all;
