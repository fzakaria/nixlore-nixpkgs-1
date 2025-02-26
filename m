From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_xanmod: 6.12.15 -> 6.12.16
Date: Wed, 26 Feb 2025 20:43:28 +0000
Message-ID: <385377.patch.e7d22f9fb917@nixpkgs.nixlore.dev>
In-Reply-To: <385377@nixpkgs.nixlore.dev>
References: <385377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385377/commits/e7d22f9fb9175ba2ec50d137c0fd1608656253ba
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 7782adbe9a31..5167d8582cd1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -14,8 +14,8 @@ let
   # kernel config in the xanmod version commit
   variants = {
     lts = {
-      version = "6.12.15";
-      hash = "sha256-ZYmb/zkYxbmV9oUeEu0jyd0zAzWI864X32SfaD9UWU0=";
+      version = "6.12.16";
+      hash = "sha256-fuWlirNfup6M2XC4Tu8GX2CE46bVwTo30sm7XwO8qG4=";
     };
     main = {
       version = "6.12.15";
