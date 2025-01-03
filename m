From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11_latest{,open}: alias to nvidiaPackages.latest
Date: Fri, 03 Jan 2025 11:47:45 +0000
Message-ID: <370568.patch.2c522aded1e1@nixpkgs.nixlore.dev>
In-Reply-To: <370568@nixpkgs.nixlore.dev>
References: <370568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370568/commits/2c522aded1e153fc32a1efe2a4d0f8f82d8c2bc4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 0eed40c970a8..cb45efa9b8ad 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -425,6 +425,7 @@ in {
 
     nvidia_x11             = nvidiaPackages.stable;
     nvidia_x11_beta        = nvidiaPackages.beta;
+    nvidia_x11_latest      = nvidiaPackages.latest;
     nvidia_x11_legacy340   = nvidiaPackages.legacy_340;
     nvidia_x11_legacy390   = nvidiaPackages.legacy_390;
     nvidia_x11_legacy470   = nvidiaPackages.legacy_470;
@@ -438,6 +439,7 @@ in {
     # this is not a replacement for nvidia_x11*
     # only the opensource kernel driver exposed for hydra to build
     nvidia_x11_beta_open         = nvidiaPackages.beta.open;
+    nvidia_x11_latest_open       = nvidiaPackages.latest.open;
     nvidia_x11_production_open   = nvidiaPackages.production.open;
     nvidia_x11_stable_open       = nvidiaPackages.stable.open;
     nvidia_x11_vulkan_beta_open  = nvidiaPackages.vulkan_beta.open;
