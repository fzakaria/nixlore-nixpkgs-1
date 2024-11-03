From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_xanmod: switch from GitHub to GitLab
Date: Sun, 03 Nov 2024 21:41:15 +0000
Message-ID: <353508.patch.9907a40a5796@nixpkgs.nixlore.dev>
In-Reply-To: <353508@nixpkgs.nixlore.dev>
References: <353508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353508/commits/9907a40a5796e17e65e344510ff9f2bcb9625290
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreams  Github Repo was archived at 31st Oct 2024
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 63819fea3f65..ca3c62acf5dd 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   buildLinux,
   variant,
   ...
@@ -36,7 +36,7 @@ let
         pname = "linux-xanmod";
         modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
 
-        src = fetchFromGitHub {
+        src = fetchFromGitLab {
           owner = "xanmod";
           repo = "linux";
           rev = modDirVersion;
