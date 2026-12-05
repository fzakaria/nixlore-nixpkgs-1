From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.16 -> 621.73.04
Date: Sat, 05 Dec 2026 15:11:17 +0000
Message-ID: <597965.patch.c75dd552c199@nixpkgs.nixlore.dev>
In-Reply-To: <597965@nixpkgs.nixlore.dev>
References: <597965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597965/commits/c75dd552c199e35336496ec17e34753717f1dbc3
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index d26d0a9b27eb..bd3387fa2d67 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -68,14 +68,14 @@ rec {
   # Vulkan developer beta driver
   # See here for more information: https://developer.nvidia.com/vulkan-driver
   vulkan_beta = generic rec {
-    version = "595.44.16";
-    persistencedVersion = "595.45.04";
-    settingsVersion = "595.45.04";
-    sha256_64bit = "sha256-yCI8/jom9E2a9kBUK075B0yof+qHqkWBgVhG0l4hazE=";
-    sha256_aarch64 = "sha256-Bg5wta9AVvk1JAss3fTvU9FJkTr1jcofjF9JDStCt2U=";
-    openSha256 = "sha256-IuiWF0Sc9BJby7cd4/ThWuXffGPNbqXApTcW/lVbCso=";
-    settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
-    persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
+    version = "621.73.03";
+    persistencedVersion = "620.85.02";
+    settingsVersion = "620.85.02";
+    sha256_64bit = "sha256-6BMOyidgtlMPh8lIjHpR2RcEmDPtK8eeHEe6pcsgkC8=";
+    sha256_aarch64 = "sha256-UyEPKATQxQtmnGhjUCtHY7lOHWC6fDmWjQ3M9IWS3XA=";
+    openSha256 = "sha256-xt20WoLREf8NGoK9uIcHsMrHvoTInQWqE+Dn3X0U+d0=";
+    settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
+    persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
     url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
   };
 
