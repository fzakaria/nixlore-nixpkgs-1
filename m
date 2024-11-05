From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_xanmod: switch from GitHub to GitLab
Date: Tue, 05 Nov 2024 19:57:16 +0000
Message-ID: <353899.patch.42c96f8c78b2@nixpkgs.nixlore.dev>
In-Reply-To: <353899@nixpkgs.nixlore.dev>
References: <353899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353899/commits/42c96f8c78b24be146955873b722082bca77bd92
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreams  Github Repo was archived at 31st Oct 2024

(cherry picked from commit 9907a40a5796e17e65e344510ff9f2bcb9625290)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 38c666c900e6..2e8af6bb5040 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   buildLinux,
   ...
 }@args:
@@ -35,7 +35,7 @@ let
         inherit version;
         modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
 
-        src = fetchFromGitHub {
+        src = fetchFromGitLab {
           owner = "xanmod";
           repo = "linux";
           rev = modDirVersion;
